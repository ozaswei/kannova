// Unit fixture for the exact bounded diagnostics section of the bridge. Media
// events/timers are modeled here, not a real Gecko/Chromium playback claim.
const fs=require('fs'),vm=require('vm'),assert=require('assert').strict;
const source=fs.readFileSync(process.argv[2]||__dirname+'/../assets/kannova-extension/bridge.js','utf8');
const start=source.indexOf('    // Bounded playback diagnostics for the top document.');
const end=source.indexOf('    document.addEventListener("focusin"',start);
assert(start>=0&&end>start);
let count=0,now=0,serial=0,challengeMode=false;
const timers=new Map(), handlers=new Map(), windowHandlers=new Map(), messages=[];
const register=(m)=>(type,fn)=>{let arr=m.get(type)||[];arr.push(fn);m.set(type,arr)};
class HTMLMediaElement {constructor(){this.error=null;this.paused=false;this.ended=false;this.isConnected=true;this.readyState=0;}}
const ctx=vm.createContext({
 document:{addEventListener:register(handlers)},window:{addEventListener:register(windowHandlers)},
 location:{href:'https://fixture.invalid/test'},performance:{now:()=>now},HTMLMediaElement,
 challenge:()=>challengeMode,refused418:false,connected:true,post:d=>messages.push({...d}),
 setTimeout:(fn,delay)=>{let id=++serial;timers.set(id,{fn,at:now+delay});return id},clearTimeout:id=>timers.delete(id)
});
ctx.URL=URL;
vm.runInContext(source.slice(source.indexOf("    let scrubUntil="),source.indexOf("    let mediaFit=null;"))+source.slice(start,end),ctx);
const eq=(a,b)=>{assert.deepEqual(a,b);count++};
const fire=(type,target,isTrusted=true)=>{for(const h of handlers.get(type)||[])h({target,isTrusted})};
const advance=ms=>{now+=ms;for(const [id,{fn,at}] of timers)if(at<=now){timers.delete(id);fn();}};
const v=new HTMLMediaElement();
v.error={code:4,message:'private URL https://hidden.invalid/token'};
fire('error',v,false);eq(messages.length,0);
fire('error',{},true);eq(messages.length,0);
fire('error',v);eq(messages.at(-1),{mediaError:4,url:'https://fixture.invalid/test'});
fire('error',v);eq(messages.length,1); // duplicate suppressed
v.error={code:3};fire('error',v);eq(messages.length,1); // flood suppression
advance(1100);fire('error',v);eq(messages.at(-1).mediaError,3);
fire('playing',v);eq(messages.at(-1),{mediaStatus:'playing',url:'https://fixture.invalid/test'});
advance(1100);challengeMode=true;fire('error',v);eq(messages.length,3);challengeMode=false;
fire('waiting',v);eq(timers.size,1);advance(5000);fire('stalled',v);eq(timers.size,1);advance(6999);eq(messages.length,3);
advance(1);eq(messages.at(-1),{mediaStatus:'waiting',url:'https://fixture.invalid/test'});eq(timers.size,0);
fire('playing',v);eq(messages.at(-1).mediaStatus,'playing');
fire('waiting',v);eq(timers.size,1);v.paused=true;fire('pause',v);eq(timers.size,0);advance(12000);eq(messages.length,5);
v.paused=false;v.readyState=3;fire('waiting',v);eq(timers.size,0);
v.readyState=0;fire('waiting',v);eq(timers.size,1);for(const fn of windowHandlers.get('pagehide'))fn();eq(timers.size,0);
v.currentTime=27;
for(let i=0;i<3;i++){v.seeking=true;fire("waiting",v);advance(1300);fire("playing",v);}
eq(messages.length,5);
v.seeking=false;
for(let i=0;i<3;i++){fire("waiting",v);advance(1300);fire("playing",v);}
eq(messages.at(-1),{mediaStatus:"rebuffered",url:ctx.location.href});
fire("emptied",v);advance(6000);fire("waiting",v);advance(900);fire("playing",v);
eq(messages.length,6);eq(timers.size,0);
eq(messages.some(m=>JSON.stringify(m).includes('hidden.invalid')),false);
const watch=new URL("https://www.youtube.com/watch?v=abc123def45");
const replaced=[];watch.replace=value=>replaced.push(value);
ctx.location=watch;
Object.assign(v,{currentTime:42.7,duration:240,closest:s=>s==="#movie_player",error:{code:2}});
const bar={closest:()=>true};
fire("error",v);advance(2500);eq(replaced.length,0);
fire("pointerdown",bar);fire("seeking",v);fire("error",v);fire("playing",v);advance(2500);eq(replaced.length,0);
fire("pointerup",bar);fire("seeking",v);fire("error",v);advance(1801);
eq(replaced,["https://www.youtube.com/watch?v=abc123def45&t=42s"]);
fire("pointerdown",bar);fire("seeking",v);fire("error",v);advance(2500);eq(replaced.length,1);
advance(61000);fire("pointerdown",bar);fire("seeking",v);fire("error",v);ctx.refused418=true;advance(2500);eq(replaced.length,1);ctx.refused418=false;
advance(61000);fire("pointerdown",bar);fire("seeking",v);fire("error",v);challengeMode=true;advance(2500);eq(replaced.length,1);
console.log(`PASS ${count} bounded media diagnostic logic assertions (modeled media/events/timers)`);
