#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)";trap 'rm -rf "$tmp"' EXIT
export KAN_TEST_STORE="$(openssl rand -hex 24)"
for which in valid wrong unknown; do
 host=localhost; [[ "$which" != wrong ]] || host=fixture-wrong.invalid
 keytool -genkeypair -alias fixture -keystore "$tmp/$which.p12" -storetype PKCS12 -storepass:env KAN_TEST_STORE -keypass:env KAN_TEST_STORE -dname "CN=$host" -ext "SAN=dns:$host" -keyalg RSA -keysize 2048 -validity 3 -noprompt >/dev/null 2>&1
done
for which in valid wrong; do
 keytool -exportcert -alias fixture -keystore "$tmp/$which.p12" -storetype PKCS12 -storepass:env KAN_TEST_STORE -file "$tmp/$which.cer" >/dev/null 2>&1
 keytool -importcert -alias "$which" -keystore "$tmp/trust.p12" -storetype PKCS12 -storepass:env KAN_TEST_STORE -file "$tmp/$which.cer" -noprompt >/dev/null 2>&1
done
: "${TOOLS:?Set TOOLS to the pinned ECJ toolchain root}"
java -jar "$TOOLS/ecj.jar" -8 -proc:none -nowarn -d "$tmp/classes" helpers/navguard/SecureRetry410.java tests/SecureRetry410Test.java
java -Djavax.net.ssl.trustStore="$tmp/trust.p12" -Djavax.net.ssl.trustStoreType=PKCS12 -Djavax.net.ssl.trustStorePassword="$KAN_TEST_STORE" -cp "$tmp/classes" com.kannova.app.SecureRetry410Test "$tmp/valid.p12" "$tmp/wrong.p12" "$tmp/unknown.p12"
