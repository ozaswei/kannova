package com.kannova.app;
import java.net.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;
import static com.kannova.app.AirLinkProtocol.*;

/** New 399 reconstruction tests: real TLS saved-port fallback and controlled queue pressure. */
public final class AirLink399Test {
    static int checks;
    static void check(boolean ok,String text){if(!ok)throw new AssertionError(text);checks++;}
    static void reconnect() throws Exception {
        AirLink39Test.key=AirLink39Test.certificate();
        AirLink39Test.initial();
        AirLink39Test.servicePort=0;
        try(AirLink39Test.Endpoint host=new AirLink39Test.Endpoint()){
            host.hostTrusted();int port=AirLink39Test.awaitAdvertisement();
            check(port==PREFERRED_PORT,"fixture must own preferred port");
            int stale;
            try(ServerSocket ephemeral=new ServerSocket(0,1,InetAddress.getLoopbackAddress())){stale=ephemeral.getLocalPort();}
            AirLink39Test.Endpoint saved=new AirLink39Test.Endpoint(){
                @Override Ticket restore(Lan lan)throws Exception{
                    Ticket t=super.restore(lan);return new Ticket(t.address,stale,t.pin,t.token);
                }
            };
            try(AirLink39Test.Endpoint phone=saved){
                phone.reconnect();
                check(host.next().equals("Saved • Sampler"),"saved approval");
                check(host.next().equals("connected")&&phone.next().equals("connected"),"fallback connection");
                check(phone.send("after-fallback")&&host.next().equals("after-fallback"),"real encrypted frame");
                phone.close();check(host.next().equals("closed"),"cleanup");
            }
        }
        // A stale NSD result does not trigger an untrusted alternate address/port.
        AirLink39Test.servicePort=0;
        try(AirLink39Test.Endpoint host=new AirLink39Test.Endpoint()){
            host.hostTrusted();int port=AirLink39Test.awaitAdvertisement();
            check(port==PREFERRED_PORT,"second preferred port");
            int stale;
            try(ServerSocket ephemeral=new ServerSocket(0,1,InetAddress.getLoopbackAddress())){stale=ephemeral.getLocalPort();}
            try(AirLink39Test.Endpoint discovered=new AirLink39Test.Endpoint(){
                @Override Ticket restore(Lan lan)throws Exception{
                    Ticket t=super.restore(lan),bad=new Ticket(t.address,stale,t.pin,t.token);bad.fromDiscovery=true;return bad;
                }
            }){
                discovered.reconnect();
                check(discovered.next().equals("closed"),"stale discovery fails without retry");
                check(host.events.queue.isEmpty(),"host was never contacted");
            }
            try(AirLink39Test.Endpoint wrongPin=new AirLink39Test.Endpoint(){
                @Override Ticket restore(Lan lan)throws Exception{
                    Ticket t=super.restore(lan);t.pin[0]^=1;return new Ticket(t.address,stale,t.pin,t.token);
                }
            }){
                wrongPin.reconnect();check(wrongPin.next().equals("closed"),"fallback retains pin");
                check(host.events.queue.isEmpty(),"no approval to pin mismatch");
            }
        }
    }
    static void queue()throws Exception{
        Field connected=AirLinkProtocol.class.getDeclaredField("connected"),outbound=AirLinkProtocol.class.getDeclaredField("outbound");
        connected.setAccessible(true);outbound.setAccessible(true);
        try(AirLink39Test.Endpoint endpoint=new AirLink39Test.Endpoint()){
            // No network consumer; force deterministic queue pressure, no claims about RTT.
            connected.setBoolean(endpoint,true);
            ExecutorService pool=Executors.newFixedThreadPool(8);
            CountDownLatch start=new CountDownLatch(1);
            List<Future<Boolean>> futures=new ArrayList<>();
            for(int i=0;i<200;i++) futures.add(pool.submit(()->{start.await();return endpoint.send("{\"op\":\"scroll\",\"amount\":0.04}",true);}));
            start.countDown();int accepted=0;
            for(Future<Boolean> f:futures)if(f.get(5,TimeUnit.SECONDS))accepted++;
            pool.shutdownNow();
            check(accepted==4,"exact bounded accepted scroll count");
            BlockingQueue<?> q=(BlockingQueue<?>)outbound.get(endpoint);
            check(q.size()==4,"queue count");
            check(!endpoint.send("{\"op\":\"move\",\"x\":0.01,\"y\":0.0}",true),"motion denied under pressure");
            for(int i=0;i<12;i++)check(endpoint.send("retained"+i),"reserved retained edge "+i);
            check(q.size()==16,"retained reserve filled");
        }
    }
    public static void main(String[] args)throws Exception{
        reconnect();queue();System.out.println("PASS "+checks+" new actual TLS fallback + modeled outbound pressure assertions");
    }
}
