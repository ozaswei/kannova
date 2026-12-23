/* Kannova adaptive theme: removable stylesheet, no changes to site inline CSS or layout. */
(function(cfg){
"use strict";
const key="__kannovaTheme32", attr="data-kannova32-palette", id="kannova32-theme";
if(window[key])window[key].stop();
if(!cfg||cfg.original||/just a moment|checking your browser/i.test(document.title))return "native";
const colors=cfg.palette, dark=cfg.dark, simple=!!cfg.simple;
const media=/^(IMG|PICTURE|VIDEO|AUDIO|CANVAS|SVG|IFRAME|OBJECT|EMBED|SCRIPT|STYLE|LINK|META|NOSCRIPT|SOURCE|TRACK)$/;
const marked=new Map(), queued=new Set();
let queue=[],index=0,frame=0,observer,stopped=false;
const root=document.documentElement;
if(!root)return "no document";
const st=document.createElement("style");st.id=id;
// Compete with site-specific !important rules without replacing inline styles.
const scope=':is(#kannova32-theme,['+attr+']):is(#kannova32-theme,['+attr+'])';
const rule=(token,decl)=>scope+'['+attr+'~="'+token+'"]{'+decl+'}';
st.textContent=[
 rule("root","background-color:"+colors[0]+"!important;color-scheme:"+(dark?"dark":"light")+"!important"),
 rule("staging","transition-property:none!important"),
 rule("panel","background-color:"+colors[1]+"!important"),
 rule("gradient","background-image:none!important;background-color:"+colors[1]+"!important"),
 rule("text","color:"+colors[2]+"!important"),
 rule("link","color:"+colors[3]+"!important"),
 rule("light","color:#fff!important"),
 rule("dark","color:#000!important"),
 rule("border","border-color:"+(dark?"#77717c":"#8e8580")+"!important"),
 rule("paper","background-color:#fff!important"),
 rule("night","background-color:#000!important"),
 rule("blend","mix-blend-mode:normal!important"),
 scope+'['+attr+'~="placeholder"]::placeholder{color:currentColor!important;opacity:1!important}',
 rule("ink","-webkit-text-fill-color:currentColor!important"),
 rule("caret","caret-color:currentColor!important"),
 rule("underline","text-decoration-line:underline!important")
].join("\n");
(document.head||root).appendChild(st);
let sheet=null;
if(!st.sheet){
 st.remove();
 try{
  sheet=new CSSStyleSheet();sheet.replaceSync(st.textContent);
  document.adoptedStyleSheets=[...document.adoptedStyleSheets,sheet];
 }catch(_){return "stylesheet blocked";}
}
// Players update their controls, captions and progress bars every frame.
// Use static site variables on YouTube. No element sweeps while scrubbing.
const player="#movie_player,.html5-video-player,.video-js,.jwplayer,.plyr,.shaka-video-container,[data-media-player],video,audio,canvas";
const youtube=/(^|\.)youtube\.com$/.test(location.hostname);
function removeSheet(){
 st.remove();
 if(sheet)document.adoptedStyleSheets=document.adoptedStyleSheets.filter(x=>x!==sheet);
}
if(youtube){
 const css='html:root,html:root body,html:root :is(ytd-app,ytm-app,ytd-masthead,ytd-watch-flexy,ytd-rich-grid-renderer,ytd-page-manager,ytd-mini-guide-renderer,yt-page-navigation-progress,ytm-mobile-topbar-renderer){'+
  'color-scheme:'+(dark?'dark':'light')+'!important;background-color:'+colors[0]+'!important;color:'+colors[2]+'!important;'+
  '--yt-spec-base-background:'+colors[0]+'!important;--yt-spec-raised-background:'+colors[1]+'!important;--yt-spec-menu-background:'+colors[1]+'!important;--yt-spec-text-primary:'+colors[2]+'!important;--yt-spec-text-secondary:'+colors[2]+'!important;--yt-spec-call-to-action:'+colors[3]+'!important;--yt-spec-general-background-a:'+colors[0]+'!important;}'+
  'html:root :is(#video-title,ytd-watch-metadata h1,ytd-comments-header-renderer,#content-text,ytm-video-with-context-renderer h3){color:'+colors[2]+'!important}';
 if(sheet)sheet.replaceSync(css);else st.textContent=css;
 window[key]={stop(){removeSheet();delete window[key]},refresh(){},pending:0};
 return "applied";
}
const playing=new Set();
function activity(ev){
 const e=ev.target;
 if(!e||e.tagName!=="VIDEO")return;
 if(ev.type==="playing")playing.add(e);else playing.delete(e);
}
const mediaEvents=["playing","pause","ended","emptied","error"];
for(const name of mediaEvents)document.addEventListener(name,activity,true);
for(const e of document.querySelectorAll("video"))if(!e.paused&&!e.ended)playing.add(e);
function watching(){
 for(const video of playing)if(!video.isConnected||video.paused||video.ended)playing.delete(video);
 return playing.size>0;
}
function rgb(s){
 const m=String(s).match(/^rgba?\(\s*([\d.]+)[, ]+([\d.]+)[, ]+([\d.]+)(?:\s*[,/]\s*([\d.]+))?\s*\)$/);
 return m?[+m[1],+m[2],+m[3],m[4]===undefined?1:+m[4]]:null;
}
function hex(s){return [parseInt(s.slice(1,3),16),parseInt(s.slice(3,5),16),parseInt(s.slice(5,7),16),1]}
function lum(c){return c.slice(0,3).map(v=>{v/=255;return v<=.04045?v/12.92:Math.pow((v+.055)/1.055,2.4)}).reduce((s,v,i)=>s+v*[.2126,.7152,.0722][i],0)}
function ratio(a,b){let x=lum(a),y=lum(b);return (Math.max(x,y)+.05)/(Math.min(x,y)+.05)}
function blend(f,b){return f.slice(0,3).map((v,i)=>v*f[3]+b[i]*(1-f[3])).concat(1)}
function neutral(c){return Math.max(...c.slice(0,3))-Math.min(...c.slice(0,3))<52}
function gradient(s){
 if(!s||!s.includes("gradient(")||s.includes("url("))return null;
 const a=(s.match(/rgba?\([^)]*\)/g)||[]).map(rgb).filter(Boolean);
 return a.length>=2?a:null;
}
const base=hex(colors[0]), fg=hex(colors[2]), link=hex(colors[3]);
function clear(e){
 if(!marked.has(e))return;
 const old=marked.get(e);
 if(old===null)e.removeAttribute(attr);else e.setAttribute(attr,old);
 marked.delete(e);
}
function set(e,tokens){
 if(!tokens.length){clear(e);return;}
 if(!marked.has(e))marked.set(e,e.getAttribute(attr));
 e.setAttribute(attr,[...new Set(tokens)].join(" "));
}
// Only cache surfaces while the DOM is read-only in the current batch.
function surface(e,cache,depth=0){
 if(!e)return base;
 if(cache.has(e))return cache.get(e);
 if(depth>48)return null;
 const cs=getComputedStyle(e), b=rgb(cs.backgroundColor);
 let result=null;
 if(b&&cs.backgroundImage==="none"){
  if(b[3]>=.999)result=b;
  else {
   const parent=surface(e.parentElement,cache,depth+1);
   if(parent)result=b[3]>0?blend(b,parent):parent;
  }
 }
 cache.set(e,result);
 return result;
}
// Inspect only visible graphics on a changed, predictable surface. Keep the
// image itself untouched. Original backgrounds are recorded before each write.
const before=new WeakMap(), visible=new Set(), waiting=new Set(), samples=new Map();
const largeData=new WeakMap();
const white=[255,255,255,1], black=[0,0,0,1];
let idle=0, context=null;
function backdrop(e){
 let result=[0,0,0,0];
 for(let node=e,depth=0;node&&depth<48;node=node.parentElement,depth++){
  let b=before.get(node);
  if(b===undefined){
   const cs=getComputedStyle(node);
   if(cs.backgroundImage!=="none")return null;
   b=rgb(cs.backgroundColor);
  }
  if(!b)return null;
  const a=b[3]*(1-result[3]);
  for(let j=0;j<3;j++)result[j]+=b[j]*a;
  result[3]+=a;
  if(result[3]>.999)return result;
 }
 for(let j=0;j<3;j++)result[j]+=(1-result[3])*255;
 result[3]=1;
 return result;
}
// No network requests, full-size buffers, filters, or animation timers.
// null means unreadable, [] means opaque. Never reuse a tainted canvas.
function sample(img,url){
 if(url.length>4096&&largeData.get(img)?.url===url)return largeData.get(img).value;
 if(samples.has(url)){
  const value=samples.get(url);samples.delete(url);samples.set(url,value);
  return value;
 }
 let value=null;
 try{
  if(!context){
   const c=document.createElement("canvas");c.width=c.height=20;
   context=c.getContext("2d",{willReadFrequently:true});
  }
  context.clearRect(0,0,20,20);
  context.drawImage(img,0,0,20,20);
  const data=context.getImageData(0,0,20,20).data;
  const bins=new Map();let clear=0;
  for(let i=0;i<data.length;i+=4){
   const a=data[i+3];
   if(a<240)clear++;
   if(a<48)continue;
   const key=(data[i]>>5)*256+(data[i+1]>>5)*32+(data[i+2]>>5)*4+(a>>6);
   if(bins.has(key))bins.get(key).count++;
   else bins.set(key,{c:[data[i],data[i+1],data[i+2],a/255],count:1});
  }
  value=clear>=4?[...bins.values()].sort((a,b)=>b.count-a.count).slice(0,24):[];
 }catch(_){context=null}
 if(url.length<=4096){
  if(samples.size>=96)samples.delete(samples.keys().next().value);
  samples.set(url,value);
 }else largeData.set(img,{url,value});
 return value;
}
function needsBacking(bins,old,now,plate){
 let lost=0,total=0;
 for(const {c,count} of bins){
  const prev=ratio(blend(c,old),old),next=ratio(blend(c,now),now);
  if(next<3&&prev>=3&&prev>next*1.4&&ratio(blend(c,plate),plate)>=3)lost+=count;
  total+=count;
 }
 return total>0&&lost>=.30*total;
}
function vectorPaint(e){
 // Only small inline symbols. Avoid charts, gradients, masks and artwork.
 if(e.childElementCount>12)return [];
 const walk=document.createTreeWalker(e,NodeFilter.SHOW_ELEMENT);
 const bins=[];let count=0;
 for(let n=walk.nextNode();n;n=walk.nextNode()){
  if(++count>12)return [];
  if(!/^(path|rect|circle|ellipse|line|polygon|polyline|use|g|title)$/.test(n.localName))return [];
  if(n.localName==="title"||n.localName==="g")continue;
  const s=getComputedStyle(n);
  for(const paint of [s.fill,s.stroke]){
   const c=rgb(paint);if(c&&c[3])bins.push({c,count:1});
  }
 }
 return bins;
}
function protect(e){
 if(!visible.has(e)||!e.isConnected)return;
 const vector=e.localName==="svg";
 if(!vector&&(!e.complete||!e.naturalWidth))return;
 const style=getComputedStyle(e);
 if(style.backgroundImage!=="none"||rgb(style.backgroundColor)?.[3]!==0)return;
 const now=surface(e.parentElement,new Map()),old=backdrop(e.parentElement);
 if(!old||!now||ratio(old,now)<1.45)return;
 const light=lum(old)>.179,plate=light?white:black;
 let apply=false;
 if(vector){
  if(e.clientWidth>512||e.clientHeight>256)return;
  apply=needsBacking(vectorPaint(e),old,now,plate);
 }else{
  const url=e.currentSrc||e.src;
  if(!url||/^data:image\/jpe?g[;,]/i.test(url)||/\.jpe?g(?:[?#]|$)/i.test(url))return;
  const hint=/(?:^|[^a-z])(logo|wordmark|icon|brand|logotype)(?:[^a-z]|$)/i.test(
   [e.alt,e.id,e.className,url.startsWith("data:")?"":url.slice(0,256)].join(" "));
  // Do not read pixels across origins without CORS or force decoding large photos.
  if(e.naturalWidth*e.naturalHeight>2100000||(!hint&&(e.clientWidth>640||e.clientHeight>384)))return;
  const safe=url.startsWith("data:")||e.crossOrigin!==null||new URL(url,document.baseURI).origin===location.origin;
  const bins=safe?sample(e,url):null;
  apply=bins===null?hint&&e.clientHeight<=160&&e.clientWidth<=512&&ratio(old,now)>3:
    needsBacking(bins,old,now,plate);
 }
 if(apply)return [e,light?"paper":"night"];
}
function work(deadline){
 idle=0;if(stopped)return;
 let n=0;const writes=[];
 for(const e of waiting){
  waiting.delete(e);
  try{const change=protect(e);if(change)writes.push(change)}catch(_){}
  if(++n>=3||!deadline||deadline.timeRemaining()<2)break;
 }
 for(const [e,token] of writes)set(e,["blend",token]);
 requestWork();
}
function requestWork(){
 if(stopped||idle||!waiting.size)return;
 idle=window.requestIdleCallback?requestIdleCallback(work,{timeout:250}):requestAnimationFrame(()=>work(null));
}
const visibility=typeof IntersectionObserver==="function"?new IntersectionObserver(entries=>{
 if(stopped)return;
 for(const entry of entries){
  const e=entry.target;
  if(entry.isIntersecting&&e.isConnected){visible.add(e);waiting.add(e)}
  else{visible.delete(e);waiting.delete(e)}
 }
 requestWork();
}):null;
function watch(e){
 if(!visibility)return;
 if(visible.has(e)){waiting.add(e);requestWork()}else visibility.observe(e);
}
function loaded(ev){
 if(ev.target.tagName==="IMG"){add(ev.target);schedule()}
}
function forget(e){
 clear(e);before.delete(e);
 if(e.tagName==="IMG"||e.localName==="svg"){
  visibility?.unobserve(e);visible.delete(e);waiting.delete(e);
 }
}
function directText(e){
 for(let n=e.firstChild;n;n=n.nextSibling)if(n.nodeType===3&&/\S/.test(n.nodeValue))return true;
 return false;
}
function mediaWrapper(e){
 if(e.children.length===0||e.children.length>5||directText(e))return false;
 function mediaChild(x,depth){if(/^(IMG|PICTURE|SOURCE|SVG)$/.test(x.tagName))return true;return depth<3&&x.children.length===1&&!directText(x)&&mediaChild(x.children[0],depth+1)}
 return Array.from(e.children).every(x=>mediaChild(x,0));
}
function classify(e){
 if(!e.isConnected||e===st||e.closest(player))return;
 before.delete(e);
 const name=e.tagName;
 if(name==="IMG"||e.localName==="svg"&&!e.ownerSVGElement)watch(e);
 if(media.test(name)){
  if(/^(IMG|PICTURE)$/.test(name)&&/multiply|darken|color-burn/.test(getComputedStyle(e).mixBlendMode))
   return {e,tokens:["blend"]};
  return;
 }
 if(e.closest('video,audio,canvas,svg,[contenteditable=true]'))return;
 const cs=getComputedStyle(e);
 // Some pages reveal sections using only CSS keyframes. Their colors must
 // already be readable at the instant they become visible.
 if(cs.display==="none")return;
 const tokens=[], b=rgb(cs.backgroundColor), isRoot=e===root||e===document.body;
 // Translucent scrims can cover an entire product photo. Repainting their
 // solid black fill as a light panel would bleach the content underneath.
 if(!isRoot&&parseFloat(cs.opacity)<1&&!directText(e)&&
   (cs.position==="absolute"||cs.position==="fixed"||!e.childElementCount))return;
 const hasBg=cs.backgroundImage!=="none", g=hasBg&&gradient(cs.backgroundImage);
 if(!isRoot&&mediaWrapper(e)){
  if(/multiply|darken|color-burn/.test(cs.mixBlendMode))tokens.push("blend");
  return {e,tokens};
 }
 if(isRoot&&!hasBg)tokens.push("root");
 else if(!simple&&dark&&g&&g.every(c=>neutral(c))&&g.some(c=>c[3]>=.85&&lum(c)>.45)&&(g.every(c=>c[3]>=.95)||directText(e)))tokens.push("gradient");
 else if(!hasBg&&b&&b[3]>=.95&&neutral(b)){
  const l=lum(b);
  if(dark?l>.16||(!simple&&l>.008):l<.22||(!simple&&l>.72))tokens.push("panel");
 }
 if(tokens.length)before.set(e,hasBg?null:b);
 const input=/^(INPUT|TEXTAREA|SELECT)$/.test(name);
 const text=input||tokens.includes("panel")||directText(e)||/^(BUTTON|A|LABEL|OPTION)$/.test(name);
 const border=!simple&&cs.borderTopStyle!=="none"&&parseFloat(cs.borderTopWidth)>0;
 return {e,tokens,input,text,border,staging:tokens.length>0&&cs.transitionDuration!=="0s"};
}
function contrast(item,cache){
 const {e,tokens,input,text,border}=item;
 if(!text&&!border)return;
 const actual=surface(e,cache);
 if(!actual)return; // photos, gradients and complex backgrounds cannot be inferred
 const cs=getComputedStyle(e);
 if(text){
  const f=rgb(cs.webkitTextFillColor||cs.color);
  const anchor=e.closest("a[href]"), preferred=anchor?link:fg;
  if(f&&f[3]>0&&cs.backgroundClip!=="text"&&
     (ratio(blend(f,actual),actual)<4.5||(!simple&&neutral(f)&&f[3]===1))){
   if(ratio(preferred,actual)>=4.5)tokens.push(anchor?"link":"text");
   else tokens.push(lum(actual)>.179?"dark":"light");
   if(cs.webkitTextFillColor)tokens.push("ink");
   if(anchor&&anchor===e&&e.parentElement&&e.parentElement.childElementCount<8&&directText(e.parentElement))tokens.push("underline");
  }
  if(input&&!simple)tokens.push("placeholder","caret");
 }
 if(border){
  const stroke=rgb(cs.borderTopColor);
  if(stroke&&stroke[3]>.5&&ratio(stroke,actual)<1.25)tokens.push("border");
 }
}
function add(e){if(e&&e.nodeType===1&&!queued.has(e)&&queue.length-index<22000){queued.add(e);queue.push(e)}}
function tree(e){add(e);if(e&&e.querySelectorAll)for(const x of e.querySelectorAll("*"))add(x)}
// Class and visibility changes may affect descendants. Collapse overlapping
// roots until the next paint, including changes from multiple observer calls.
const roots=new Set(),styles=new Map();
let limit=64;
function schedule(){if(!frame&&!stopped&&(index<queue.length||roots.size||styles.size))frame=requestAnimationFrame(pump)}
// Ignore only position/scale-only inline updates, common on progress rails,
// scrolling lists and hover previews. Keep opacity, CSS variables and colors.
const motion=/^(?:transform|translate|scale|rotate|left|right|top|bottom|width|height)\s*:\s*[-a-z0-9.,% ()+]+$/i;
function paint(css){
 if(!css)return "";
 if(css.length>1024||/["'{}\\]/.test(css))return css;
 return css.split(";").map(x=>x.trim()).filter(x=>x&&!motion.test(x)).join(";");
}
function drainRoots(){
 for(const [e,old] of styles){
  if(e.isConnected && !roots.has(e) && paint(old)!==paint(e.getAttribute("style")))roots.add(e);
 }
 styles.clear();
 outer:for(const e of roots){
  if(!e.isConnected)continue;
  for(let parent=e.parentElement;parent;parent=parent.parentElement)if(roots.has(parent))continue outer;
  tree(e);
 }
 roots.clear();
}
function pump(){
 frame=0;if(stopped)return;
 const start=performance.now();
 drainRoots();
 // Separate reads from writes. A dense product list must not force a style
 // recalculation for each element. Resize and mutation work coalesce by node.
 const batch=[],items=[],cache=new Map();
 const budget=watching()?Math.min(limit,12):limit;
 while(index<queue.length&&batch.length<budget){
  const e=queue[index++];queued.delete(e);clear(e);batch.push(e);
 }
 for(const e of batch){try{const item=classify(e);if(item)items.push(item)}catch(_){}}
 // Read the final surface, not a frame halfway through a CSS transition.
 for(const item of items){
  item.count=item.tokens.length;
  set(item.e,item.staging?item.tokens.concat("staging"):item.tokens);
 }
 for(const item of items){try{contrast(item,cache)}catch(_){}}
 for(const item of items)if(item.staging||item.tokens.length!==item.count)set(item.e,item.tokens);
 // Shrink batches when style/layout reads are costly on a slower display.
 const cost=performance.now()-start;
 if(cost>4)limit=Math.max(8,limit>>1);
 else if(cost<3 && batch.length===limit)limit=Math.min(128,limit+16);
 if(index>=queue.length){queue=[];index=0}else {if(index>4000){queue=queue.slice(index);index=0}schedule()}
}
observer=new MutationObserver(ms=>{
 for(const m of ms){
  const target=m.target.nodeType===1?m.target:m.target.parentElement;
  if(target&&target.closest(player))continue;
  if(m.type==="childList"){
    for(const e of m.addedNodes)if(e!==st&&e.nodeType===1)roots.add(e);
    for(const e of m.removedNodes)if(e.nodeType===1){if(!e.isConnected){forget(e);for(const x of e.querySelectorAll("*"))forget(x)}}
  }else if(m.type==="characterData")add(m.target.parentElement);else if(m.attributeName==="src"||m.attributeName==="srcset"){
   if(m.target.tagName==="IMG")add(m.target);
  }else if(m.attributeName==="style"){
   if(!styles.has(m.target))styles.set(m.target,m.oldValue);
  }else if(m.oldValue!==m.target.getAttribute(m.attributeName))roots.add(m.target);
 }schedule()
});
observer.observe(root,{subtree:true,childList:true,characterData:true,attributes:true,attributeOldValue:true,attributeFilter:["style","class","hidden","aria-expanded","open","src","srcset"]});
document.addEventListener("load",loaded,true);
document.addEventListener("error",loaded,true);
function refresh(){roots.add(root);schedule()}
function stop(){
 stopped=true;
 document.removeEventListener("load",loaded,true);document.removeEventListener("error",loaded,true);
 visibility?.disconnect();visible.clear();waiting.clear();samples.clear();context=null;
 if(idle){if(window.cancelIdleCallback)cancelIdleCallback(idle);else cancelAnimationFrame(idle)}
 observer.disconnect();cancelAnimationFrame(frame);window.removeEventListener("resize",refresh);
 document.removeEventListener("visibilitychange",refresh);removeSheet();
 for(const name of mediaEvents)document.removeEventListener(name,activity,true);
 playing.clear();
 for(const e of marked.keys())clear(e);
 queue=[];queued.clear();roots.clear();styles.clear();delete window[key];
}
window[key]={stop,refresh,get pending(){return queue.length-index+roots.size+styles.size}};
tree(root);schedule();window.addEventListener("resize",refresh,{passive:true});document.addEventListener("visibilitychange",refresh);
return "applied";
})(KANNOVA_CONFIG);
