package com.kannova.app;

import android.app.AlertDialog;
import android.content.Context;
import android.view.View;
import android.widget.*;
import java.util.ArrayList;

/** Same legacy download dialog and actions, with a single asynchronous refresh.
 * Stale results cannot reopen a dismissed dialog or replace a private session.
 */
final class MediaLibrary399 implements Runnable {
    private final Downloads d;
    private final AlertDialog dialog;
    private final ListView list;
    private final TextView status;
    private final ArrayList<Downloads.Item> live=new ArrayList<>();
    private final ArrayList<String> rows=new ArrayList<>();
    private final ArrayAdapter<String> adapter;
    private boolean pending;
    private MediaLibrary399(Downloads d){
        this.d=d;
        Context ctx=LegacyDialogs.downloadContext(d.a);
        LinearLayout body=new LinearLayout(ctx);body.setOrientation(LinearLayout.VERTICAL);
        status=new TextView(ctx);status.setText("Loading downloads…");
        int p=(int)(16*ctx.getResources().getDisplayMetrics().density+.5f);
        status.setPadding(p,p,p,p);
        body.addView(status,new LinearLayout.LayoutParams(-1,-2));
        list=new ListView(ctx);
        body.addView(list,new LinearLayout.LayoutParams(-1,-2));
        adapter=new ArrayAdapter<>(ctx,android.R.layout.simple_list_item_1,rows);
        list.setAdapter(adapter);
        dialog=LegacyDialogs.downloadBuilder(d.a).setTitle("Download library")
            .setView(body)
            .setNegativeButton("Close",null)
            .setNeutralButton("Direct URL",(v,which)->d.direct()).create();
        list.setOnItemClickListener((p1,v,position,id)->{
            if(!isOpen()||position<0||position>=live.size())return;
            Downloads.Item item=live.get(position);
            dialog.dismiss();d.actions(item);
        });
        dialog.setOnDismissListener(v->d.a.handler.removeCallbacks(this));
    }
    static void show(Downloads d){
        if(!MediaRecovery399.allowed(d.a)){d.a.toast("Downloads unavailable in this session.");return;}
        MediaLibrary399 pane=new MediaLibrary399(d);
        LegacyDialogs.showDownload(pane.dialog);
        pane.run();
    }
    private boolean isOpen(){return dialog.isShowing()&&MediaRecovery399.allowed(d.a);}
    @Override public void run(){
        if(!isOpen()){if(dialog.isShowing())dialog.dismiss();return;}
        if(pending)return;
        pending=true;
        if(!MediaProvider399.submit(()->{
            ArrayList<Downloads.Item> next=null;
            if(MediaRecovery399.allowed(d.a))try{next=MediaProvider399.snapshot(d);}catch(Exception ignored){}
            ArrayList<Downloads.Item> result=next;
            ((android.app.Activity)d.a).runOnUiThread(()->apply(result));
        })){
            pending=false;
            status.setVisibility(View.VISIBLE);status.setText("Download service busy. Retrying…");
            d.a.handler.postDelayed(this,1500);
        }
    }
    private void apply(ArrayList<Downloads.Item> next){
        pending=false;
        if(!isOpen()){if(dialog.isShowing())dialog.dismiss();return;}
        if(next==null){
            status.setVisibility(View.VISIBLE);status.setText("Download list unavailable. Retrying…");
        }else{
            int selected=list.getSelectedItemPosition();
            long selectedId=selected>=0&&selected<live.size()?live.get(selected).id:Long.MIN_VALUE;
            ArrayList<String> labels=new ArrayList<>(next.size());
            boolean sameIds=next.size()==live.size();
            for(int i=0;i<next.size();i++){
                labels.add(next.get(i).label());
                if(sameIds&&next.get(i).id!=live.get(i).id)sameIds=false;
            }
            boolean changed=!sameIds||!rows.equals(labels);
            live.clear();live.addAll(next);
            if(changed){
                rows.clear();rows.addAll(labels);adapter.notifyDataSetChanged();
                if(selectedId!=Long.MIN_VALUE)for(int i=0;i<live.size();i++)if(live.get(i).id==selectedId){list.setSelection(i);break;}
            }
            status.setText("No saved downloads. Use Download video or enter a direct file URL.");
            status.setVisibility(next.isEmpty()?View.VISIBLE:View.GONE);
        }
        d.a.handler.postDelayed(this,1500);
    }
}
