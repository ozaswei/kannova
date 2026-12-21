/*
 * Synthetic desktop chat layout. No network and no account required. Pass the
 * extracted bridge.js path, and optionally the original 3.8 path for comparison.
 */
const assert = require("node:assert/strict");
const fs = require("node:fs");
const {chromium} = require(process.env.PLAYWRIGHT_MODULE || "playwright");

async function test(browser, source, baseline) {
    const page = await browser.newPage({viewport:{width:1280,height:720},reducedMotion:"reduce"});
    await page.route("**/*", route => route.fulfill({status:200,contentType:"text/html",body:`<!DOCTYPE html>
        <style>html,body{margin:0;height:100%}#app-mount{width:100vw;height:100vh;display:flex}
        nav{width:360px;flex:none;overflow:auto}main{flex:1;overflow:auto}
        button{height:45px;width:100%;display:block}dialog{width:310px;height:200px;overflow:auto}</style>
        <div id="app-mount"><nav></nav><main></main><span id="clock">1</span></div>`}));
    await page.goto("https://discord.com/channels/@me");
    await page.evaluate(() => {
        for (const name of ["nav","main"]) {
            const panel = document.querySelector(name);
            for(let i=0;i<(name==="main"?1500:18);++i){
                let el=document.createElement("button");
                el.id=name+i; el.innerText="Item "+i; panel.appendChild(el);
            }
        }
        window.metrics={queries:0,reads:0};
        for(const prototype of [Document.prototype,Element.prototype]) {
            const query=prototype.querySelectorAll;
            prototype.querySelectorAll = function(sel){metrics.queries++;return query.call(this,sel)};
        }
        const getRect=Element.prototype.getBoundingClientRect;
        Element.prototype.getBoundingClientRect=function(){ metrics.reads++;return getRect.call(this) };
        window.messages=[];
        window.browser={runtime:{connectNative:()=>({
            postMessage:m=>messages.push(m),
            onMessage:{addListener:f=>window.send=f},
            onDisconnect:{addListener:f=>window.disconnect=f}
        }),sendMessage:async()=>null}};
    });
    await page.addScriptTag({content:source});
    const config = (zoom=0,tv=true,desktop=true) => page.evaluate(async data =>
        window.send({config:data,url:location.href}),{tv,desktop,zoom});
    const render = () => page.evaluate(()=>new Promise(resolve => requestAnimationFrame(()=>
        requestAnimationFrame(()=>requestAnimationFrame(resolve)))));
    const measurement = async () => {
        await render();
        return page.evaluate(() => {
            const el=document.getElementById("app-mount"), box=el.getBoundingClientRect();
            return [Number(document.documentElement.style.zoom||1),Math.round(box.width),Math.round(box.height),el.clientWidth];
        });
    };
    const check = async (width,height,scale) => {
        await page.setViewportSize({width,height});
        const m = await measurement();
        assert.deepEqual(m.slice(0,3),[scale,width,height]);
        assert(Math.abs(m[3]-width/scale) <= 1);
    };
    await config();
    const initial=await measurement();
    console.log(baseline?"3.8":"Candidate","1280 × 720, [zoom, fitted width, fitted height, layout width]",initial);
    if(!baseline) {
        await check(1280,720,.83);
        await check(960,540,.63);
        await check(1920,1080,1);
        await check(3840,2160,1);
        await check(1280,540,.73);
        await config(125); await check(960,540,1.25);
        await config(50); await check(1280,720,.50);
        await config(100); await check(1280,720,1);
        await config(0,false); await check(960,540,1);
        await config(0,true,false); await check(960,540,1);
        await config(); await check(960,540,.63);
        await page.evaluate(()=>{Object.defineProperty(document,"fullscreenElement",{configurable:true,value:document.body});document.dispatchEvent(new Event("fullscreenchange"));});
        await check(960,540,1);
        await page.evaluate(()=>{delete document.fullscreenElement;document.dispatchEvent(new Event("fullscreenchange"));});
        await check(960,540,.63);
        await page.evaluate(()=>{history.pushState({}, "", "/login");window.dispatchEvent(new Event("popstate"));});
        await check(1280,720,1);
        await page.evaluate(()=>{history.pushState({}, "", "/channels/@me");window.dispatchEvent(new Event("popstate"));});
        await config(); await check(1280,720,.83);
        console.log("PASS chat fit, viewport resize, manual 50/100/125, tablet, mobile override, fullscreen, SPA login");
    }
    const results=await page.evaluate(async()=>{
        document.getElementById("nav0").focus();
        metrics.reads=metrics.queries=0;
        for (let i=1;i<=8;i++) {
            document.getElementById("clock").textContent=String(i);
            await Promise.resolve();
            await window.send({nav:"down",url:location.href});
        }
        return {...metrics,selected:document.querySelector('button[style*="outline"]')?.id};
    });
    console.log(baseline?"3.8":"Candidate", "8 arrow taps beside 1,500 chat entries and a changing clock",results);
    assert.equal(results.selected,"nav8");
    if(!baseline) {
        assert(results.queries<=3);
        assert(results.reads<=180);
        await page.evaluate(async()=>{
            const dialog=document.createElement("dialog");
            dialog.innerHTML="<button id='accept'>Confirm</button>";document.body.appendChild(dialog);
            dialog.showModal(); document.getElementById("accept").blur();
            await window.send({nav:"down",url:location.href});
        });
        assert(await page.$eval("#accept",el=>el.style.outline!==""));
        await page.evaluate(()=>window.disconnect());
        assert(await page.evaluate(()=>["html","#app-mount","#accept"].every(sel=>!document.querySelector(sel).hasAttribute("style"))));
        console.log("PASS cached navigation, modal invalidation and original inline style restoration");
    }
    await page.close();
}

(async()=>{
    const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,headless:true,args:["--no-sandbox","--disable-dev-shm-usage","--disable-gpu"]});
    try {
        if (process.argv[3]) await test(browser,fs.readFileSync(process.argv[3],"utf8"),true);
        await test(browser,fs.readFileSync(process.argv[2],"utf8"),false);
    } finally {await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
