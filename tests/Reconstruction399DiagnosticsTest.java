package com.kannova.app;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.io.FileInputStream;
import java.util.Locale;
public final class Reconstruction399DiagnosticsTest {
  private static int tests;
  private static void check(boolean ok,String desc) {tests++;if(!ok) throw new AssertionError(desc);System.out.println("PASS "+desc);}
  public static void main(String[] argv)throws Exception {
    X509Certificate c;
    try(FileInputStream in=new FileInputStream(argv[0])) {c=(X509Certificate)CertificateFactory.getInstance("X.509").generateCertificate(in);}
    long from=c.getNotBefore().getTime(), until=c.getNotAfter().getTime();
    check(NavGuard39a.utc(0).equals("1970-01-01 00:00:00 UTC"),"time is UTC regardless of host zone");
    check(NavGuard39a.certificateInfo(null,0).contains("dates were not supplied"),"missing certificate yields clock advice, not a fabricated diagnosis");
    check(NavGuard39a.certificateInfo(c,from-1000).contains("not yet valid"),"future certificate identified");
    check(NavGuard39a.certificateInfo(c,until+1000).contains("expired"),"expired certificate identified");
    check(NavGuard39a.certificateInfo(c,from+(until-from)/2).contains("trust or hostname may still be invalid"),"valid dates are not trust proof");
    check(NavGuard39a.certificateInfo(c,from).contains("Valid from:") && NavGuard39a.certificateInfo(c,from).contains("Valid until:"),"date boundaries visible");
    check(NavGuard39a.errorLabel(0x25,3).contains("DNS"),"DNS diagnostics");
    check(NavGuard39a.errorLabel(0xb3,2).contains("Certificate"),"HSTS validation not disabled");
    check(NavGuard39a.errorLabel(0xa3,2).contains("HTTPS-only"),"HTTPS-only policy diagnostics");
    check(NavGuard39a.errorLabel(0,7).contains("Safe Browsing"),"unsafe content diagnostics");
    check(NavGuard39a.errorLabel(0x32,2).equals("Certificate validation failed"),"original certificate label remains stable");
    check(NavGuard39a.errorLabel(0xb3,2).contains("forbids security overrides"),"HSTS explains why secure override is not possible");
    check(NavGuard39a.errorLabel(0x22,2).equals("Secure TLS connection failed"),"TLS protocol errors distinguished from explicit certificate failure");
    check(NavGuard39a.errorLabel(0x35,5).contains("Malformed"),"malformed address distinguished from inaccessible website");
    check(NavGuard39a.errorLabel(0x45,5).contains("unsupported"),"unsupported URI protocol distinguished from HTTP error");
    check(NavGuard39a.errorLabel(0x53,3).contains("socket type"),"unknown socket type detected");
    check(NavGuard39a.errorLabel(0x75,5).contains("size"),"oversize data URI distinguished");
    for (int code : new int[]{0x27,0x37,0x47,0x57,0x67})
      check(NavGuard39a.errorLabel(code,7).startsWith("Gecko Safe Browsing"),"explicit Safe Browsing warning 0x"+Integer.toHexString(code));
    String offline=NavGuard39a.networkLabel(0,false,false,false,false,0,-1);
    check(offline.contains("No active Android default network") && offline.contains("Local connections may still work") && offline.contains("VPN: Unknown"),"absence of default network is not a claim that local Air Remote cannot work");
    String unknown=NavGuard39a.networkLabel(-1,false,false,false,false,-1,-1);
    check(unknown.contains("status unavailable") && unknown.contains("VPN: Unknown") && unknown.contains("System proxy: Unknown") && unknown.contains("Private DNS: Unknown"),"missing permissions or transient snapshots remain unknown, never falsely Off");
    String local=NavGuard39a.networkLabel(1,false,false,false,false,0,0);
    check(local.contains("does not report Internet capability") && local.contains("Local connections may still work"),"LAN-only network distinguished from server TLS failure");
    String captive=NavGuard39a.networkLabel(1,true,false,true,false,0,-1);
    check(captive.contains("captive portal") && captive.contains("own sign-in"),"captive portal requires normal network sign-in");
    String unvalidated=NavGuard39a.networkLabel(1,true,false,false,false,0,0);
    check(unvalidated.contains("validation not confirmed") && unvalidated.contains("does not prove the Internet is offline"),"unvalidated Android network not misdiagnosed as offline");
    String valid=NavGuard39a.networkLabel(1,true,true,false,true,1,1);
    check(valid.contains("Android validated Internet") && valid.contains("Individual sites may still fail") && valid.contains("VPN: Detected") && valid.contains("System proxy: Configured") && valid.contains("Private DNS: Active"),"validated route flags do not overclaim site availability or disclose identifiers");
    check(!valid.contains("http") && !valid.contains("@") && !valid.matches("(?s).*\\d+\\.\\d+\\.\\d+\\.\\d+.*"),"snapshot summary does not expose URLs, account or IP-like data");
    System.out.println("SUMMARY PASS="+tests+" FAIL=0");
  }
}
