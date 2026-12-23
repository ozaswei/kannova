// Local-only remote microphone and playback-page tests. No account, external
// hosts, real microphone, generated sound or live service required.
const assert=require("node:assert/strict"),fs=require("node:fs"),path=require("node:path");
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||"playwright");
const root=process.argv[2]||path.resolve(__dirname,"../assets");
const voice=fs.readFileSync(path.join(root,"kannova-extension/voice-source.js"),"utf8");
const theme=fs.readFileSync(path.join(root,"kannova-theme.js"),"utf8");
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,args:["--no-sandbox"]});
 try{
  const p=await browser.newPage();
  await p.route("**/*",r=>r.fulfill({status:200,contentType:"text/html",body:
   '<html><head><title>Offline test</title></head><body><button>Input</button><div id="movie_player"><video></video><span>Caption</span></div></body></html>'}));
  await p.goto("https://discord.com/channels/@me/123");
  await p.evaluate(()=>{
   const api=Object.getPrototypeOf(navigator.mediaDevices);
   window.events=[];window.hardware=[];
   api.getUserMedia=async opts=>{hardware.push(opts);return "system"};
   api.enumerateDevices=async()=>[{kind:"audioinput",deviceId:"local",label:"TV mic"}];
   window.base={url:location.href,sid:"AAAAAAAAAAAAAAAAAAAAAA"};
   window.send=(voice399,args={})=>KannovaVoiceSource399.receive({...base,voice399,...args},m=>events.push(m.voice399));
  });
  await p.addScriptTag({content:voice});
  const info=await p.evaluate(async()=>{
   const media=navigator.mediaDevices;
   const ok=send("offer",{adapter:"discord-named",label:"SM-S938W"});
   const devices=await media.enumerateDevices();
   window.phone=devices[1];
   const normal=[];
   for(const audio of [true,{deviceId:"default"},{deviceId:{exact:"local"}}])
     normal.push(await media.getUserMedia({audio}));
   return {ok,normal,devices:JSON.stringify(devices),events};
  });
  assert(info.ok);assert.deepEqual(info.normal,["system","system","system"]);assert.deepEqual(info.events,[]);
  const devices=JSON.parse(info.devices);
  assert.equal(devices.length,2);assert.equal(devices[0].label,"TV mic");assert.equal(devices[1].label,"SM-S938W (Kannova)");
  assert(!info.devices.includes("AAAAAAAAAAAAAAAAAAAAAA"));
  await p.click("button");
  const data=await p.evaluate(async()=>{
    const m=navigator.mediaDevices;
    window.stream=await m.getUserMedia({audio:{deviceId:{exact:phone.deviceId}}});
    window.cloneStream=await m.getUserMedia({audio:{deviceId:phone.deviceId}});
    const started=send("start");
    const pkt={pcm:btoa(String.fromCharCode(...new Uint8Array(1280))),seq:0};
    const frame=send("pcm",pkt),replayed=send("pcm",pkt);
    const selected=stream.getAudioTracks()[0].readyState;
    const ended=send("stop");
    return {events,started,frame,replayed,selected,ended,revoked:[stream,cloneStream].every(s=>s.getAudioTracks()[0].readyState==="ended"),
     count:(await m.enumerateDevices()).length,original:!Object.hasOwn(m,"getUserMedia")&&!Object.hasOwn(m,"enumerateDevices")};
  });
  assert.deepEqual(data,{events:["accepted"],started:true,frame:true,replayed:false,selected:"live",ended:true,revoked:true,count:1,original:true});
  console.log("PASS named phone track, default and hardware passthrough, one acceptance, silent frame, replay rejection, track and device cleanup");
  await p.goto("https://discord.com/login");
  await p.addScriptTag({content:voice});
  assert.equal(await p.evaluate(()=>KannovaVoiceSource399.receive({url:location.href,sid:"AAAAAAAAAAAAAAAAAAAAAA",adapter:"discord-named",voice399:"offer"},()=>{})),false);
  await p.goto("https://www.youtube.com/watch?v=testfixture");
  const render=theme.replace("KANNOVA_CONFIG",JSON.stringify({palette:["#132334","#334455","#ffffff","#afbaff"],dark:true}));
  await p.addScriptTag({content:render});
  const colors=await p.evaluate(async()=>{
   const player=document.querySelector("#movie_player"),caption=player.querySelector("span");
   for(let i=0;i<400;i++){caption.textContent=String(i);player.style.transform="translateX("+i+"px)";}
   await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)));
   const result=[getComputedStyle(document.body).backgroundColor,window.__kannovaTheme32.pending,
     player.querySelectorAll("[data-kannova32-palette]").length];
   window.__kannovaTheme32.stop();result.push(document.getElementById("kannova32-theme")===null);return result;
  });
  assert.deepEqual(colors,["rgb(19, 35, 52)",0,0,true]);
  console.log("PASS login exclusion and CSS-only playback page, 400 caption updates, no player recoloring, clean rollback");
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
