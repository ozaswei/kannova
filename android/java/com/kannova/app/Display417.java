package com.kannova.app;

import android.app.AlertDialog;
import android.widget.TextView;

/** Remote-visible choices. Spinner popup windows are outside the activity. */
final class Display417 {
    static void selector(ControlCenter c,String title,String[] choices,int selected,MainActivity.IntAction action){
        if(choices.length==0)return;
        c.section(title);
        int[] value={Math.max(0,Math.min(selected,choices.length-1))};
        final TextView[] row=new TextView[1];
        row[0]=c.actionLabel(choices[value[0]]+"   ▾", title+", "+choices[value[0]],()->{
            AlertDialog picker=new AlertDialog.Builder(c.a).setTitle(title)
                .setSingleChoiceItems(choices,value[0],(dialog,index)->{
                    dialog.dismiss();
                    if(c.a.activeControls!=c||index<0||index>=choices.length)return;
                    value[0]=index;
                    row[0].setText(choices[index]+"   ▾");
                    row[0].setContentDescription(title+", "+choices[index]);
                    action.accept(index);
                }).setNegativeButton("Cancel",null).create();
            LegacyDialogs.show(picker);
        });
        c.addSetting(row[0],c.dp(52));
    }
    static void site(ControlCenter c){
        MainActivity a=c.a;
        String host=android.net.Uri.parse(a.current==null?"":a.current).getHost();
        if(host==null||host.isEmpty()){a.toast("Open a website first.");return;}
        String[] names=a.themeOptions(true);
        int local=a.localTheme();
        java.util.Objects.requireNonNull(names);
        String[] items=new String[names.length];
        items[0]="Use app theme";
        System.arraycopy(names,0,items,1,names.length-1);
        AlertDialog picker=new AlertDialog.Builder(a).setTitle("Theme for "+host)
            .setSingleChoiceItems(items,local+1,(dialog,index)->{
                dialog.dismiss();
                if(a.activeControls!=c||a.current==null||!host.equals(android.net.Uri.parse(a.current).getHost()))return;
                a.setLocalTheme(index-1);
                a.previewTheme();
                c.refresh();
                a.toast(host+" · "+items[index]);
            }).setNegativeButton("Cancel",null).create();
        LegacyDialogs.show(picker);
    }
}
