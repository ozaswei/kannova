/* Exact extracted 3.8 bridge code under an isolated Chromium page. No live sites. */
const assert=require('assert').strict;
const fs=require('fs');
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||'playwright');
const src=fs.readFileSync(process.argv[2],'utf8');
(async()=>{
 const b=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,headless:true,args:['--no-sandbox','--disable-dev-shm-usage','--disable-gpu']});
 try{
 const p=await b.newPage({viewport:{width:960,height:540},reducedMotion:'reduce'});
 await p.setContent(`<style>body{margin:0;display:flex;gap:20px}.list{width:300px;height:300px;overflow:auto;background:#ddd}.row{height:100px;display:block;width:100%}dialog{width:300px;height:300px;overflow:auto}#chat{display:flex;flex-direction:column-reverse}.chatrow{height:100px;flex:none}</style><div id="left" class="list"></div><div id="right" class="list"></div><div id="chat" class="list"></div><dialog id="modal"><button id="m">modal button</button><input id="field"><div style="height:1500px"></div></dialog>`);
 await p.evaluate(()=>{
 for (let i=0;i<20;i++) for(const id of ['left','right','chat']){
 const el=document.createElement(id==='chat'?'div':'button');el.className=id==='chat'?'chatrow':'row';el.textContent=id+i;el.id=id+i;document.getElementById(id).append(el)}
 window.msgs=[];
 window.browser={runtime:{connectNative:()=>({postMessage:m=>msgs.push(m),onMessage:{addListener:f=>window.recv=f},onDisconnect:{addListener:f=>window.disconnect=f}}),sendMessage:async()=>null}};
 });
 await p.addScriptTag({content:src});
 const nav=(nav,extra={},url)=>p.evaluate(async ({nav,extra,url})=>{await window.recv({nav,...extra,url:url||location.href,id:7});return window.msgs.at(-1).value},{nav,extra,url});
 const pos=id=>p.$eval('#'+id,e=>e.scrollTop);
 // First point at left list, then send a coordinate-free tap. Correct container must persist.
 assert(await nav('scroll',{x:.15,y:.3,amount:.04}));
 assert.equal(await pos('left'),12);
 assert(await nav('scroll',{amount:.04}));
 assert.equal(await pos('left'),24);assert.equal(await pos('right'),0);
 console.log('PASS repeated precise scroll 12 → 24; adjacent list unchanged');
 await nav('clear');assert(await nav('scroll',{x:.48,y:.3,amount:.07}));
 assert.equal(await pos('right'),21);assert.equal(await pos('left'),24);
 console.log('PASS targeted second list, 7% step');
 await nav('clear');assert(await nav('scroll',{x:.84,y:.3,amount:-.04}));assert.equal(await pos('chat'),-12);
 console.log('PASS reverse-order chat negative scroll');
 await p.$eval('#modal',e=>e.showModal());
 let modalBefore=await pos('modal');
 assert(await nav('scroll',{x:.15,y:.3,amount:.04})); // pointing outside modal
 assert.equal(await pos('left'),24);assert.equal(await pos('right'),21);assert((await pos('modal'))>modalBefore);
 console.log('PASS modal scroll isolation');
 await p.$eval('#field',e=>e.focus());assert(await nav('text',{text:'hello'}));assert.equal(await p.$eval('#field',e=>e.value),'hello');
 assert(!(await nav('down')));assert(await nav('blur'));
 console.log('PASS input typing and navigation guard');
 assert.equal(await nav('scroll',{amount:.04},'https://invalid.example/'),null);
 console.log('PASS mismatched URL command rejected');
 await p.$eval('#modal',e=>e.close());
 await nav('scale',{tv:true,zoom:0});assert.equal(await p.$eval('html',e=>e.style.zoom),'0.75');
 await nav('scale',{tv:true,zoom:125});assert.equal(await p.$eval('html',e=>e.style.zoom),'1.25');
 await nav('scale',{tv:false,zoom:100});assert.equal(await p.$eval('html',e=>e.style.zoom),'');
 console.log('PASS TV fit, manual zoom, and Original restoration');
 // Reproduce the Miruro failure with a panel sliding under a stationary pointer.
 await nav('clear');
 await p.evaluate(()=>{
    document.body.style.cssText="margin:0;display:block;height:3600px";
    document.body.innerHTML='<div style="height:310px"></div><div id="feed" style="height:300px;width:70%;overflow:auto"><div style="height:2000px"></div></div>';
    const hit=document.elementFromPoint.bind(document);
    window.hits=0;
    document.elementFromPoint=(...args)=>{window.hits++;return hit(...args)};
 });
 const move=(x,y,amount=.13)=>nav('scroll',{x,y,amount});
 const pageTop=()=>p.evaluate(()=>scrollY);
 assert(await move(.3,.5)); const before=await pageTop();
 assert(before>50);
 assert(await move(.304,.505)); assert((await pageTop())>before);
 assert.equal(await pos('feed'),0); assert.equal(await p.evaluate(()=>window.hits),1);
 assert(await move(.48,.5)); assert((await pos('feed'))>0);
 const inner=await pos('feed');
 assert(await nav('top',{page:true,x:.48,y:.5}));assert.equal(await pageTop(),0);
 assert.equal(await pos('feed'),inner);
 assert(await nav('bottom',{x:.3,y:.72}));assert.equal(await pos('feed'),1700);
 assert(await nav('bottom',{page:true,x:.3,y:.72}));assert.equal(await pageTop(),3060);
 console.log('PASS continuous scroll, motion drift, one initial hit test, deliberate retarget, page and pane edges');
 await nav('clear');
 await p.evaluate(()=>{scrollTo(0,0);document.getElementById('feed').scrollTop=0;});
 assert(await move(.3,.5));
 await p.waitForTimeout(525);
 assert(await move(.3,.5));
 assert((await pos('feed'))>0);
 await p.evaluate(()=>{document.getElementById('feed').remove()});
 assert(await move(.3,.5));
 console.log('PASS idle timeout and removed panel release');
 await p.setViewportSize({width:400,height:840});
 await p.evaluate(()=>{scrollTo(0,0);document.body.innerHTML='<header style="width:480px;height:50px">Navigation</header>';});
 await nav('scale',{tv:false,desktop:true,zoom:0});
 assert.equal(await p.$eval('html',e=>e.style.zoom),'0.83');
 assert(await p.$eval('header',e=>e.getBoundingClientRect().right<=400));
 await p.setViewportSize({width:840,height:400});
 await p.waitForFunction(()=>!document.documentElement.style.zoom);
 await p.setViewportSize({width:400,height:840});
 await p.waitForFunction(()=>document.documentElement.style.zoom==='0.83');
 await nav('scale',{tv:false,desktop:true,zoom:120});assert.equal(await p.$eval('html',e=>e.style.zoom),'1.2');
 await nav('scale',{tv:false,desktop:false,zoom:0});assert.equal(await p.$eval('html',e=>e.style.zoom),'');
 await p.evaluate(()=>{document.body.innerHTML='<header style="overflow:auto"><nav style="width:510px">Links</nav></header>';});
 await nav('scale',{tv:false,desktop:true,zoom:0});assert.equal(await p.$eval('html',e=>e.style.zoom),'');
 console.log('PASS portrait overflow repair, rotation, manual override, mobile and carousel exclusion');
 } finally {await b.close()}
})().catch(e=>{console.error(e);process.exit(1)});
