package com.kannova.app;
public final class NavigationPolicy39aTest {
    static int tests;
    static void expect(int actual,int expected,String name){
        if(actual!=expected)throw new AssertionError(name+": got "+actual+" expected "+expected);
        tests++;
    }
    static void check(boolean b,String name){if(!b)throw new AssertionError(name);tests++;}
    static int d(NavigationPolicy39a p,long time,boolean isNew,boolean direct,boolean gesture,
        boolean redirect,boolean known,boolean pending,boolean filtering,String src,String dst){
        return p.decide(time,true,false,src,dst,isNew,direct,gesture,redirect,known,pending,filtering);
    }
    public static void main(String[] args){
        int A=NavigationPolicy39a.ALLOW,P=NavigationPolicy39a.BLOCK_POPUP,Q=NavigationPolicy39a.ASK_POPUP,
            L=NavigationPolicy39a.BLOCK_LOOP,U=NavigationPolicy39a.BLOCK_UNSAFE;
        NavigationPolicy39a p=new NavigationPolicy39a();
        p.reset(100);
        expect(d(p,100,false,true,false,false,false,false,true,"video.example","next.example"),A,"entered URL");
        expect(d(p,110,false,false,true,false,false,false,true,"video.example","shop.example"),A,"user-click same tab");
        expect(d(p,120,true,false,true,false,true,false,true,"shop.example","ad.example"),P,"known popup with activation");
        expect(d(p,130,false,false,true,true,false,false,true,"shop.example","ad.example"),P,"redirect piggybacks popup gesture");
        expect(d(p,150,false,true,false,false,false,false,true,"shop.example","docs.example"),A,"entered URL immediately after block");
        expect(d(p,160,true,false,true,false,false,false,true,"docs.example","docs.example"),Q,"same host requested new window");
        expect(d(p,170,true,false,true,false,false,true,true,"docs.example","elsewhere.example"),P,"already awaiting user confirmation");
        expect(d(p,180,false,false,true,false,false,true,true,"docs.example","elsewhere.example"),P,"popup-following redirect held");
        expect(d(p,200,false,true,false,false,false,true,true,"docs.example","login.example"),A,"user overrides pending popup by typing new URL");
        for(int i=0;i<15;i++) expect(d(p,250+i,false,false,true,true,false,false,true,"login.example","login.example"),A,"server redirects allowed");
        expect(d(p,270,false,false,true,true,false,false,true,"login.example","login.example"),L,"redirect loop, even inherited gesture");
        p.reset(1000);
        for(int i=0;i<6;i++)expect(d(p,2000+i,false,false,false,false,false,false,true,"a.example","b.example"),A,"script chain below limit");
        expect(d(p,2007,false,false,false,false,false,false,true,"a.example","b.example"),L,"rapid cross-site script loop");
        expect(d(p,11007,false,false,false,false,false,false,true,"a.example","b.example"),A,"quiet period clears burst");
        expect(d(p,11009,true,false,false,false,false,false,true,"a.example","b.example"),P,"unrequested popup");
        expect(d(p,11010,false,false,false,true,false,false,false,"a.example","b.example"),A,"explicit site exception does not suppress ordinary redirect");
        expect(p.decide(12000,false,false,"a.example","",true,false,true,false,false,false,true),U,"unsafe schemes blocked");
        expect(p.decide(12001,false,true,"a.example","",true,false,true,false,false,false,true),P,"blank new window blocked");
        expect(p.decide(12002,false,true,"a.example","",false,true,false,false,false,false,true),A,"startup blank permitted");
        check("a.example".equals(NavigationPolicy39a.host("https://A.Example./hello?x=y")),"normalize exact host");
        check(NavigationPolicy39a.host("javascript:alert(1)").isEmpty(),"no nonweb host");
        check(NavigationPolicy39a.suffix("sub.foo.test","foo.test")&&!NavigationPolicy39a.suffix("badfoo.test","foo.test"),"domain label boundary");
        check(!NavigationPolicy39a.same("foo.example","foo.example.evil.test"),"do not guess public suffix");
        check(NavigationPolicy39a.protectedVerification("https://www.google.com/recaptcha/api2/anchor"),"Google captcha path reserved");
        check(NavigationPolicy39a.protectedVerification("https://newassets.hcaptcha.com/captcha/v1"),"hCaptcha reserved");
        check(NavigationPolicy39a.protectedVerification("https://challenges.cloudflare.com/turnstile/"),"Turnstile reserved");
        check(!NavigationPolicy39a.protectedVerification("https://google.com/sponsored"),"do not exempt unrelated Google paths");
        check(!NavigationPolicy39a.protectedVerification("https://hcaptcha.com.attacker.example/captcha"),"proper hostname boundary");
        p.reset(20000);
        expect(d(p,20001,true,false,true,false,false,false,true,"video.example","advert.example"),Q,"first unknown gesture popup");
        p.decline("video.example","advert.example",20002);
        expect(d(p,20003,true,false,true,false,false,false,true,"www.video.example","advert.example"),P,"declined popup retry blocked");
        expect(d(p,20004,true,false,true,false,false,false,true,"video.example","rotating-ad.example"),P,"rotating popup destination blocked during short cooldown");
        expect(d(p,20005,true,false,true,false,false,false,true,"video.example","video.example"),Q,"same-site new window prompt not swept into cooldown");
        expect(d(p,20006,false,true,false,false,false,false,true,"video.example","advert.example"),A,"typed address remains available");
        expect(d(p,20007,true,false,true,false,false,false,false,"video.example","advert.example"),Q,"explicit filtering exception retains popup choice");
        expect(d(p,50005,true,false,true,false,false,false,true,"video.example","advert.example"),P,"same declined host remembered after cooldown");
        expect(d(p,50006,true,false,true,false,false,false,true,"video.example","trusted.example"),Q,"different destination prompt after cooldown");
        expect(d(p,920003,true,false,true,false,false,false,true,"video.example","advert.example"),Q,"decline expires");
        check(!p.unwantedRecently("video.example",920003),"short cooldown expires");
        expect(d(p,920004,true,false,true,false,true,false,true,"video.example","known-ad.example"),P,"known ad blocked");
        check(p.unwantedRecently("video.example",920005),"known ad supplies correlated evidence");
        check(!p.unwantedRecently("other.example",920005),"no origin spillover");
        expect(d(p,920006,true,false,true,false,false,false,true,"other.example","legitimate.example"),Q,"independent origination can prompt");
        for(int i=0;i<140;i++)p.decline("source"+i+".test","ad.example",930000+i);
        expect(d(p,960150,true,false,true,false,false,false,true,"source0.test","ad.example"),Q,"bounded memory evicts oldest entry");
        expect(d(p,960151,true,false,true,false,false,false,true,"source139.test","ad.example"),P,"recent entry kept after capacity");
        System.out.println("PASS "+tests+" navigation scenarios");
    }
}
