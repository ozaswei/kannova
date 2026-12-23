package com.kannova.app;
import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.security.KeyStore;
import java.security.cert.X509Certificate;
import java.util.*;
import java.util.concurrent.*;
import javax.net.SocketFactory;
import javax.net.ssl.*;
import static com.kannova.app.AirLinkProtocol.*;

/** Full TLS sessions over loopback. Only discovery, identity source and storage adapters are substitutes. */
public final class AirLink39Test {
    static int checks;
    static void check(boolean ok) { if (!ok) throw new AssertionError("case "+(checks+1)); checks++; }
    static InetAddress ip(String s) throws IOException { return InetAddress.getByName(s); }
    static Identity certificate() throws Exception {
        Path dir = Files.createTempDirectory("air-local");
        Path file = dir.resolve("ephemeral.p12");
        try {
            String ephemeral = UUID.randomUUID().toString();
            ProcessBuilder builder = new ProcessBuilder("keytool","-genkeypair","-alias","test","-keyalg","EC",
                "-groupname","secp256r1","-keystore",file.toString(),"-storetype","PKCS12",
                "-storepass:env","KAN_TEST_STORE","-dname","CN=Test","-validity","1");
            builder.environment().put("KAN_TEST_STORE",ephemeral);
            Process p = builder.start();
            if (p.waitFor()!=0) throw new IOException("Test identity creation failed");
            KeyStore store=KeyStore.getInstance("PKCS12");
            try(InputStream in=Files.newInputStream(file)) {store.load(in,ephemeral.toCharArray());}
            KeyManagerFactory km=KeyManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
            km.init(store,ephemeral.toCharArray());
            return new Identity(km.getKeyManagers()[0],(X509Certificate)store.getCertificate("test"));
        } finally {Files.deleteIfExists(file);Files.deleteIfExists(dir);}
    }
    static final class Network extends SocketFactory {
        public Socket createSocket() {
            return new Socket() {
                public void connect(SocketAddress to, int ms) throws IOException {
                    super.connect(new InetSocketAddress("127.0.0.1",((InetSocketAddress)to).getPort()),ms);
                }
            };
        }
        public Socket createSocket(InetAddress a,int p){throw new AssertionError();}
        public Socket createSocket(String a,int p){throw new AssertionError();}
        public Socket createSocket(InetAddress a,int p,InetAddress b,int q){throw new AssertionError();}
        public Socket createSocket(String a,int p,InetAddress b,int q){throw new AssertionError();}
    }
    static final class Events implements Listener {
        final BlockingQueue<String> queue=new LinkedBlockingQueue<>();
        public void onCode(String uri) {
            // Production QR parsing rejects loopback. Convert only the test address.
            byte[] bytes=Base64.getUrlDecoder().decode(uri.substring(uri.indexOf('#')+1));
            bytes[1]=10; bytes[2]=2; bytes[3]=3; bytes[4]=4;
            queue.add(PREFIX+Base64.getUrlEncoder().withoutPadding().encodeToString(bytes));
        }
        public void onRequest(String name){queue.add(name);}
        public void onVerify(String code){queue.add(code);}
        public void onConnected(){queue.add("connected");}
        public void onClosed(String reason){queue.add("closed");}
        public void onMessage(String json){
            if (json.startsWith("{\"op\":\"move\"")) {
                try{Thread.sleep(30);}catch(InterruptedException ignored){}
            } else queue.add(json);
        }
        String next() throws Exception {
            String item=queue.poll(6,TimeUnit.SECONDS);
            if(item==null)throw new AssertionError("missing event "+(checks+1));
            return item;
        }
    }
    static Identity key;
    static volatile byte[] known;
    static Ticket saved;
    static volatile int servicePort;
    static boolean preventSave;
    static Ticket copy(Ticket t) {return t==null ? null : new Ticket(t.address,t.port,t.pin.clone(),t.token.clone());}
    static class Endpoint extends AirLinkProtocol {
        final Events events;
        Endpoint(Events e,Executor ex){super(e,ex);events=e;}
        Endpoint(){this(new Events(),Runnable::run);}
        String next() throws Exception {return events.next();}
        @Override Identity serverIdentity(){return key;}
        @Override String model(){return "Sampler\u202e\n";}
        @Override long now(){return System.nanoTime()/1000000;}
        @Override Lan localNetwork() throws Exception {
            return new Lan(ip("127.0.0.1"),8,new Network()) {
                @Override boolean allows(InetAddress peer) {
                    return peer.isLoopbackAddress() || peer.getHostAddress().startsWith("10.2.3.");
                }
            };
        }
        @Override void advertise(int port,byte[] digest){servicePort=port;}
        @Override void stopDiscovery(){}
        @Override Ticket restore(Lan lan)throws Exception{
            return saved==null ? null : new Ticket(ip("10.2.3.7"),servicePort,saved.pin.clone(),saved.token.clone());
        }
        @Override byte[] trusted(){return known;}
        @Override int ambientPollMillis(){return 1000;}
        @Override boolean rememberPhone(byte[] digest){if(preventSave)return false;known=digest.clone();return true;}
        Ticket previous;
        @Override boolean rememberTv(Ticket t){previous=saved;saved=copy(t);return true;}
        void rollbackTv(){saved=previous;}
    }
    static void testWire() throws Exception {
        check(!valid("kannova://pair#") && !valid(null) && !valid("https://example.com"));
        InetAddress local=ip("192.168.5.1");
        check(sameLan(local,24,ip("192.168.5.221")));
        for(String address:Arrays.asList("192.168.5.255","192.168.5.1","192.168.5.0","192.168.4.1",
                "127.0.0.1","255.255.255.255","224.0.0.1","169.254.4.1","::1","10.0.0.1"))
            check(!sameLan(local,24,ip(address)));
        for(byte[] bad:new byte[][]{{0,1,(byte)0xff},{32,1},{0,2,97}}) {
            try { readFrame(new DataInputStream(new ByteArrayInputStream(bad)));throw new AssertionError(); }
            catch(IOException expected){check(true);}
        }
    }
    static String approvedVoice;
    static void initial() throws Exception {
        try(Endpoint host = new Endpoint(); Endpoint phone = new Endpoint()) {
            host.host(); String qr = host.next();
            check(valid(qr));
            for(int i=0;i<2;i++){
                Ticket malformed=Ticket.parse(qr);
                if(i==0) malformed.pin[2]^=1; else malformed.token[1]^=1;
                try(Endpoint invalid=new Endpoint()){
                    invalid.join(malformed.uri());
                    String first=invalid.next();
                    check(first.equals("closed") || i==1 && invalid.next().equals("closed"));
                    check(host.events.queue.isEmpty());
                }
            }
            phone.join(qr);
            String code=phone.next();
            check(code.matches("[0-9]{4}"));
            check(host.next().equals("New • Sampler • "+code));
            check(!phone.send("{}") && !host.send("{}"));
            host.approve(true,true);
            check(host.next().equals("connected") && phone.next().equals("connected"));
            approvedVoice=host.micIdentity417;
            check("Sampler".equals(host.micName417));
            check(approvedVoice!=null&&approvedVoice.equals(phone.micIdentity417));
            check(!approvedVoice.equals(Base64.getEncoder().encodeToString(known)));
            check(Arrays.equals(hash(saved.token),known) && !Arrays.equals(saved.token,Ticket.parse(qr).token));
            check(phone.send("Hello 🌟") && host.next().equals("Hello 🌟"));
            check(host.send("confirmed") && phone.next().equals("confirmed"));
            try(Endpoint replay=new Endpoint()) { replay.join(qr);check(replay.next().equals("closed")); }
            phone.close();check(host.next().equals("closed"));
        }
    }
    static void reconnect() throws Exception {
        ExecutorService main=Executors.newSingleThreadExecutor();
        try(Endpoint host=new Endpoint(new Events(),main);Endpoint phone=new Endpoint()){
            host.host();check(valid(host.next()));
            saved.pin[0]^=1;
            try(Endpoint invalid = new Endpoint()) {invalid.reconnect();check(invalid.next().equals("closed"));}
            saved.pin[0]^=1;
            saved.token[0]^=1;
            try(Endpoint invalid = new Endpoint()) {invalid.reconnect();check(invalid.next().equals("closed"));}
            saved.token[0]^=1;
            phone.reconnect();
            check(host.next().equals("Saved • Sampler"));
            check(approvedVoice.equals(host.micIdentity417));
            check(host.next().equals("connected") && phone.next().equals("connected"));
            int sent=0;
            for(int i=0;i<180;i++) {
                if (phone.send("{\"op\":\"move\",\"x\":0.001,\"y\":0.0}",true))sent++;
                Thread.sleep(3);
            }
            check(sent>64);
            check(phone.send("click") && host.next().equals("click"));
            for(int i=0;i<40;i++) {
                String event="control-"+i;
                check(phone.send(event) && host.next().equals(event));
            }
            if (Boolean.getBoolean("longIdle")) {
                Thread.sleep(19000);
                check(phone.send("idle-ok") && host.next().equals("idle-ok"));
            }
        } finally {main.shutdownNow();}
    }
    static void failedReplacement() throws Exception {
        byte[] savedBefore = saved.token.clone();
        preventSave=true;
        try(Endpoint host=new Endpoint();Endpoint phone=new Endpoint()) {
            host.host(); phone.join(host.next());
            check(host.next().endsWith(phone.next()));
            host.approve(true,true);
            check(host.next().equals("closed") && phone.next().equals("closed"));
            check(Arrays.equals(savedBefore,saved.token) && Arrays.equals(known,hash(savedBefore)));
        } finally {preventSave=false;}
    }
    static int awaitAdvertisement() throws Exception {
        long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(6);
        while(servicePort == 0 && System.nanoTime() < deadline) Thread.sleep(10);
        check(servicePort >= 1024);
        return servicePort;
    }
    static void ambient() throws Exception {
        // No QR possession grants access to a saved-peer-only receiver.
        servicePort = 0;
        try(Endpoint host=new Endpoint(); Endpoint phone=new Endpoint()){
            host.hostTrusted();
            int port=awaitAdvertisement();
            check(host.events.queue.poll(250,TimeUnit.MILLISECONDS)==null);
            Ticket qrOnly = new Ticket(ip("10.2.3.7"),port,saved.pin.clone(),saved.token.clone());
            try(Endpoint other=new Endpoint()) {
                other.join(qrOnly.uri());
                String value=other.next();
                check(value.equals("closed") || other.next().equals("closed"));
                check(host.events.queue.isEmpty());
            }
            // An invalid saved capability cannot enter the paused QR mode.
            saved.token[0]^=1;
            try(Endpoint other=new Endpoint()) {other.reconnect();check(other.next().equals("closed"));}
            finally{saved.token[0]^=1;}
            check(host.events.queue.isEmpty());
            phone.reconnect();
            check(host.next().equals("Saved • Sampler"));
            check(approvedVoice.equals(host.micIdentity417));
            check(host.next().equals("connected")&&phone.next().equals("connected"));
            check(phone.send("ambient-typed URL") && host.next().equals("ambient-typed URL"));
            phone.close();
            check(host.next().equals("closed"));
        }
        // Relaunch the listener without making a QR code or saving a new token.
        servicePort=0;
        try(Endpoint host=new Endpoint();Endpoint phone=new Endpoint()) {
            host.hostTrusted();awaitAdvertisement();
            phone.reconnect();
            check(host.next().equals("Saved • Sampler"));
            check(approvedVoice.equals(host.micIdentity417));
            check(host.next().equals("connected")&&phone.next().equals("connected"));
        }
        // Revocation must invalidate idle listener; no unauthenticated callback.
        byte[] old=known;
        servicePort=0;
        try(Endpoint host=new Endpoint()){
            host.hostTrusted();awaitAdvertisement();
            known=null;
            check(host.next().equals("closed"));
        } finally { known=old; }
        servicePort=0;
        known=null;
        try(Endpoint host=new Endpoint()){
            host.hostTrusted();
            check(host.next().equals("closed") && servicePort==0);
        } finally {known=old;}
    }
    static void revoke() throws Exception {
        known=null;
        try(Endpoint host=new Endpoint();Endpoint phone=new Endpoint()){
            host.host();String qr=host.next();
            phone.reconnect();
            check(phone.next().equals("closed") && host.events.queue.isEmpty());
            try(Endpoint other=new Endpoint()) {
                other.join(qr);
                check(host.next().endsWith(other.next()));
                host.approve(false,true);
                check(other.next().equals("closed") && host.next().equals("closed"));
                check(known==null);
            }
        }
        saved=null;
        try(Endpoint phone=new Endpoint()) {
            phone.reconnect();check(phone.next().equals("closed"));
        }
        try(Endpoint host=new Endpoint();Endpoint phone=new Endpoint()){
            host.host();phone.join(host.next()); check(host.next().endsWith(phone.next()));
            host.approve(true);
            check(phone.next().equals("connected") && host.next().equals("connected"));
            check(saved==null && known==null);
        }
    }
    public static void main(String[] args) throws Exception {
        testWire();key=certificate();initial();failedReplacement();reconnect();ambient();revoke();
        System.out.println("PASS "+checks+" TLS, saved-peer, flood and reconnect checks.");
    }
}
