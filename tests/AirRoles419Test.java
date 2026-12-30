package com.kannova.app;

import java.util.Arrays;
import static com.kannova.app.AirLinkProtocol.*;
import static com.kannova.app.AirLink39Test.*;

/** Two independent simulated device stores and real local TLS connections in both directions. */
public final class AirRoles419Test {
    static class Device {
        final String name;
        final Identity identity;
        byte[] remote;
        Ticket receiver;
        volatile int port;
        Device(String model) throws Exception { name=model;identity=certificate(); }
        Endpoint endpoint(Device other) {
            return new Endpoint() {
                @Override Identity serverIdentity(){ return identity; }
                @Override String model(){ return name; }
                @Override void advertise(int p, byte[] digest){port=p;}
                @Override byte[] trusted(){return remote;}
                @Override boolean rememberPhone(byte[] digest){ remote=digest.clone();return true; }
                @Override boolean rememberTv(Ticket t){ receiver=copy(t);return true; }
                @Override Ticket restore(Lan lan)throws Exception{
                    if(receiver==null)return null;
                    return new Ticket(ip("10.2.3.7"),other.port,receiver.pin.clone(),receiver.token.clone());
                }
            };
        }
    }

    static void exercise(Device display, Device controller, boolean saved) throws Exception {
        display.port=0;
        try (Endpoint host=display.endpoint(controller);Endpoint client=controller.endpoint(display)) {
            if (saved) {
                host.hostTrusted();
                for(int n=0;n<300 && display.port==0;n++)Thread.sleep(10);
                check(display.port!=0);
                client.reconnect();
                check(host.next().equals("Saved • "+controller.name));
            } else {
                host.host();
                String uri=host.next();
                check(valid(uri));
                client.join(uri);
                String code=client.next();
                check(code.matches("[0-9]{4}"));
                check(host.next().equals("New • "+controller.name+" • "+code));
                check(!client.send("premature"));
                host.approve(true,true);
            }
            check(host.next().equals("connected") && client.next().equals("connected"));
            check(Arrays.equals(hash(controller.receiver.token), display.remote));
            check(client.send("{\"op\":\"click\"}") && host.next().equals("{\"op\":\"click\"}"));
            check(host.send("ack") && client.next().equals("ack"));
            client.close();
            check(host.next().equals("closed"));
        }
    }
    public static void main(String[] args) throws Exception {
        Device phone=new Device("Phone"),tablet=new Device("Tablet");
        exercise(tablet,phone,false);
        check(phone.remote==null && tablet.receiver==null);
        exercise(phone,tablet,false);
        check(!Arrays.equals(tablet.remote,phone.remote));
        exercise(tablet,phone,true);
        exercise(phone,tablet,true);
        tablet.remote=null;
        phone.receiver=null;
        exercise(phone,tablet,true);
        System.out.println("PASS "+checks+" role reversal, pairing, control, reconnect and one-way removal checks");
    }
}
