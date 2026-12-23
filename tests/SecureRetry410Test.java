package com.kannova.app;

import java.io.FileInputStream;
import java.io.IOException;
import java.net.*;
import java.security.KeyStore;
import java.security.cert.X509Certificate;
import java.util.*;
import java.util.concurrent.atomic.AtomicInteger;
import javax.net.ssl.*;

public final class SecureRetry410Test {
    static int pass;
    static void check(boolean b,String message) {
        if(!b)throw new AssertionError(message);
        ++pass;System.out.println("PASS: "+message);
    }
    static final char[] TEST_PASSWORD=System.getenv("KAN_TEST_STORE").toCharArray();
    static KeyStore keys(String p)throws Exception {
        KeyStore k=KeyStore.getInstance("PKCS12");
        try(FileInputStream stream=new FileInputStream(p)){k.load(stream,TEST_PASSWORD);}
        return k;
    }
    static class Fixture implements AutoCloseable {
        final SSLServerSocket server; final Thread thread; final AtomicInteger applicationByte=new AtomicInteger(-2);
        Fixture(String p)throws Exception {
            KeyManagerFactory km=KeyManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
            km.init(keys(p),TEST_PASSWORD);
            SSLContext context=SSLContext.getInstance("TLS");context.init(km.getKeyManagers(),null,null);
            server=(SSLServerSocket)context.getServerSocketFactory().createServerSocket(0,1,InetAddress.getByName("127.0.0.1"));
            thread=new Thread(()->{
                try(SSLSocket c=(SSLSocket)server.accept()){
                    c.setSoTimeout(8000);c.startHandshake();
                    applicationByte.set(c.getInputStream().read());
                }catch(IOException ex){applicationByte.set(-3);}
            });thread.setDaemon(true);thread.start();
        }
        String address(){return "https://localhost:"+server.getLocalPort()+"/private?secret=never-sent";}
        public void close()throws Exception {server.close();thread.join(10000);}
    }
    static void proxy(Proxy choice) {
        ProxySelector.setDefault(new ProxySelector(){
            public List<Proxy> select(URI u){return Collections.singletonList(choice);}
            public void connectFailed(URI u,SocketAddress sa,IOException e){}
        });
    }
    static int probe(String uri)throws Exception {
        // Owned tests resolve only numeric loopback; production uses cancellable Android DNS.
        return SecureRetry410.probeResolved(uri,InetAddress.getByAddress(new byte[]{127,0,0,1}));
    }
    public static void main(String[] args)throws Exception {
        ProxySelector original=ProxySelector.getDefault();
        try {
            check(SecureRetry410.candidate("https://example.com/path?q=private")!=null,"exact HTTPS address accepted as candidate");
            for(String u:new String[]{null,"","http://localhost/","file:///etc/passwd","https://u:p@example.com/","https://example.com:0/","https://example.com:65536/","https://example.com./","https://example.com@other.invalid/","https://a%00.example/","javascript:alert(1)","https://[::1]/"})
                check(SecureRetry410.candidate(u)==null,"ambiguous, non-HTTPS or credential-bearing address rejected");
            check(SecureRetry410.numericIPv4("127.0.0.1").getHostAddress().equals("127.0.0.1"),"numeric address requires no DNS lookup");
            for(String host:new String[]{"example.com","127.1","0177.0.0.1","999.0.0.1","10.0.2.2."})
                check(SecureRetry410.numericIPv4(host)==null,"ambiguous and non-numeric addresses never locally resolved by parser");
            check(SecureRetry410.isBadCertificate(0x32,2),"actual certificate errors eligible");
            check(SecureRetry410.isBadCertificate(0xb3,2),"actual HSTS certificate errors eligible without exceptions");
            for(int code:new int[]{0xa3,0x22,0x27,0x25,0x43})
                check(!SecureRetry410.isBadCertificate(code,2),"non-certificate category/code remains excluded");
            check(!SecureRetry410.isBadCertificate(0x32,7),"non-security category rejected");
            proxy(Proxy.NO_PROXY);
            check(SecureRetry410.directRoute(new URI("https://example.com/")),"explicit platform DIRECT accepted");
            proxy(new Proxy(Proxy.Type.HTTP,new InetSocketAddress("127.0.0.1",9)));
            check(probe("https://localhost:1/")==SecureRetry410.PROXY_OR_UNKNOWN,"HTTP proxy never bypassed");
            proxy(new Proxy(Proxy.Type.SOCKS,new InetSocketAddress("127.0.0.1",9)));
            check(probe("https://localhost:1/")==SecureRetry410.PROXY_OR_UNKNOWN,"SOCKS proxy never bypassed");
            ProxySelector.setDefault(new ProxySelector(){
                public List<Proxy> select(URI u){return Arrays.asList(Proxy.NO_PROXY,new Proxy(Proxy.Type.HTTP,new InetSocketAddress("127.0.0.1",9)));}
                public void connectFailed(URI u,SocketAddress sa,IOException e){}
            });
            check(probe("https://localhost:1/")==SecureRetry410.PROXY_OR_UNKNOWN,"ambiguous proxy selection fails closed");
            ProxySelector.setDefault(null);
            check(probe("https://localhost:1/")==SecureRetry410.PROXY_OR_UNKNOWN,"unknown proxy selection fails closed");
            proxy(Proxy.NO_PROXY);
            InetAddress ok=InetAddress.getByName("127.0.0.1"),offline=InetAddress.getByName("127.0.0.2"),v6=InetAddress.getByName("::1");
            check(SecureRetry410.probeAnswers("https://localhost/",new InetAddress[0],()->true)==SecureRetry410.UNAVAILABLE,"empty DNS response stops cleanly");
            try(Fixture alt=new Fixture(args[0])){
                check(SecureRetry410.probeAnswers(alt.address(),new InetAddress[]{v6,v6,null,ok},()->true)==SecureRetry410.ACCEPTED,"unreachable IPv6 falls back to strictly authenticated IPv4");
            }
            try(Fixture alt=new Fixture(args[0])){
                check(SecureRetry410.probeAnswers(alt.address(),new InetAddress[]{offline,ok},()->true)==SecureRetry410.ACCEPTED,"second distinct A record when first route refused");
            }
            try(Fixture alt=new Fixture(args[1])){
                check(SecureRetry410.probeAnswers(alt.address(),new InetAddress[]{ok,offline},()->true)==SecureRetry410.REJECTED,"wrong SAN on first endpoint is final");
            }
            try(Fixture alt=new Fixture(args[2])){
                check(SecureRetry410.probeAnswers(alt.address(),new InetAddress[]{ok,offline},()->true)==SecureRetry410.REJECTED,"untrusted first endpoint is final");
            }
            AtomicInteger routeChecks=new AtomicInteger();
            check(SecureRetry410.probeAnswers("https://localhost:1/",new InetAddress[]{offline,ok},()->routeChecks.incrementAndGet()==1)==SecureRetry410.PROXY_OR_UNKNOWN && routeChecks.get()==2,"route change stops fallback");
            check(SecureRetry410.probeAnswers("https://localhost:1/",new InetAddress[]{ok},()->false)==SecureRetry410.PROXY_OR_UNKNOWN,"lost route stops preflight");
            Fixture valid=new Fixture(args[0]);
            try(Fixture checked=valid) {check(probe(valid.address())==SecureRetry410.ACCEPTED,"default system trust accepts known certificate with matching hostname");}
            check(valid.applicationByte.get()==-1,"successful preflight sent no HTTP or application payload");
            try(Fixture wrong=new Fixture(args[1])){
                check(probe(wrong.address())==SecureRetry410.REJECTED,"known certificate with incorrect SAN rejected");
            }
            try(Fixture unknown=new Fixture(args[2])){
                check(probe(unknown.address())==SecureRetry410.REJECTED,"untrusted certificate with matching hostname rejected");
            }
            X509Certificate c=(X509Certificate)keys(args[0]).getCertificate("fixture");
            check(SecureRetry410.fingerprint(c).matches("[0-9A-F]{2}(:[0-9A-F]{2}){31}"),"local presented SHA-256 fingerprint format");
            long time=System.currentTimeMillis();
            check(SecureRetry410.failureHint("https://localhost/test?token=secret",c,time).equals("localhost: certificate rejected. Check issuer and network"),"matching SAN does not imply trust or disclose the URL");
            check(SecureRetry410.failureHint("https://watchseries.bar/home",c,time).contains("names do not match"),"unrelated test certificate distinguished from a date problem");
            check(SecureRetry410.failureHint("https://localhost/",c,0).contains("not yet valid"),"clock precedes certificate");
            check(SecureRetry410.failureHint("https://localhost/",c,Long.MAX_VALUE).contains("expired"),"clock after certificate");
            check(SecureRetry410.failureHint("https://localhost/",null,time).contains("No certificate"),"missing certificate remains inconclusive");
            check(SecureRetry410.safeIssuer(c).contains("CN=localhost"),"actual presented issuer reported");
            System.out.println("SUMMARY PASS="+pass+" FAIL=0");
        }finally{ProxySelector.setDefault(original);}
    }
}
