package com.kannova.app;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.os.Build;
import android.os.CancellationSignal;
import java.net.InetAddress;
import java.net.URI;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.FutureTask;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/** Android wrapper for bounded default-route comparison. API 29+ DNS is cancellable;
 * API 26-28 uses the active network resolver with a bounded wait and at most
 * one daemon lookup. Never select another network or install a trust anchor.
 */
final class SecureRetryAndroid410 {
    private static boolean sameRoute(ConnectivityManager cm,Network network) {
        try{return network!=null && network.equals(cm.getActiveNetwork()) && cm.getDefaultProxy()==null;}
        catch(RuntimeException ex){return false;}
    }
    static int probe(Context context,String address) {
        URI u=SecureRetry410.candidate(address);
        if(u==null)return SecureRetry410.UNAVAILABLE;
        ConnectivityManager cm;
        Network network;
        try {
            cm=context.getSystemService(ConnectivityManager.class);
            if(cm==null)return SecureRetry410.UNAVAILABLE;
            network=cm.getActiveNetwork();
            if(!sameRoute(cm,network) || !SecureRetry410.directRoute(u))return SecureRetry410.PROXY_OR_UNKNOWN;
        }catch(RuntimeException ex){return SecureRetry410.UNAVAILABLE;}
        InetAddress numeric=SecureRetry410.numericIPv4(u.getHost());
        InetAddress[] answers=numeric!=null?new InetAddress[]{numeric}:
            (Build.VERSION.SDK_INT>=29?Api29.resolve(network,u.getHost()):legacyResolve(network,u.getHost()));
        if(!sameRoute(cm,network))return SecureRetry410.PROXY_OR_UNKNOWN;
        final ConnectivityManager active=cm;
        final Network selected=network;
        return SecureRetry410.probeAnswers(address,answers,()->sameRoute(active,selected));
    }

    // Interrupting getAllByName cannot reliably cancel a libc lookup. Release the
    // slot only after its worker actually returns, even if the caller timed out.
    private static final AtomicBoolean resolving=new AtomicBoolean();
    static InetAddress[] legacyResolve(Network network,String host) {
        if(!resolving.compareAndSet(false,true))return null;
        try {
            FutureTask<InetAddress[]> query=new FutureTask<>(()->{
                try{return network.getAllByName(host);}finally{resolving.set(false);}
            });
            Thread worker=new Thread(query,"Kannova DNS check");
            worker.setDaemon(true);
            worker.start();
            try{return query.get(4,TimeUnit.SECONDS);}
            catch(InterruptedException interrupted){Thread.currentThread().interrupt();return null;}
            catch(Exception ignored){return null;}
        }catch(RuntimeException failure){resolving.set(false);return null;}
    }
    @android.annotation.TargetApi(29)
    static final class Api29 {
        static InetAddress[] resolve(Network network,String host) {
            final CancellationSignal cancel=new CancellationSignal();
            final CountDownLatch done=new CountDownLatch(1);
            final AtomicReference<InetAddress[]> result=new AtomicReference<>();
            try {
                android.net.DnsResolver.getInstance().query(network, host,
                    android.net.DnsResolver.FLAG_EMPTY, Runnable::run, cancel,
                    new android.net.DnsResolver.Callback<List<InetAddress>>() {
                        public void onAnswer(List<InetAddress> answer,int rcode) {
                            if(rcode==0 && answer!=null && !answer.isEmpty())result.set(answer.toArray(new InetAddress[0]));
                            done.countDown();
                        }
                        public void onError(android.net.DnsResolver.DnsException error){done.countDown();}
                    });
                if(!done.await(4000L,TimeUnit.MILLISECONDS))return null;
                return result.get();
            }catch(InterruptedException ex){Thread.currentThread().interrupt();return null;}
             catch(RuntimeException ex){return null;}
            finally {cancel.cancel();}
        }
    }
}
