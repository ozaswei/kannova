package com.kannova.app;

public final class SiteStoragePolicy399Test {
    static int pass;
    static void check(boolean ok,String label){if(!ok)throw new AssertionError(label);pass++;System.out.println("PASS "+label);}
    static int decide(String top,String uri,String p,boolean active,boolean privateMode,int level,boolean previouslyAllowed){
        return SiteStoragePolicy399.decision(top,uri,p,active,privateMode,level,previouslyAllowed);
    }
    public static void main(String[] args){
        String top="https://play.example.invalid/watch?token=private", req="https://signin.example.net/frame?secret=private", origin="https://signin.example.net";
        check(origin.equals(SiteStoragePolicy399.requestingOrigin(req,origin)),"exact third-party callback URI and principal match; no path/query displayed");
        check(origin.equals(SiteStoragePolicy399.requestingOrigin(req,origin+"^partitionKey=(https,example.invalid)&userContextId=1")),"Gecko origin attributes excluded from display, base origin checked");
        check("https://signin.example.net".equals(SiteStoragePolicy399.origin("https://SIGNIN.example.net:443/path")),"normalized default port and hostname case");
        check("https://signin.example.net:8443".equals(SiteStoragePolicy399.origin("https://signin.example.net:8443/")),"non-default port preserved");
        check(SiteStoragePolicy399.requestingOrigin(req,"https://signin.example.net:8443")==null,"mismatched port denied");
        check(SiteStoragePolicy399.requestingOrigin(req,"https://signin.example.net.evil.invalid")==null,"suffix impersonation denied");
        check(SiteStoragePolicy399.requestingOrigin(req,"https://signin.example.net@evil.invalid")==null,"userinfo impersonation denied");
        check(SiteStoragePolicy399.requestingOrigin(req,origin+"/different")==null,"principal cannot be path");
        check(SiteStoragePolicy399.requestingOrigin(req,origin+"?x=y")==null,"principal cannot be query");
        check(SiteStoragePolicy399.requestingOrigin(req,origin+"^x=\nattack")==null,"origin attribute newline rejected");
        check(SiteStoragePolicy399.origin("http://example.invalid")==null&&SiteStoragePolicy399.origin("file:///a")==null,"insecure and non-web origins denied");
        check(SiteStoragePolicy399.origin("https://foo.invalid:65536")==null,"invalid port denied");
        check(decide(top,req,origin,true,false,1,false)==3,"Balanced formerly denied storage access; now explicit Ask only");
        check(decide(top,req,origin,true,false,0,false)==3,"Protection Off does not silently grant storage access");
        check(decide(top,req,origin,true,false,2,false)==2&&decide(top,req,origin,true,false,3,false)==2,"Strict and Maximum default denial preserved");
        check(decide(top,req,origin,true,true,1,false)==2&&decide(top,req,origin,true,true,1,true)==2,"private mode never gets new prompt or global-cookie grant");
        check(decide(top,req,origin,false,false,1,true)==2,"inactive/detached document cannot authorize request");
        check(decide(top,req,origin,true,false,1,true)==1,"previous explicit compatibility/cookie opt-in preserved for valid active regular origin");
        check(decide(top,req,"https://unrelated.invalid",true,false,1,true)==2,"even explicit compatibility cannot grant mismatched principal");
        check(decide(req,req,origin,true,false,1,false)==2,"same-origin pseudo request does not prompt");
        check(decide("about:blank",req,origin,true,false,1,true)==2,"no top-level web origin means deny");
        check(SiteStoragePolicy399.canPrompt(0,0,1,false,false),"first legitimate request can prompt");
        check(!SiteStoragePolicy399.canPrompt(1,100,200,false,false)&&SiteStoragePolicy399.canPrompt(1,100,8100,false,false),"prompt rate limit");
        check(!SiteStoragePolicy399.canPrompt(3,100,10000,false,false)&&!SiteStoragePolicy399.canPrompt(1,100,10000,true,false)&&!SiteStoragePolicy399.canPrompt(1,100,10000,false,true),"per-document quota, repeated origins, and simultaneous prompts denied");
        System.out.println("SUMMARY PASS="+pass+" FAIL=0");
    }
}
