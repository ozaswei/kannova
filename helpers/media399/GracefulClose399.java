package com.kannova.app;

import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;
import org.mozilla.geckoview.GeckoRuntime;
import java.util.*;

/** Explicit Close app only. Never shuts down Gecko after ordinary backgrounding/rotation.
 * Waits for Gecko/native Activities to finish; leaves independent Activity tasks intact.
 */
final class GracefulClose399 {
    private static final String TAG="KannovaClose";
    private static final Handler main=new Handler(Looper.getMainLooper());
    private static final Map<MainActivity,Integer> live=new IdentityHashMap<>();
    private static final Map<Integer,Request> closing=new HashMap<>();
    private static long generation=0;
    private static boolean shutdownPending;
    static void register(MainActivity activity){
        generation++;
        live.put(activity, activity.getTaskId());
    }
    static void destroyed(MainActivity activity) {
        Integer id=live.remove(activity);
        if(id==null)return;
        Request request=closing.get(id);
        if(request==null)return;
        // A same-task Activity may still be destroying. Other tasks are independent.
        if(live.containsValue(id))return;
        closing.remove(id);
        if(!request.finishRequested||!live.isEmpty()||shutdownPending)return;
        long stamp=++generation;
        // Allow Android to return from Activity.onDestroy before native shutdown.
        main.post(()->shutdown(stamp));
    }
    static void request(MainActivity a) {
        if(a.isFinishing()||a.isDestroyed())return;
        if(!live.containsKey(a))register(a);
        int task=a.getTaskId();
        if(closing.containsKey(task)){a.toast("Close requested; waiting for current work.");return;}
        Request r=new Request(a,task);
        closing.put(task,r);
        if(busy(task))a.toast("Waiting for active extension setup before closing.");
        r.poll();
    }
    static boolean busy(int task){
        for(Map.Entry<MainActivity,Integer> entry:new ArrayList<>(live.entrySet())){
            if(entry.getValue()==task&&Upstream399.busy(entry.getKey()))return true;
        }
        return false;
    }
    static final class Request {
        final MainActivity a;final int task;final long start=SystemClock.elapsedRealtime();
        boolean finishRequested,cancelSent;
        Request(MainActivity a,int task){this.a=a;this.task=task;}
        void poll(){
            if(closing.get(task)!=this)return;
            if(a.isFinishing()||a.isDestroyed()){
                closing.remove(task);return;
            }
            if(busy(task)){
                long elapsed=SystemClock.elapsedRealtime()-start;
                if(elapsed>=120000&&!cancelSent){
                    cancelSent=true;
                    for(Map.Entry<MainActivity,Integer> e:new ArrayList<>(live.entrySet()))
                        if(e.getValue()==task&&Upstream399.busy(e.getKey()))Upstream399.cancelPending(e.getKey());
                }
                if(elapsed>=150000){
                    closing.remove(task);
                    a.toast("Extension operation has not confirmed cancellation. Try Close app again after it finishes.");
                    return;
                }
                main.postDelayed(this::poll,500);
                return;
            }
            finishRequested=true;
            Log.i(TAG,"Explicit close: wait for Activity cleanup");
            try {
                if(a.isTaskRoot())a.finishAndRemoveTask();
                else a.finishAffinity();
            }catch(RuntimeException e){
                finishRequested=false;
                closing.remove(task);
                a.toast("Unable to close this task.");
            }
        }
    }
    private static void shutdown(long stamp) {
        if(generation!=stamp||!live.isEmpty()||shutdownPending)return;
        GeckoRuntime r=GeckoBrowser.runtime;
        if(r==null)return;
        // Don't supersede a delegate installed by another component.
        GeckoRuntime.Delegate previous=r.getDelegate();
        shutdownPending=true;
        r.setDelegate(()->{
            if(previous!=null)previous.onShutdown();
            Log.i(TAG,"Gecko native exit confirmed");
            if(shutdownPending&&generation==stamp&&live.isEmpty()){
                Log.i(TAG,"Graceful shutdown complete");
                // Runtime cannot be restarted in the same process. Termination only
                // after real native callback, with all tracked Activities gone.
                Process.killProcess(Process.myPid());
            }
        });
        try {
            Log.i(TAG,"All browser Activities cleaned up; requesting Gecko shutdown");
            r.shutdown();
        } catch(RuntimeException e){
            shutdownPending=false;
            r.setDelegate(previous);
            Log.w(TAG,"Gecko shutdown request rejected",e);
        }
    }
}
