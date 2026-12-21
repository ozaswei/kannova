package com.kannova.app;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.security.keystore.KeyGenParameterSpec;
import com.kannova.app.AirLinkProtocol;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.Socket;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.Principal;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.security.spec.ECGenParameterSpec;
import java.util.Date;
import javax.net.ssl.SSLEngine;
import javax.net.ssl.X509ExtendedKeyManager;
import javax.security.auth.x500.X500Principal;

/** Android Keystore identity and local-network adapter. */
final class AirLink extends AirLinkProtocol {
    private static final String ALIAS = "com.kannova.app.air.v1";
    private final ConnectivityManager networks;
    private final AirDiscovery discovery;
    private final AirVault vault;

    static boolean hasTrusted(Context context, boolean asTV) { return new AirVault(context).has(asTV); }
    static void forget(Context context, boolean asTV) { new AirVault(context).forget(asTV); }
    @Override void approve(boolean allow, boolean remember) { super.approve(allow,remember); }
    @Override void reconnect() { super.reconnect(); }
    @Override void hostTrusted() { super.hostTrusted(); }
    @Override void advertise(int port, byte[] digest) { discovery.advertise(port, digest); }
    @Override void stopDiscovery() { discovery.close(); }
    @Override Ticket restore(Lan lan) throws Exception {
        Ticket saved = vault.loadPhone();
        if (saved == null) return null;
        return discovery.locate(lan, saved);
    }
    @Override boolean rememberPhone(byte[] digest) { return vault.saveTv(digest); }
    @Override boolean rememberTv(Ticket t) throws Exception { return vault.savePhone(t); }
    @Override void rollbackTv() { vault.rollbackPhone(); }
    @Override byte[] trusted() { return vault.loadTv(); }

    AirLink(Context context, AirLinkProtocol.Listener listener) {
        super(listener, new Handler(Looper.getMainLooper())::post);
        vault = new AirVault(context);
        discovery = new AirDiscovery(context);
        this.networks = (ConnectivityManager) context.getSystemService(ConnectivityManager.class);
    }

    @Override // com.kannova.app.AirLinkProtocol
    String model() {
        return Build.MODEL;
    }

    @Override // com.kannova.app.AirLinkProtocol
    long now() {
        return SystemClock.elapsedRealtime();
    }

    @Override // com.kannova.app.AirLinkProtocol
    AirLinkProtocol.Lan localNetwork() {
        Network activeNetwork;
        NetworkCapabilities networkCapabilities;
        LinkProperties linkProperties;
        ConnectivityManager connectivityManager = this.networks;
        if (connectivityManager == null || (activeNetwork = connectivityManager.getActiveNetwork()) == null || (networkCapabilities = this.networks.getNetworkCapabilities(activeNetwork)) == null || networkCapabilities.hasTransport(4)) {
            return null;
        }
        if ((!networkCapabilities.hasTransport(1) && !networkCapabilities.hasTransport(3)) || (linkProperties = this.networks.getLinkProperties(activeNetwork)) == null) {
            return null;
        }
        for (LinkAddress linkAddress : linkProperties.getLinkAddresses()) {
            InetAddress address = linkAddress.getAddress();
            if ((address instanceof Inet4Address) && address.isSiteLocalAddress()) {
                return new AirLinkProtocol.Lan(address, linkAddress.getPrefixLength(), activeNetwork.getSocketFactory());
            }
        }
        return null;
    }

    @Override // com.kannova.app.AirLinkProtocol
    AirLinkProtocol.Identity serverIdentity() throws Exception {
        AirLinkProtocol.Identity identity;
        synchronized (AirLink.class) {
            KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
            keyStore.load(null);
            X509Certificate x509Certificate = (X509Certificate) keyStore.getCertificate(ALIAS);
            if (x509Certificate == null || x509Certificate.getNotAfter().getTime() < System.currentTimeMillis() + 120000) {
                KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC", "AndroidKeyStore");
                keyPairGenerator.initialize(new KeyGenParameterSpec.Builder(ALIAS, 12).setAlgorithmParameterSpec(new ECGenParameterSpec("secp256r1")).setDigests("NONE", "SHA-256", "SHA-384", "SHA-512").setCertificateSubject(new X500Principal("CN=Kannova Air Remote")).setCertificateNotBefore(new Date(System.currentTimeMillis() - 86400000)).setCertificateNotAfter(new Date(System.currentTimeMillis() + 315360000000L)).build());
                keyPairGenerator.generateKeyPair();
            }
            X509Certificate x509Certificate2 = (X509Certificate) keyStore.getCertificate(ALIAS);
            PrivateKey privateKey = (PrivateKey) keyStore.getKey(ALIAS, null);
            if (x509Certificate2 == null || privateKey == null) {
                throw new KeyStoreException("Air Remote key unavailable");
            }
            x509Certificate2.checkValidity();
            identity = new AirLinkProtocol.Identity(new TvKey(privateKey, x509Certificate2), x509Certificate2);
        }
        return identity;
    }

    private static final class TvKey extends X509ExtendedKeyManager {
        private final PrivateKey key;
        private final X509Certificate leaf;

        @Override // javax.net.ssl.X509KeyManager
        public String chooseClientAlias(String[] strArr, Principal[] principalArr, Socket socket) {
            return null;
        }

        @Override // javax.net.ssl.X509KeyManager
        public String[] getClientAliases(String str, Principal[] principalArr) {
            return null;
        }

        TvKey(PrivateKey privateKey, X509Certificate x509Certificate) {
            this.key = privateKey;
            this.leaf = x509Certificate;
        }

        @Override // javax.net.ssl.X509KeyManager
        public String chooseServerAlias(String str, Principal[] principalArr, Socket socket) {
            if ("EC".equals(str)) {
                return AirLink.ALIAS;
            }
            return null;
        }

        @Override // javax.net.ssl.X509KeyManager
        public String[] getServerAliases(String str, Principal[] principalArr) {
            if ("EC".equals(str)) {
                return new String[]{AirLink.ALIAS};
            }
            return null;
        }

        @Override // javax.net.ssl.X509ExtendedKeyManager
        public String chooseEngineServerAlias(String str, Principal[] principalArr, SSLEngine sSLEngine) {
            return chooseServerAlias(str, principalArr, null);
        }

        @Override // javax.net.ssl.X509KeyManager
        public X509Certificate[] getCertificateChain(String str) {
            if (AirLink.ALIAS.equals(str)) {
                return new X509Certificate[]{this.leaf};
            }
            return null;
        }

        @Override // javax.net.ssl.X509KeyManager
        public PrivateKey getPrivateKey(String str) {
            if (AirLink.ALIAS.equals(str)) {
                return this.key;
            }
            return null;
        }
    }
}
