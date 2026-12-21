#!/usr/bin/env python3
"""Host concurrency and cancellation tests for the unmodified Android retry wrapper.

Uses the pinned Eclipse compiler, real Java worker threads and simulated Android
network services. Local numeric addresses only. No device or live DNS is involved.
"""
import pathlib, tempfile, subprocess, sys

if len(sys.argv)!=2:
    raise SystemExit("Usage: python3 tests/qa413/check-dns413.py /path/to/pinned-sdk")
sdk=pathlib.Path(sys.argv[1]).resolve()
source=pathlib.Path(__file__).resolve().parents[2]/'helpers/navguard'
stubs={
 'annotation/TargetApi':'public @interface TargetApi { int value(); }',
 'os/Build':'public class Build { public static class VERSION {public static int SDK_INT=28;} }',
 'os/CancellationSignal':'''public class CancellationSignal {
   public boolean stopped; public void cancel(){stopped=true;}
 }''',
 'content/Context':'''public class Context {
   public <T>T getSystemService(Class<T> c){throw new UnsupportedOperationException();}
 }''',
 'net/ConnectivityManager':'''public class ConnectivityManager {
   public Network getActiveNetwork(){throw new UnsupportedOperationException();}
   public Object getDefaultProxy(){throw new UnsupportedOperationException();}
 }''',
 'net/Network':'''public class Network {
   public java.net.InetAddress[] getAllByName(String host) throws java.net.UnknownHostException {
     throw new java.net.UnknownHostException();
   }
 }''',
 'net/DnsResolver':'''import java.util.*;
 import java.net.InetAddress;
 public class DnsResolver {
   public static class DnsException extends Exception {}
   public interface Callback<T>{void onAnswer(T a,int r);void onError(DnsException e);}
   public static final int FLAG_EMPTY=0;
   public static int mode;
   public static android.os.CancellationSignal last;
   public static InetAddress[] fixtures;
   public static DnsResolver getInstance(){return new DnsResolver();}
   public void query(Network network,String host,int flags,java.util.concurrent.Executor run,
                     android.os.CancellationSignal cancel, Callback<List<InetAddress>> callback) {
     last=cancel;
     if(mode==0)run.execute(()->callback.onAnswer(Arrays.asList(fixtures),0));
     if(mode==1)run.execute(()->callback.onError(new DnsException()));
     if(mode==2)run.execute(()->callback.onAnswer(Arrays.asList(fixtures),3));
     if(mode==3)run.execute(()->callback.onAnswer(Collections.emptyList(),0));
     if(mode==4)throw new SecurityException();
     // Mode 5 leaves the callback pending until the wrapper times out.
   }
 }'''
}
program='''package com.kannova.app;
import android.net.*;
import java.net.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;
public class Check413 {
  static int n;
  static void ok(boolean b,String what){
    if(!b)throw new AssertionError(what);
    System.out.println("PASS "+what);n++;
  }
  public static void main(String[] args)throws Exception{
    InetAddress[] answers={InetAddress.getByName("::1"), InetAddress.getByName("127.0.0.1")};
    CountDownLatch release=new CountDownLatch(1);
    AtomicInteger started=new AtomicInteger();
    AtomicReference<Thread> worker=new AtomicReference<>();
    Network slow=new Network(){
      public InetAddress[] getAllByName(String h){
        started.incrementAndGet();worker.set(Thread.currentThread());
        try{release.await();}catch(InterruptedException ex){throw new AssertionError(ex);}
        return answers;
      }
    };
    Network fast=new Network(){public InetAddress[] getAllByName(String h){return answers;}};
    String host="test.invalid";
    long start=System.nanoTime();
    ok(SecureRetryAndroid410.legacyResolve(slow,host)==null,"legacy lookup times out without an answer");
    long elapsed=TimeUnit.NANOSECONDS.toMillis(System.nanoTime()-start);
    ok(elapsed>=3900&&elapsed<7000,"bounded legacy wait ("+elapsed+" ms)");
    ok(worker.get()!=null&&worker.get().isDaemon(),"blocked lookup is a daemon");
    for(int i=0;i<100;i++)if(SecureRetryAndroid410.legacyResolve(slow,host)!=null)throw new AssertionError();
    ok(started.get()==1,"100 retries do not spawn additional blocked workers");
    release.countDown();worker.get().join(3000);
    ok(!worker.get().isAlive(),"worker exits after resolution");
    ok(Arrays.equals(answers,SecureRetryAndroid410.legacyResolve(fast,host)),"legacy resolution resumes and preserves both address families");
    ok(SecureRetryAndroid410.legacyResolve(new Network(),host)==null,"legacy failure returns no addresses");
    ok(Arrays.equals(answers,SecureRetryAndroid410.legacyResolve(fast,host)),"legacy failure releases its slot");
    DnsResolver.fixtures=answers;
    String[] labels={"both families","callback error","nonzero DNS code","no addresses","platform exception","timeout"};
    for(int i=0;i<labels.length;i++){
      DnsResolver.mode=i;DnsResolver.last=null;
      InetAddress[] got=SecureRetryAndroid410.Api29.resolve(fast,host);
      ok(i==0?Arrays.equals(answers,got):got==null,"API 29 fake service result for "+labels[i]);
      ok(DnsResolver.last!=null && DnsResolver.last.stopped,"cancel signal for "+labels[i]);
    }
    Thread.currentThread().interrupt();
    InetAddress[] got=SecureRetryAndroid410.Api29.resolve(fast,host);
    ok(Thread.interrupted()&&got==null&&DnsResolver.last.stopped,"interruption preserved and Android request cancelled");
    System.out.println("HOST DNS checks passed="+n);
  }
}'''
with tempfile.TemporaryDirectory(prefix='dns413-') as tmp:
    tmp=pathlib.Path(tmp)
    paths=[]
    for n,body in stubs.items():
        path=tmp/'android'/(n+'.java')
        path.parent.mkdir(exist_ok=True,parents=True)
        path.write_text('package android.'+n.split('/')[0]+';\n'+body+'\n')
        paths.append(path)
    test=tmp/'Check413.java'
    test.write_text(program)
    subprocess.run(['java','-jar',sdk/'ecj.jar','-8','-proc:none','-nowarn','-d',tmp,
                    *paths,test,source/'SecureRetry410.java',source/'SecureRetryAndroid410.java'],check=True)
    subprocess.run(['java','-cp',tmp,'com.kannova.app.Check413'],check=True,timeout=30)
