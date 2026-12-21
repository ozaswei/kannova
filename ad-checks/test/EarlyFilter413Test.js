// No public site or web connection. Uses the actual settings and request listeners.
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const root=process.argv[2]||'ad413/source/assets/kannova-extension';
const hosts=JSON.parse(fs.readFileSync(path.join(root,'network-rules.json')));
let request,receive,close;
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>receive=f}},tabs:{onRemoved:{addListener:f=>close=f},sendMessage:async()=>{}},webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
vm.runInNewContext(fs.readFileSync(path.join(root,'background.js'),'utf8'),{URL,Promise,setTimeout,clearTimeout,browser,fetch:async x=>({json:async()=>x==='network-rules.json'?hosts:JSON.parse(fs.readFileSync(path.join(root,x)))})});
const src='https://gogoanime.by/', dest='https://tq.minusesasfast.com/sample.js';
function begin(tabId=1,url=src){request({type:'main_frame',tabId,frameId:0,url})}
function call(extra={}){return request({tabId:1,frameId:0,type:'script',documentUrl:src,url:dest,...extra})}
function settings(level,tabId=1,url=src){return receive({url,config:{url,level}},{url,frameId:0,tab:{id:tabId}})}
const delay=ms=>new Promise(done=>setTimeout(done,ms));
(async()=>{
 await delay(30);
 const blocked=async(r,want)=>assert.equal(Boolean((await r).cancel),want);
 const immediate=r=>{assert.equal(r.then,undefined);assert.equal(Boolean(r.cancel),false)};
 immediate(call());begin();
 immediate(call({url:'https://static.example.org/site.js'}));
 immediate(call({type:'media'}));immediate(call({frameId:2}));
 immediate(call({url:'https://accounts.google.com/device'}));
 immediate(call({documentUrl:'https://any.example'}));immediate(call({tabId:2}));
 let pending=call();assert.equal(typeof pending.then,'function');
 await settings(1);await blocked(pending,true);await blocked(call(),true);
 await settings(0);immediate(call());begin();
 pending=call();await settings(0);await blocked(pending,false);
 begin();pending=call();begin(1,'https://next.example/');await blocked(pending,false);
 begin();pending=call();close(1);await blocked(pending,false);
 begin();pending=call({type:'sub_frame',parentFrameId:0,frameId:2});await settings(2);await blocked(pending,true);
 close(1);begin();pending=call();await settings(1,1,'https://changed.invalid/');await blocked(pending,false);
 close(1);begin();const t=Date.now();await blocked(call(),false);assert(Date.now()-t>=500);immediate(call());
 begin();let burst=Array.from({length:16},()=>call());immediate(call());await settings(1);for(const item of burst)await blocked(item,true);
 close(1);begin();pending=call();for(let x=2;x<19;x++)begin(x);await blocked(pending,false);
 close(1);begin(1,'https://accounts.google.com/');immediate(call({documentUrl:'https://accounts.google.com/'}));
 console.log('PASS early script, frame, ownership, protection, tab change, exemptions, cleanup, timeout, capacity and normal traffic cases');
})().catch(e=>{console.error(e);process.exitCode=1})
