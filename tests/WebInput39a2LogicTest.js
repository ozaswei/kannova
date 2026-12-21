// Exact complete bridge under a controlled DOM model, not a Gecko or real DOM claim.
const fs=require("fs"), vm=require("vm"), assert=require("assert").strict, crypto=require("crypto").webcrypto;
const src=fs.readFileSync(process.argv[2]||__dirname+"/../assets/kannova-extension/bridge.js","utf8");
let now=0,uid=0,raf=new Map(),timers=new Map(),reduced=true;
const events=new Map(), messages=[];
let callback,focusScope,hit;
class Element {
 constructor(doc,tag,attrs={},parent=null) {
  this.ownerDocument=doc;this.tagName=tag.toUpperCase();this.nodeType=1;this.parentElement=parent;
  this.isConnected=true;this.attrs=attrs;this.childElementCount=0;
  this.scrollTop=0;this.scrollLeft=0;this.clientWidth=200;this.clientHeight=200;this.scrollHeight=200;this.scrollWidth=200;
  this.css={display:"block",flexDirection:"row",direction:"ltr",overflowX:"visible",overflowY:"visible",
   overscrollBehaviorX:"auto",overscrollBehaviorY:"auto",webkitTextSecurity:"none"};
  this.rect={left:0,right:200,top:0,bottom:200,width:200,height:200};
  this.type=attrs.type||"text";this.value=attrs.value||"";this.selectionStart=0;this.selectionEnd=0;
  this.selectionDirection="forward";this.maxLength=-1;
  this.inputMode=attrs.inputmode||"";this.isContentEditable=!!attrs.contenteditable;
 }
 matches(q) {
  if(q==="input"||q==="textarea")return q.toUpperCase()===this.tagName;
  if(q==="select,:disabled,[readonly]")return this.tagName==="SELECT"||!!this.attrs.disabled||!!this.attrs.readonly;
  if(q.startsWith("textarea,select,input"))return ["TEXTAREA","SELECT"].includes(this.tagName)||
   this.tagName==="INPUT"&&!["button","submit","reset","checkbox","radio","file","image"].includes(this.type);
  return false;
 }
 getAttribute(k){return this.attrs[k]??null}
 hasAttribute(k){return this.getAttribute(k)!==null}
 contains(el){for(let n=el;n;n=n.parentElement)if(n===this)return true;return false}
 closest(q) {
  if(q.startsWith("[inert]")){
   for(let n=this;n;n=n.parentElement)if(n.attrs.inert||n.attrs["aria-hidden"]==="true"||n.attrs["aria-disabled"]==="true"||n.attrs.disabled)return n;
   return null;
  }
  if(q.startsWith("form,"))return this.form||null;
  return null;
 }
 querySelector(){return null}
 querySelectorAll(){return []}
 getBoundingClientRect(){return this.rect}
 checkVisibility(){return true}
 scrollTo(args){if("left" in args)this.scrollLeft=Math.round(args.left*100)/100;if("top" in args)this.scrollTop=Math.round(args.top*100)/100;}
 setSelectionRange(a,b,d){this.selectionStart=a;this.selectionEnd=b;this.selectionDirection=d}
}
class Doc {
 constructor(parentFrame=null) {
  this.nodeType=9;this.hidden=false;this.title="Fixture";this.handlers=new Map();this.fullscreenElement=null;
  this.defaultView={innerWidth:960,innerHeight:540,origin:"https://fixture.invalid",frameElement:parentFrame,
    location:{href:"https://fixture.invalid/frame"},getComputedStyle:el=>el.css};
  this.documentElement=new Element(this,"html");
  this.body=new Element(this,"body",{},this.documentElement);
  this.scrollingElement=this.documentElement;this.activeElement=this.body;
  this.scrollingElement.clientWidth=960;this.scrollingElement.scrollWidth=960;
  this.scrollingElement.clientHeight=540;this.scrollingElement.scrollHeight=1440;
 }
 contains(el){return !!el&&el.ownerDocument===this}
 addEventListener(k,f){let a=this.handlers.get(k)||[];a.push(f);this.handlers.set(k,a)}
 elementFromPoint(x,y){return this===d?hit:childHit}
 querySelectorAll(q){if(q.startsWith("dialog"))return this===d&&focusScope?[focusScope]:[];return []}
 querySelector(){return null}
 getElementById(){return null}
 execCommand(cmd,_b,text){const el=this.activeElement;if(!["insertText","delete"].includes(cmd))return false;
  const a=el.selectionStart,b=el.selectionEnd;el.value=el.value.slice(0,a)+(cmd==="delete"?"":text)+el.value.slice(b);
  el.setSelectionRange(a+(cmd==="delete"?0:text.length),a+(cmd==="delete"?0:text.length),"forward");return true;}
 fire(type){for(const f of this.handlers.get(type)||[])f({type})}
}
const d=new Doc(), location={href:"https://fixture.invalid/",pathname:"/",hostname:"fixture.invalid"},win={origin:"https://fixture.invalid",addEventListener:(k,f)=>events.set(k,f)};
d.defaultView.location=location;hit=d.body;
let childHit=null;
const ctx=vm.createContext({
 document:d,location,window:win,innerWidth:960,innerHeight:540,
 browser:{runtime:{connectNative:()=>({postMessage:m=>messages.push(m),onMessage:{addListener:f=>callback=f},onDisconnect:{addListener(){}}}),sendMessage:async()=>null}},
 getComputedStyle:e=>e.css,matchMedia:()=>({matches:reduced}),MutationObserver:class{observe(){}disconnect(){}},
 performance:{now:()=>now},crypto,
 setTimeout:(f,ms)=>{let id=++uid;timers.set(id,{f,at:now+ms});return id},clearTimeout:id=>timers.delete(id),
 requestAnimationFrame:f=>{let id=++uid;raf.set(id,f);return id},cancelAnimationFrame:id=>raf.delete(id),
 queueMicrotask:f=>f()
});
vm.runInContext(src,ctx);
let count=0;
const eq=(a,b)=>{assert.deepEqual(a,b);count++};
const nav=async(nav,data={})=>{await callback({nav,id:77,url:location.href,...data});return messages.at(-1).value;};
const clock=ms=>{now+=ms;for(const [id,t] of timers)if(t.at<=now){timers.delete(id);t.f()}
 const f=[...raf.values()];raf.clear();for(const fn of f)fn(now)};
const el=(tag,attrs,parent=d.body,doc=d)=>new Element(doc,tag,attrs,parent);
const panel=(parent,axes="y")=>{const p=el("div",{},parent,parent.ownerDocument);
 for(const axis of axes){p.css[axis==="x"?"overflowX":"overflowY"]="auto";p[axis==="x"?"scrollWidth":"scrollHeight"]=600;}return p;};
(async()=>{
 const left=panel(d.body),right=panel(d.body),inner=panel(left,"xy"),item=el("div",{},inner);
 hit=item;eq(await nav("scroll",{x:.2,y:.3,amount:.04}),true);eq(inner.scrollTop,8);eq(left.scrollTop,0);eq(right.scrollTop,0);
 eq(await nav("scroll",{amount:.04}),true);eq(inner.scrollTop,16);
 eq(await nav("scroll",{x:.2,y:.3,horizontal:.05}),true);eq(inner.scrollLeft,10);
 eq(await nav("scroll",{x:.2,y:.3,dx:.03,dy:.02}),true);eq(inner.scrollLeft,16);eq(inner.scrollTop,20);
 inner.scrollTop=400;
 eq(await nav("scroll",{x:.2,y:.3,amount:.05}),true);eq(left.scrollTop,10);eq(inner.scrollTop,400);
 inner.css.overscrollBehaviorY="contain";
 eq(await nav("scroll",{x:.2,y:.3,amount:.05}),false);eq(left.scrollTop,10);
 hit=right;eq(await nav("scroll",{x:.8,y:.3,amount:.05}),true);eq(right.scrollTop,10);
 right.css.display="flex";right.css.flexDirection="column-reverse";right.scrollTop=0;
 eq(await nav("scroll",{x:.8,y:.3,amount:-.05}),true);eq(right.scrollTop,-10);
 inner.css.direction="rtl";inner.scrollLeft=0;hit=item;
 eq(await nav("scroll",{x:.2,y:.3,dx:-.05}),true);eq(inner.scrollLeft,-10);
 // Explicit pointer in whitespace must not select another sidebar opportunistically.
 hit=d.body;eq(await nav("scroll",{x:.5,y:.1,amount:.02}),true);eq(d.scrollingElement.scrollTop,10.8);eq(left.scrollTop,10);
 const modal=panel(d.body);modal.attrs["aria-modal"]="true";modal.rect={left:300,right:500,top:100,bottom:300,width:200,height:200};
 // activeScope checks modal center exposure first; actual pointer outside second.
 focusScope=modal;d.elementFromPoint=(x,y)=>x>=300&&x<=500&&y>=100&&y<=300?modal:left;
 eq(await nav("clear"),true);eq(await nav("scroll",{x:.1,y:.1,amount:.05}),true);eq(modal.scrollTop,10);eq(left.scrollTop,10);
 focusScope=null;await nav("clear");d.elementFromPoint=()=>hit;
 // Same-origin iframe scroll (not content read), and inaccessible opaque child.
 const fr=el("iframe",{});fr.offsetWidth=200;fr.offsetHeight=200;fr.clientLeft=0;fr.clientTop=0;
 const same=fr.contentDocument=new Doc(fr);childHit=panel(same.body);hit=fr;
 eq(await nav("scroll",{x:.1,y:.1,amount:.05}),true);eq(childHit.scrollTop,10);
 fr.contentDocument=null;eq(await nav("scroll",{x:.1,y:.1,amount:.05}),false);eq(d.scrollingElement.scrollTop,10.8);
 // One coalesced animation frame for both axes; bounded, no idle frame loops.
 reduced=false;inner.css.direction="ltr";inner.scrollLeft=0;inner.scrollTop=0;hit=item;
 eq(await nav("scroll",{x:.2,y:.3,dx:.1,dy:.1}),true);eq(raf.size,1);
 clock(32);eq(raf.size,1);assert(inner.scrollTop>0&&inner.scrollTop<20);count++;
 eq(await nav("scroll",{x:.2,y:.3,dx:.1,dy:.1}),true);eq(raf.size,1);
 clock(200);eq(inner.scrollLeft,40);eq(inner.scrollTop,40);eq(raf.size,0);reduced=true;
 // Focus notices never expose the underlying text contents.
 const field=el("input",{value:"hello world"});field.setSelectionRange(0,5,"forward");
 d.activeElement=field;d.fire("focusin");eq(messages.some(m=>JSON.stringify(m).includes("hello world")),false);
 let snap=await nav("readEditor");eq(snap.value,"hello world");eq(snap.start,0);eq(snap.end,5);eq(snap.token.length,32);
 eq(await nav("applyEditor",{token:snap.token,value:"hello TV",start:6,end:8}),true);eq(field.value,"hello TV");eq(field.selectionStart,6);eq(field.selectionEnd,8);
 eq(await nav("applyEditor",{token:snap.token,value:"another",start:0,end:0}),false);eq(field.value,"hello TV");
 snap=await nav("readEditor");field.value="changed";eq(await nav("applyEditor",{token:snap.token,value:"stale",start:0,end:0}),false);
 snap=await nav("readEditor");d.activeElement=el("input",{value:"other"});d.fire("focusin");eq(await nav("applyEditor",{token:snap.token,value:"wrong",start:0,end:0}),false);
 for(const attrs of [{type:"password"},{autocomplete:"one-time-code"},{autocomplete:"cc-number"},{name:"security_code"},{inputmode:"numeric"},{readonly:true},{id:"login-password"}]){
  d.activeElement=el("input",{...attrs,value:"NEVER_LEAK"});d.fire("focusin");eq(await nav("readEditor"),null);
 }
 eq(messages.some(m=>JSON.stringify(m).includes("NEVER_LEAK")),false);
 for(const value of ["https://fixture.invalid/?access_token=NEVER_LEAK","https://user:NEVER_LEAK@fixture.invalid/","https://fixture.invalid/?token_name=NEVER_LEAK","https://fixture.invalid/?%74%6Fken=NEVER_LEAK","123456","4111 2222 3333 4444"]){
  d.activeElement=el("input",{value});d.fire("focusin");eq(await nav("readEditor"),null);
 }
 eq(messages.some(m=>JSON.stringify(m).includes("NEVER_LEAK")),false);
 d.activeElement=el("input",{value:"https://fixture.invalid/?keyword=test"});eq((await nav("readEditor")).value,"https://fixture.invalid/?keyword=test");
 d.activeElement=el("input",{value:"x"});d.activeElement.form={querySelector:()=>({})};eq(await nav("readEditor"),null);
 d.activeElement=field;field.value="hello";field.setSelectionRange(1,2,"forward");snap=await nav("readEditor");
 eq(await nav("applyEditor",{token:snap.token,value:"too long",start:-1,end:3}),false);eq(field.value,"hello");
 snap=await nav("readEditor");clock(90001);eq(await nav("applyEditor",{token:snap.token,value:"expired",start:0,end:0}),false);
 snap=await nav("readEditor");eq(await nav("applyEditor",{token:snap.token,value:"",start:0,end:0}),true);eq(field.value,"");
 eq(await nav("readEditor",{url:"https://other.invalid/"}),null);
 d.title="Just a moment";eq(await nav("readEditor"),null);
 d.title="Fixture";field.value="end";field.setSelectionRange(3,3,"forward");eq(await nav("text",{text:"!"}),true);eq(field.value,"end!");
 console.log(`PASS ${count} exact-bridge modeled DOM assertions; no real browser/native claim`);
})().catch(e=>{console.error(e);process.exit(1)});
