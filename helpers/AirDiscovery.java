package com.kannova.app;

import android.content.Context;
import android.net.nsd.NsdManager;
import android.net.nsd.NsdServiceInfo;
import java.net.InetAddress;
import java.util.Base64;
import java.util.Arrays;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Local discovery while the TV can accept trusted reconnects. Service metadata is only an
 * address hint. Never grant trust or send a credential before TLS pin validation.
 */
@SuppressWarnings("deprecation")
final class AirDiscovery {
    private static final String SERVICE = "_kannova._tcp.";
    private final NsdManager nsd;
    private final CountDownLatch done = new CountDownLatch(1);
    private final AtomicBoolean resolving = new AtomicBoolean();
    private volatile NsdManager.RegistrationListener advertisement;
    private volatile NsdManager.DiscoveryListener discovery;
    private volatile boolean closed;
    private volatile AirLinkProtocol.Ticket resolved;

    AirDiscovery(Context context) { nsd=context.getApplicationContext().getSystemService(NsdManager.class); }
    private static String tag(byte[] digest) throws Exception {
        return "Kannova-" + Base64.getUrlEncoder().withoutPadding().encodeToString(
                Arrays.copyOf(AirLinkProtocol.hash(digest),12));
    }
    synchronized void advertise(int port,byte[] digest) {
        if (closed || nsd==null) return;
        try {
            NsdServiceInfo info = new NsdServiceInfo();
            info.setServiceName(tag(digest));
            info.setServiceType(SERVICE);
            info.setPort(port);
            advertisement = new NsdManager.RegistrationListener() {
                public void onServiceRegistered(NsdServiceInfo i) {
                    if (closed) unregister(this);
                }
                public void onRegistrationFailed(NsdServiceInfo i,int e) {}
                public void onUnregistrationFailed(NsdServiceInfo i,int e) {}
                public void onServiceUnregistered(NsdServiceInfo i) {}
            };
            nsd.registerService(info,NsdManager.PROTOCOL_DNS_SD,advertisement);
        } catch (Exception unavailable) { advertisement=null; }
    }

    AirLinkProtocol.Ticket locate(AirLinkProtocol.Lan lan,AirLinkProtocol.Ticket saved) throws Exception {
        if (nsd!=null) {
            String expected = tag(AirLinkProtocol.hash(saved.token));
            synchronized (this) {
                if (closed) return null;
                discovery = new NsdManager.DiscoveryListener() {
                    public void onDiscoveryStarted(String type) {}
                    public void onDiscoveryStopped(String type) { done.countDown(); }
                    public void onStartDiscoveryFailed(String type,int code) { done.countDown(); }
                    public void onStopDiscoveryFailed(String type,int code) { done.countDown(); }
                    public void onServiceLost(NsdServiceInfo info) {}
                    public void onServiceFound(NsdServiceInfo info) {
                        if (closed || !expected.equals(info.getServiceName())
                                || !resolving.compareAndSet(false,true)) return;
                        try {
                            nsd.resolveService(info,new NsdManager.ResolveListener() {
                                public void onResolveFailed(NsdServiceInfo i,int code) { resolving.set(false); }
                                public void onServiceResolved(NsdServiceInfo i) {
                                    if (closed) return;
                                    InetAddress ip = i.getHost();
                                    if (lan.allows(ip) && i.getPort()>=1024 && i.getPort()<=65535) {
                                        AirLinkProtocol.Ticket found = new AirLinkProtocol.Ticket(ip,i.getPort(),saved.pin,saved.token);
                                        found.fromDiscovery=true;
                                        resolved=found;
                                        done.countDown();
                                    } else resolving.set(false);
                                }
                            });
                        } catch (RuntimeException unavailable) { resolving.set(false); }
                    }
                };
                try { nsd.discoverServices(SERVICE,NsdManager.PROTOCOL_DNS_SD,discovery); }
                catch (RuntimeException unavailable) { done.countDown(); }
            }
            done.await(4200,TimeUnit.MILLISECONDS);
            close();
        }
        // Some routers suppress mDNS. Retry the last address with its original
        // public-key pin, on the active private subnet only.
        return resolved!=null ? resolved : lan.allows(saved.address) ? saved : null;
    }

    private void unregister(NsdManager.RegistrationListener listener) {
        try { nsd.unregisterService(listener); } catch (RuntimeException ignored) {}
    }
    synchronized void close() {
        if (closed) return;
        closed=true;
        done.countDown();
        if (advertisement!=null) unregister(advertisement);
        if (discovery!=null) try { nsd.stopServiceDiscovery(discovery); } catch (RuntimeException ignored) {}
    }
}
