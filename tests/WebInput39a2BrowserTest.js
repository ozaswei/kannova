/* Real DOM integration test for exact 3.9a2 bridge. Requires Playwright + installed browser.
   No live sites or credentials; use locally controlled fixture only.
   Example: CHROMIUM_PATH=/path/chromium node tests/WebInput39a2BrowserTest.js
   or BROWSER=firefox node ... with matching Playwright browser installed. */
const assert=require('assert').strict;
const fs=require('fs');
const engine=require(process.env.PLAYWRIGHT_MODULE||'playwright')[process.env.BROWSER||'chromium'];
const src=fs.readFileSync(process.argv[2]||__dirname+'/../assets/kannova-extension/bridge.js','utf8');
(async()=>{
 const b=await engine.launch({executablePath:process.env.BROWSER_PATH||process.env.CHROMIUM_PATH,headless:true});
 try {
  const p=await b.newPage({viewport:{width:960,height:540},reducedMotion:'reduce'});
  await p.route('https://fixture.invalid/',r=>r.fulfill({contentType:'text/html',body:`<!DOCTYPE html>
   <style>body{margin:0}.pane{position:absolute;top:0;width:260px;height:250px;overflow:auto;background:#eee}
   #left{left:0}#right{left:280px}#chat{left:560px;display:flex;flex-direction:column-reverse}
   #inner{width:180px;height:120px;overflow:auto;position:relative;margin:15px}.tall{height:1000px}.chatrow{height:900px;flex:none}
   #content{width:800px;height:800px}.editors{position:absolute;top:280px;left:0}dialog{height:180px;width:320px;overflow:auto}
   #plain{white-space:pre-wrap;min-height:30px}#rich{height:30px}</style>
   <div id="left" class="pane"><div id="inner"><div id="content">Nested pane</div></div><div class="tall"></div></div>
   <div id="right" class="pane"><div class="tall">Right pane</div></div>
   <div id="chat" class="pane"><div class="chatrow">Reverse chat</div></div>
   <div class="editors"><input id="normal" type="text" value="hello world"><textarea id="area">two lines
 here</textarea><input id="pwd" type="password" value="private-marker"><input id="otp" name="security-code" value="private-otp-marker"><input id="card" autocomplete="cc-number" value="private-card-marker"><input id="masked" value="private-mask-marker" style="-webkit-text-security:disc"><input id="session" type="url" value="https://fixture.invalid/?token_name=private-session-marker"><div id="plain" contenteditable="true">plain editor</div><div id="rich" contenteditable="true"><b>rich editor</b></div></div>
   <dialog id="modal"><div class="tall">Modal pane</div></dialog>`}));
  await p.goto('https://fixture.invalid/');
  await p.evaluate(()=>{window.msgs=[];window.browser={runtime:{connectNative:()=>({postMessage:m=>msgs.push(m),onMessage:{addListener:f=>window.recv=f},onDisconnect:{addListener(){}}}),sendMessage:async()=>null}}});
  await p.addScriptTag({content:src});
  const nav=(nav,data={})=>p.evaluate(async ({nav,data})=>{await window.recv({url:location.href,nav,id:1,...data});return msgs.at(-1).value},{nav,data});
  const pos=(id,axis='y')=>p.$eval('#'+id,(e,a)=>a==='y'?e.scrollTop:e.scrollLeft,axis);
  const step=(id,axis='y')=>p.$eval('#'+id,(e,a)=>Math.round((a==='y'?e.clientHeight:e.clientWidth)*.1),axis);
  const coord=async id=>{const r=await p.locator('#'+id).boundingBox();return {x:(r.x+30)/960,y:(r.y+30)/540}};
  let c=await coord('inner');assert.equal(await nav('scroll',{...c,dy:.1,dx:.1}),true);assert.equal(await pos('inner'),await step('inner'));assert.equal(await pos('inner','x'),await step('inner','x'));assert.equal(await pos('left'),0);assert.equal(await pos('right'),0);
  assert.equal(await nav('scroll',{amount:.1}),true);assert(Math.abs(await pos('inner')-2*await step('inner'))<=1);
  await p.$eval('#inner',e=>e.scrollTop=e.scrollHeight);assert.equal(await nav('scroll',{...c,amount:.1}),true);assert.equal(await pos('left'),await step('left'));
  await p.$eval('#left',e=>e.scrollTop=0);await p.$eval('#inner',e=>e.style.overscrollBehaviorY='contain');assert.equal(await nav('scroll',{...c,amount:.1}),false);assert.equal(await pos('left'),0);
  c=await coord('right');assert.equal(await nav('scroll',{...c,amount:.1}),true);assert.equal(await pos('right'),await step('right'));assert.equal(await pos('left'),0);
  c=await coord('chat');assert.equal(await nav('scroll',{...c,amount:-.1}),true);assert.equal(await pos('chat'),-await step('chat'));
  await p.$eval('#modal',e=>e.showModal());assert.equal(await nav('scroll',{x:.01,y:.01,amount:.1}),true);assert.equal(await pos('modal'),await step('modal'));assert.equal(await pos('right'),await step('right'));await p.$eval('#modal',e=>e.close());
  console.log('PASS nested target, x/y movement, repeat, chain, contain, reversed chat, modal');
  await p.$eval('#normal',e=>{e.focus();e.setSelectionRange(0,5,'backward')});
  const snap=await nav('readEditor');assert.equal(snap.value,'hello world');assert.equal(snap.start,0);assert.equal(snap.end,5);assert.equal(snap.direction,'backward');
  assert.equal(await nav('applyEditor',{token:snap.token,value:'hello TV',start:6,end:8}),true);assert.equal(await p.$eval('#normal',e=>e.value),'hello TV');assert.equal(await nav('applyEditor',{token:snap.token,value:'replay',start:0,end:0}),false);
  const stale=await nav('readEditor');await p.$eval('#normal',e=>e.setSelectionRange(0,0));assert.equal(await nav('applyEditor',{token:stale.token,value:'stale',start:0,end:0}),false);
  for(const id of ['pwd','otp','card','masked','session','rich']){await p.$eval('#'+id,e=>e.focus());assert.equal(await nav('readEditor'),null,id)}
  assert.equal(await p.evaluate(()=>JSON.stringify(msgs).includes('private-')),false);
  await p.$eval('#area',e=>{e.focus();e.setSelectionRange(0,0)});const area=await nav('readEditor');assert.equal(area.kind,'textarea');assert.equal(await nav('applyEditor',{token:area.token,value:'first\nsecond',start:12,end:12}),true);assert.equal(await p.$eval('#area',e=>e.value),'first\nsecond');
  await p.$eval('#plain',e=>{e.focus();document.getSelection().setBaseAndExtent(e.firstChild,0,e.firstChild,5)});const plain=await nav('readEditor');assert.equal(plain.kind,'contenteditable');assert.equal(plain.value,'plain editor');assert.equal(await nav('applyEditor',{token:plain.token,value:'simple editor',start:0,end:6}),true);assert.equal(await p.$eval('#plain',e=>e.textContent),'simple editor');
  console.log('PASS safe prefill/apply, selection, one-use/stale rejection, protected inputs and contenteditable');
 } finally {await b.close()}
})().catch(e=>{console.error(e);process.exit(1)});
