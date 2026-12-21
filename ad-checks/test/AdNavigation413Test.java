package com.kannova.app;
public final class AdNavigation413Test {
  static int n;
  static void check(boolean ok, String note){if(!ok)throw new AssertionError(note);n++;}
  public static void main(String[] args){
    NavigationPolicy39a p=new NavigationPolicy39a();
    String page="watchseries.sc",ad="jc.oofierkouroi.qpon";
    int A=NavigationPolicy39a.ALLOW, B=NavigationPolicy39a.BLOCK_POPUP,Q=NavigationPolicy39a.ASK_POPUP;
    for(String h:new String[]{page,"www.watchseries.sc","watchseries.bar","www.miruro.cx"}){
      check(p.silentNewWindow(1,h,"unlisted.example"),"rotating destination "+h);
      check(!p.silentNewWindow(0,h,"unlisted.example"),"off "+h);
      check(!p.silentNewWindow(1,h,h),"internal "+h);
    }
    check(!p.silentNewWindow(1,"watchseries.sc.example","away.example"),"suffix lookalike");
    check(!p.silentNewWindow(2,"shop.example","billing.example"),"normal links still prompt");
    check(p.silentNewWindow(3,"news.example","other.example"),"maximum");
    check(!p.silentNewWindow(3,"news.example","www.news.example"),"maximum same site");
    check(!p.silentNewWindow(3,"","other.example"),"no top origin");
    p.quiet("www.example.org");
    check(p.silentNewWindow(1,"example.org","other.example"),"per-session");
    check(!new NavigationPolicy39a().silentNewWindow(1,"example.org","other.example"),"session boundary");
    for(boolean gesture:new boolean[]{true,false})for(boolean redirect:new boolean[]{true,false}){
      check(p.decide(3000,true,false,page,ad,false,false,gesture,redirect,false,false,true)==B,"ad same-tab");
      check(p.decide(3001,true,false,page,ad,false,false,gesture,redirect,false,false,false)==A,"off");
    }
    check(p.decide(3500,true,false,page,ad,false,true,true,false,false,false,true)==A,"typed");
    check(p.decide(3501,true,false,page,ad+".example",false,false,true,false,false,false,true)==A,"other");
    check(p.decide(3502,true,false,page,"normal.example",false,false,false,true,false,false,true)==A,"normal redirect");
    check(p.decide(3503,true,false,page,"normal.example",true,false,true,false,true,false,true)==B,"early deny");
    check(p.decide(3504,true,false,page,"normal.example",true,false,true,false,false,false,false)==Q,"native fallback");
    check(NavigationPolicy39a.protectedVerification("https://accounts.google.com/"),"login");
    check(NavigationPolicy39a.protectedVerification("https://example.org/cdn-cgi/challenge-platform/"),"challenge");
    System.out.println("PASS "+n+" targeted ad navigation checks");
  }
}
