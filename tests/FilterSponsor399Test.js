// Real candidate background with controlled WebExtension callbacks only.
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const base=process.argv[2]||path.resolve(__dirname,'../assets/kannova-extension');
let message,request,removed,out=[];
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>message=f}},
 tabs:{onRemoved:{addListener:f=>removed=f},sendMessage:(tab,msg,frame)=>{out.push({tab,msg,frame});return Promise.resolve();}},
 webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
vm.runInNewContext(fs.readFileSync(path.join(base,'background.js'),'utf8'),{browser,URL,fetch:async x=>({json:async()=>x==='network-rules.json'?{'ads.example':[['',0,0,0,0,0]]}:{schema:1,domains:{},generic:[]}})});
let n=0;
const eq=(a,b,s)=>{assert.equal(a,b,s);n++};
const url='https://www.youtube.com/watch?v=ABCDEFGHIJK',other='https://www.youtube.com/watch?v=ZZZZZZZZZZZ';
const send=(data,u=url,frameId=0,tab=1)=>message({url:u,...data},{url:u,frameId,tab:{id:tab}});
const config=(u=url,extra={},tab=1)=>send({config:{url:u,level:3,sponsorEnabled:true,...extra}},u,0,tab);
const deliver=(extra={},uri=url,frameId=0,tab=1)=>send({videoId:'ABCDEFGHIJK',sponsorSegments:[[1,3]],...extra},uri,frameId,tab);
const count=()=>out.filter(r=>r.msg.kannovaSponsor&&Array.isArray(r.msg.segments)).length;
const clearCount=()=>out.filter(r=>r.msg.kannovaSponsor&&r.msg.clear).length;
(async()=>{
 await new Promise(r=>setImmediate(r));
 await deliver();eq(count(),0,'no prior policy');
 await config(url,{sponsorEnabled:false});await deliver();eq(count(),0,'explicit opt-out');
 await config();await deliver();eq(count(),1,'valid bounded policy');
 eq(out.at(-1).frame.frameId,0,'only top frame');
 await deliver({},url,1);eq(count(),1,'foreign frame rejected');
 await deliver({videoId:'ZZZZZZZZZZZ'});eq(count(),1,'wrong video ID rejected');
 await deliver({},other);eq(count(),1,'stale policy rejected');
 await deliver({url:other});eq(count(),1,'mismatched native URL rejected');
 await deliver({sponsorSegments:[[0,2],[-1,2],[3,2],[1,Infinity],[1,90000],[0,1,2],['0',2]]});
 eq(count(),2,'valid payload with invalid segments pruned');eq(JSON.stringify(out.at(-1).msg.segments),'[[0,2]]','finite bounded ranges');
 await deliver({sponsorSegments:Array.from({length:501},()=>[0,1])});eq(count(),2,'excessive segments rejected');
 await config(other);eq(clearCount(),1,'video change clears old state');
 await deliver();eq(count(),2,'old video cannot reactivate');
 await config();await deliver();eq(count(),3,'reconfigured video');
 await send({sponsorClear:true});eq(clearCount(),3,'explicit clear');
 await deliver();eq(count(),3,'clear revokes policy');
 await config();request({tabId:1,type:'main_frame',url:other});eq(clearCount(),4,'navigation revokes sponsor');
 await deliver();eq(count(),3,'no stale delivery after navigation');
 await config();await deliver();eq(count(),4,'valid after navigation');
 removed(1);await deliver();eq(count(),4,'tab close revokes');
 await config('https://example.test/',{cosmeticLevel:0,sponsorEnabled:false},2);
 eq(out.at(-1).msg.kannovaCosmetic,true,'separate cosmetic config');eq(out.at(-1).msg.enabled,false,'cosmetic suppressed independently');
 eq(request({tabId:2,type:'script',url:'https://ads.example/path',documentUrl:'https://example.test/'}).cancel,true,'independent network stays enabled');
 await config('https://accounts.google.com/',{cosmeticLevel:3},2);
 eq(request({tabId:2,type:'script',url:'https://ads.example/path',documentUrl:'https://accounts.google.com/'}).cancel,undefined,'authentication remains excluded');
 console.log('PASS '+n+' sponsor routing and independent network/cosmetic separation assertions');
})().catch(e=>{console.error(e);process.exitCode=1;});
