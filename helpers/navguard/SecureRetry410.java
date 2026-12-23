package com.kannova.app;

import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.ProxySelector;
import java.net.Socket;
import java.net.URI;
import java.security.MessageDigest;
import java.security.cert.X509Certificate;
import java.util.List;
import javax.net.ssl.KeyManager;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLException;
import javax.net.ssl.SSLParameters;
import javax.net.ssl.SSLSocket;

/** No HTTP requests, cookies, credentials, trust-store changes, or certificate exceptions.
 * A deliberate local retry performs a platform-default TLS handshake with HTTPS identity
 * verification before reopening the exact failed HTTPS address in Gecko.
 * Only a direct route selected by the platform is supported; configured proxies are not bypassed.
 * Success is preflight evidence, never a replacement for Gecko's own strict verification.
 */
final class SecureRetry410 {
    static final int ACCEPTED=1, REJECTED=2, PROXY_OR_UNKNOWN=3, UNAVAILABLE=4;
    static URI candidate(String address) {
        if(address==null || address.length()>8192)return null;
        try {
            URI u=new URI(address);
            String host=u.getHost();
            if(!"https".equalsIgnoreCase(u.getScheme()) || u.getRawUserInfo()!=null ||
               host==null || !host.matches("[A-Za-z0-9.-]{1,253}") ||
               host.startsWith(".") || host.endsWith(".") ||
               (u.getPort()!=-1 && (u.getPort()<1 || u.getPort()>65535)))return null;
            return u;
        } catch(Exception ignored){return null;}
    }
    static boolean isBadCertificate(int code,int category) {
        // Keep HTTPS-only, generic protocol and Safe Browsing errors separate.
        return category==2 && (code==0x32 || code==0xb3);
    }
    // Diagnostics only. This describes the presented leaf, never authorizes a connection.
    static String failureHint(String address, X509Certificate leaf, long now) {
        URI uri=candidate(address);
        String name=uri==null?null:uri.getHost();
        String label=(name==null?"Site":name)+": ";
        if(leaf==null)return label+"certificate validation failed. No certificate details supplied";
        try {
            if(now<leaf.getNotBefore().getTime())return label+"certificate not yet valid. Check device time";
            if(now>leaf.getNotAfter().getTime())return label+"certificate expired according to device time";
            if(name!=null && !name.matches("[0-9.]+")) {
                java.util.Collection<List<?>> alt=leaf.getSubjectAlternativeNames();
                boolean dns=false,found=false;
                if(alt!=null)for(List<?> entry:alt) {
                    if(entry.size()<2 || !Integer.valueOf(2).equals(entry.get(0)) ||
                            !(entry.get(1) instanceof String))continue;
                    dns=true;
                    String pattern=(String)entry.get(1);
                    int dot=name.indexOf('.');
                    if(name.equalsIgnoreCase(pattern) || (dot>0 && pattern.startsWith("*.")
                            && name.substring(dot).equalsIgnoreCase(pattern.substring(1)))) {
                        found=true;
                        break;
                    }
                }
                if(dns && !found)return label+"certificate names do not match this address";
            }
        } catch(Exception ignored) { /* Incomplete certificate data cannot identify the cause. */ }
        return label+"certificate rejected. Check issuer and network";
    }
    static boolean directRoute(URI u) {
        try {
            ProxySelector selector=ProxySelector.getDefault();
            if(selector==null)return false;
            // Only accept the platform's single definite direct route; never fall
            // back to direct when any proxy or uncertain selection is present.
            List<Proxy> proxies=selector.select(u);
            return proxies!=null && proxies.size()==1 && proxies.get(0)!=null
                    && proxies.get(0).type()==Proxy.Type.DIRECT;
        } catch(RuntimeException ex){return false;}
    }
    interface Route {boolean current();}
    // At most one transport fallback. Prefer the other address family, so
    // unreachable IPv6 cannot hide a working IPv4 route (and vice versa).
    // Any certificate/TLS rejection or route change is final for this check.
    static int probeAnswers(String address,InetAddress[] answers,Route route) {
        if(answers==null || answers.length==0 || answers[0]==null)return UNAVAILABLE;
        InetAddress first=answers[0], alternate=null;
        for(int i=1;i<answers.length;i++){
            InetAddress next=answers[i];
            if(next==null || next.equals(first))continue;
            if(alternate==null)alternate=next;
            if(next.getAddress().length!=first.getAddress().length){alternate=next;break;}
        }
        if(!route.current())return PROXY_OR_UNKNOWN;
        int result=probeResolved(address,first);
        if(!route.current())return PROXY_OR_UNKNOWN;
        if(result!=UNAVAILABLE || alternate==null || Thread.currentThread().isInterrupted())return result;
        result=probeResolved(address,alternate);
        return route.current()?result:PROXY_OR_UNKNOWN;
    }
    static int probeResolved(String address,InetAddress resolved) {
        URI u=candidate(address);
        if(u==null)return UNAVAILABLE;
        if(!directRoute(u))return PROXY_OR_UNKNOWN;
        if(resolved==null)return UNAVAILABLE;
        String host=u.getHost();int port=u.getPort()<0?443:u.getPort();
        try {
            SSLContext context=SSLContext.getInstance("TLS");
            // Default platform X.509 trust; no application/client certificates.
            context.init(new KeyManager[0],null,null);
            try(Socket raw=new Socket()) {
                raw.connect(new InetSocketAddress(resolved,port),3000);
                raw.setSoTimeout(3000);
                try(SSLSocket socket=(SSLSocket)context.getSocketFactory().createSocket(raw,host,port,true)) {
                    socket.setSoTimeout(3000);
                    SSLParameters parameters=socket.getSSLParameters();
                    parameters.setEndpointIdentificationAlgorithm("HTTPS");
                    socket.setSSLParameters(parameters);
                    // Fail closed on implementations that do not retain this setting.
                    if(!"HTTPS".equals(socket.getSSLParameters().getEndpointIdentificationAlgorithm()))
                        return UNAVAILABLE;
                    socket.startHandshake();
                    // Deliberately do not send HTTP after the handshake.
                    return ACCEPTED;
                }
            }
        } catch(SSLException ex){return REJECTED;}
          catch(Exception ex){return UNAVAILABLE;}
    }
    // Parse exact numeric IPv4 without invoking a DNS lookup on older Android.
    static InetAddress numericIPv4(String host) {
        if(host==null || !host.matches("[0-9]{1,3}(\\.[0-9]{1,3}){3}"))return null;
        String[] parts=host.split("\\.",-1);
        byte[] bytes=new byte[4];
        try {for(int i=0;i<4;i++) {
            int v=Integer.parseInt(parts[i]);if(v>255 || (parts[i].length()>1 && parts[i].charAt(0)=='0'))return null;
            bytes[i]=(byte)v;
        }return InetAddress.getByAddress(bytes);}catch(Exception ex){return null;}
    }
    static String resultMessage(int result) {
        if(result==ACCEPTED)return "Android TLS accepted the same address. Retrying with Gecko certificate validation still enabled.";
        if(result==REJECTED)return "Android TLS also rejected the secure connection. No retry or exception was applied.";
        if(result==PROXY_OR_UNKNOWN)return "Proxy route could not be verified for comparison; no direct retry was attempted.";
        return "Android TLS comparison unavailable. Check the network and device time. No security settings changed.";
    }
    static String fingerprint(X509Certificate cert) {
        try {
            byte[] digest=MessageDigest.getInstance("SHA-256").digest(cert.getEncoded());
            StringBuilder hex=new StringBuilder(95);
            final char[] chars="0123456789ABCDEF".toCharArray();
            for(byte b:digest){if(hex.length()>0)hex.append(':');int v=b&255;hex.append(chars[v>>>4]).append(chars[v&15]);}
            return hex.toString();
        }catch(Exception ex){return "Unavailable";}
    }
    static String safeIssuer(X509Certificate cert) {
        try {
            String issuer=cert.getIssuerX500Principal().getName(javax.security.auth.x500.X500Principal.RFC2253);
            StringBuilder out=new StringBuilder();
            for(int i=0;i<issuer.length() && out.length()<220;i++) {
                char c=issuer.charAt(i);
                if(c>=' ' && c<='~')out.append(c);else out.append('?');
            }
            return out.length()==0?"Unavailable":out.toString();
        }catch(RuntimeException ex){return "Unavailable";}
    }
}
