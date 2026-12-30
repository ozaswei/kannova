// Exact bridge, real Chromium DOM and local generated media; no public sites.
const assert=require('node:assert/strict'),fs=require('node:fs');
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||'playwright');
const src=fs.readFileSync(process.argv[2]||__dirname+'/../assets/kannova-extension/bridge.js','utf8');
// Old checkouts kept a local QA clip. Generate a short silent clip on clean builds.
const fixture=__dirname+'/runtime-392/qa-source/qa-media.mp4';
const media=fs.existsSync(fixture)?fs.readFileSync(fixture):require('node:child_process').execFileSync(
  'ffmpeg',['-v','error','-f','lavfi','-i','testsrc2=size=320x180:rate=12','-t','24','-an',
   '-c:v','libx264','-threads','2','-g','12','-pix_fmt','yuv420p','-movflags','frag_keyframe+empty_moov',
   '-f','mp4','pipe:1'],{maxBuffer:8*1024*1024});
let checks=0;
function check(v,m){assert(v,m);checks++;}
const origin='https://fixture.test';
(async()=>{
 const b=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,headless:true,args:['--autoplay-policy=no-user-gesture-required']});
 const p=await b.newPage({viewport:{width:960,height:540}});
 try{
   await p.route('https://fixture.test/**',r=>{
     if(new URL(r.request().url()).pathname==='/clip.mp4'){
       const range=r.request().headers().range,match=/^bytes=(\d+)-(\d*)$/.exec(range||'');
       if(match){const start=Number(match[1]),end=match[2]?Math.min(Number(match[2]),media.length-1):media.length-1;return r.fulfill({status:206,contentType:'video/mp4',headers:{'accept-ranges':'bytes','content-range':`bytes ${start}-${end}/${media.length}`,'content-length':String(end-start+1)},body:media.subarray(start,end+1)});}
       return r.fulfill({contentType:'video/mp4',headers:{'accept-ranges':'bytes'},body:media});
     }
     return r.fulfill({contentType:'text/html',body:'<!doctype html><title>Fixture</title><style>body{margin:0}video,iframe{width:480px;height:270px}</style><video id="clip" muted preload="auto" src="/clip.mp4" style="object-fit:cover"></video>'});
   });
   await p.route('https://opaque.test/**',r=>r.fulfill({contentType:'text/html',body:'<!doctype html><title>Opaque frame</title><p>Opaque</p>'}));
   async function setup(){
     await p.goto(origin+'/');
     await p.evaluate(()=>{
       window.records=[];window.browser={runtime:{connectNative:()=>({postMessage:m=>records.push(m),onMessage:{addListener:f=>window.recv=f},onDisconnect:{addListener(){}}}),sendMessage:async()=>null}};
     });
     await p.addScriptTag({content:src});
   }
   const op=async action=>p.evaluate(async action=>{await recv({url:location.href,nav:'media',id:17,action});return records.at(-1)?.value;},action);
   await setup();
   await p.waitForFunction(()=>document.querySelector('video').readyState>=2);
   check(await op('play')==='ok','play local MP4');
   await p.waitForFunction(()=>document.querySelector('video').currentTime>.25);
   check(await op('pause')==='ok','pause local MP4');
   check(await p.$eval('video',v=>v.paused),'actually paused');
   check(await op('forward')==='ok','seek forward bounded');
   await p.waitForFunction(()=>!document.querySelector("video").seeking); check(await p.$eval("video",v=>v.currentTime>0&&v.currentTime<=v.duration+.01),"forward within duration");
   const forwardPosition=await p.$eval('video',v=>v.currentTime);check(await op('rewind')==='ok','seek backward');
   await p.waitForFunction(()=>!document.querySelector('video').seeking);check(await p.$eval('video',(v,expected)=>Math.abs(v.currentTime-expected)<.15,Math.max(0,forwardPosition-10)),'rewind clamped/ten seconds');
   check(/^Resolution:/.test(await op('diagnostic')),'bounded diagnostics');
   // Force fullscreen API failure (as with native event's lack of user activation),
   // then observe parent-owned geometry and exact style restoration.
   await p.$eval('video',v=>{v.requestFullscreen=()=>Promise.reject(new Error('activation')); window.original=v.style.cssText;});
   check(/fitted/.test(await op('fullscreen')),'parent-owned viewport fit');
   check(await p.$eval('video',v=>v.getBoundingClientRect().width===innerWidth&&v.getBoundingClientRect().height===innerHeight),'fit geometry');
   check(await op('fullscreen')==='ok','toggle restore');
   check(await p.$eval('video',v=>v.style.cssText===original),'style restored');
   check(/fitted/.test(await op('fullscreen')),'fit again');
   await p.evaluate(()=>history.pushState({},'','/other'));
   await op('diagnostic');
   check(await p.$eval('video',v=>v.style.cssText===original),'SPA URL message restores fit even if signal unavailable');
   async function frame(allow,legacy=false,sandbox=false,title='Video player',path='/embed/player'){
     await p.evaluate(({allow,legacy,sandbox,title,path})=>{
       document.body.replaceChildren();const f=document.createElement('iframe');
       f.src='https://opaque.test'+path;f.title=title;
       if(allow!==null)f.setAttribute('allow',allow);if(legacy)f.setAttribute('allowfullscreen','');if(sandbox)f.setAttribute('sandbox','allow-scripts');
       document.body.append(f);
     },{allow,legacy,sandbox,title,path});
     await p.waitForTimeout(100);return op('fullscreen');
   }
   const fitted=async action=>{check(/fitted/.test(action),'frame fits');check(await p.$eval('iframe',f=>f.getBoundingClientRect().width===innerWidth),'frame actual geometry');check(await op('fullscreen')==='ok','frame restores');};
   await fitted(await frame('fullscreen *'));
   await fitted(await frame('fullscreen https://opaque.test'));
   await fitted(await frame(null,true));
   for(const [allow,legacy,sandbox,title,path] of [
     ["fullscreen 'none'",true],["fullscreen https://elsewhere.test",true],[null,false],[null,true,true],
     [null,true,false,'Captcha','/captcha/verify'],[null,true,false,'Ordinary frame','/ordinary']
   ]){
     const result=await frame(allow,legacy,sandbox,title,path);
     check(!/fitted/.test(result),'denied/non-media frame not fitted: '+JSON.stringify([allow,sandbox,title,path]));
     check(await p.$eval('iframe',f=>f.style.position!=='fixed'&&f.clientWidth===480),'unmodified denied frame');
   }
   check(await op('play')==='No accessible HTML5 video','opaque foreign frame cannot be controlled');
   console.log('PASS '+checks+' real Chromium media controls, fit lifecycle and frame policy assertions');
 }finally{await b.close();}
})().catch(e=>{console.error(e);process.exitCode=1;});
