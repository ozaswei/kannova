// Drive the packaged listeners against controlled HTTP responses and visible dialogs.
const assert=require("node:assert/strict"),fs=require("fs"),vm=require("vm");
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||"playwright");
const root=process.argv[2]+"/", read=f=>fs.readFileSync(root+f,"utf8");
let response,receive,removed,before;
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>receive=f}},
    tabs:{onRemoved:{addListener:f=>removed=f},sendMessage:async()=>{}},
    webRequest:{onBeforeRequest:{addListener:f=>before=f},onHeadersReceived:{addListener:(f,match,extra)=>{
        assert.equal(String(match.types),"main_frame");assert.equal(extra,undefined);response=f;
    }}}};
vm.runInNewContext(read("background.js"),{URL,browser,fetch:async()=>({json:async()=>({})}),setTimeout,clearTimeout});
const site="https://shop.example/cars", check=(id=7,url=site)=>receive({url,config:{url,level:2}},{url,frameId:0,tab:{id}});
(async()=>{
    const headers=(statusCode,type="main_frame")=>response({tabId:7,type,url:site,statusCode});
    headers(403,"image");assert.equal(await check(),null);
    headers(429,"xmlhttprequest");assert.equal(await check(),null);
    for(const code of [403,429]){
        headers(code);
        assert.equal((await check()).accessDenied418,true);
        assert.equal(await check(8),null);
        assert.equal(await check(7,"https://other.example/cars"),null);
        headers(200);assert.equal(await check(),null);
    }
    headers(429);before({tabId:7,url:site,type:"main_frame"});assert.equal(await check(),null);
    headers(403);removed(7);assert.equal(await check(),null);
    const b=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,args:["--no-sandbox","--disable-gpu"]});
    try {
        const p=await b.newPage(),errors=[];
        p.on("pageerror",e=>errors.push(e.message));
        let visits=0;
        await p.route("**/*",async route=>{
            visits++;
            const page=new URL(route.request().url()).pathname;
            const message='<div role="dialog"><h2>You have been blocked from clutch.ca</h2></div>';
            const html=page==="/plain"?'<div style="position:fixed;inset:35% 15%"><div>You have been blocked from clutch.ca</div><div>Contact us</div></div>':
                page==="/hidden"?'<div hidden>'+message+'</div>':page==="/denied"?message:page==="/late"?
                '<script>setTimeout(()=>document.body.innerHTML='+JSON.stringify(message)+',250)</script>':
                page==="/title"?"<title>Access denied</title>":"<h1>Saved vehicles</h1>";
            await route.fulfill({contentType:"text/html",body:"<!doctype html><body>"+html});
        });
        await p.addInitScript(()=>{
            window.events=[];
            window.browser={runtime:{connectNative:()=>({postMessage:m=>events.push(m),onMessage:{addListener:f=>window.recv=f}}),
                sendMessage:async()=>location.pathname==="/rate"?{accessDenied418:true}:null}};
        });
        await p.addInitScript({content:read("bridge.js")});
        for(const [host,path,expected] of [["www.clutch.ca","denied",1],["shop.example","rate",1],
                ["other.example","denied",0],["shop.example","title",1],["clutch.ca","cars",0],["clutch.ca","hidden",0],["clutch.ca","plain",1],["clutch.ca","late",1]]){
            await p.goto("https://"+host+"/"+path);
            await p.evaluate(async()=>{
                for(let i=0;i<2;i++) await recv({config:{url:location.href,level:2},url:location.href});
            });
            if(path==="late")await p.waitForFunction(()=>events.some(e=>e.accessDenied418),null,{timeout:9000});
            const records=await p.evaluate(()=>events.filter(e=>e.accessDenied418));
            assert.equal(records.length,expected,path);
            if(expected)assert.deepEqual(records[0],{url:p.url(),accessDenied418:true});
        }
        assert.deepEqual(errors,[]);assert.equal(visits,8);
        console.log("PASS 418 refusal reporting, tab isolation, nonblocking listener, delayed dialog, no retry or external navigation");
    } finally{await b.close();}
})().catch(e=>{console.error(e);process.exitCode=1;});
