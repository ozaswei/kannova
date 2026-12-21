/* Kannova 3.2: removable stylesheet, no changes to site inline CSS or layout. */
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
const rule=(token,decl)=>'['+attr+'~="'+token+'"]{'+decl+'}';
st.textContent=[
 rule("root","background-color:"+colors[0]+"!important;color-scheme:"+(dark?"dark":"light")+"!important"),
 rule("base","background-color:"+colors[0]+"!important"),
 rule("panel","background-color:"+colors[1]+"!important"),
 rule("gradient","background-image:none!important;background-color:"+colors[1]+"!important"),
 rule("text","color:"+colors[2]+"!important"),
 rule("link","color:"+colors[3]+"!important"),
 rule("light","color:#fafafa!important"),
 rule("dark","color:#121216!important"),
 rule("border","border-color:"+(dark?"#77717c":"#8e8580")+"!important"),
 rule("blend","mix-blend-mode:normal!important"),
 '['+attr+'~="placeholder"]::placeholder{color:'+(dark?'#bdb7c6':'#605951')+'!important}'
].join("\n");
(document.head||root).appendChild(st);
if(!st.sheet){st.remove();return "stylesheet blocked";}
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
const base=hex(colors[0]), panel=hex(colors[1]), fg=hex(colors[2]), link=hex(colors[3]);
function clear(e){
 if(!marked.has(e))return;
 const old=marked.get(e);
 if(old===null)e.removeAttribute(attr);else e.setAttribute(attr,old);
 marked.delete(e);
}
function set(e,tokens){
 if(!tokens.length)return;
 if(!marked.has(e))marked.set(e,e.getAttribute(attr));
 e.setAttribute(attr,[...new Set(tokens)].join(" "));
}
function surface(e){
 let layers=[];
 for(let p=e,depth=0;p&&depth<30;p=p.parentElement,depth++){
  const cs=getComputedStyle(p);
  // Background photographs and colored/transparent gradients have unknown pixel contrast.
  if(cs.backgroundImage!=="none")return null;
  const b=rgb(cs.backgroundColor);
  if(b&&b[3]>0){layers.push(b);if(b[3]>=.999)break}
 }
 let c=base;
 for(let i=layers.length-1;i>=0;i--)c=blend(layers[i],c);
 return c;
}
function mediaWrapper(e){
 if(e.children.length===0||e.children.length>5||e.textContent.trim())return false;
 function mediaChild(x,depth){if(/^(IMG|PICTURE|SOURCE|SVG)$/.test(x.tagName))return true;return depth<3&&x.children.length===1&&!x.textContent.trim()&&mediaChild(x.children[0],depth+1)}
 return Array.from(e.children).every(x=>mediaChild(x,0));
}
function mediaSafety(e,cs){
 // Amazon and other storefronts use multiply on transparent photos over a white product tile.
 // Normal compositing prevents those photos becoming almost black on a matte surface.
 if(/^(IMG|PICTURE)$/.test(e.tagName)&&/multiply|darken|color-burn/.test(cs.mixBlendMode))set(e,["blend"]);
}
function transform(e){
 if(!e.isConnected||e===st)return;
 clear(e);
 const cs=getComputedStyle(e);
 if(media.test(e.tagName)){mediaSafety(e,cs);return}
 if(e.closest('video,audio,canvas,svg,[contenteditable=true]'))return;
 if(cs.display==="none"||cs.visibility==="hidden")return;
 const tokens=[], b=rgb(cs.backgroundColor), f=rgb(cs.color);
 const g=gradient(cs.backgroundImage);
 const isRoot=e===root||e===document.body;
 const picture=mediaWrapper(e);
 const hasBg=cs.backgroundImage!=="none";
 if(picture){
   if(/multiply|darken|color-burn/.test(cs.mixBlendMode))tokens.push("blend");
   set(e,tokens);return;
 }
 // Do not give transparent overlays an opaque background; preserve all background photographs.
 if(isRoot&&!hasBg)tokens.push("root");
 else if(!simple&&dark&&g&&g.every(c=>neutral(c))&&g.some(c=>c[3]>=.85&&lum(c)>.45)&&(g.every(c=>c[3]>=.95)||!!e.textContent.trim()))tokens.push("gradient");
 else if(!hasBg&&b&&b[3]>=.95&&neutral(b)){
  let l=lum(b);
  if(dark&&l>.16)tokens.push(isRoot?"root":"panel");
  else if(!dark&&l<.22)tokens.push("panel");
  else if(dark&&!simple&&l<=.16&&l>.008&&!isRoot)tokens.push("panel");
 }
 if(tokens.length)set(e,tokens);
 const actual=surface(e);
 if(actual&&f){
  if(ratio(blend(f,actual),actual)<4.5){
   const preferred=e.tagName==="A"?link:fg;
   tokens.push(ratio(preferred,actual)>=4.5?(e.tagName==="A"?"link":"text"):(ratio([250,250,250,1],actual)>=ratio([18,18,22,1],actual)?"light":"dark"));
  }
  if(/^(INPUT|TEXTAREA)$/.test(e.tagName)&&!simple)tokens.push("placeholder");
 }
 const border=rgb(cs.borderTopColor);
 if(!simple&&actual&&border&&border[3]>.5&&cs.borderTopStyle!=="none"&&parseFloat(cs.borderTopWidth)>0&&ratio(border,actual)<1.25)tokens.push("border");
 if(tokens.length)set(e,tokens);
}
function add(e){if(e&&e.nodeType===1&&!queued.has(e)&&queue.length-index<22000){queued.add(e);queue.push(e)}}
function tree(e){add(e);if(e&&e.querySelectorAll)for(const x of e.querySelectorAll("*"))add(x)}
function schedule(){if(!frame&&!stopped)frame=requestAnimationFrame(pump)}
function pump(){
 frame=0;if(stopped)return;
 const end=performance.now()+9;let n=0;
 while(index<queue.length&&n++<160&&performance.now()<end){const e=queue[index++];queued.delete(e);try{transform(e)}catch(_){}}
 if(index>=queue.length){queue=[];index=0}else {if(index>4000){queue=queue.slice(index);index=0}schedule()}
}
observer=new MutationObserver(ms=>{
 for(const m of ms){
  if(m.type==="childList"){
    for(const e of m.addedNodes)if(e!==st)tree(e);
    for(const e of m.removedNodes)if(e.nodeType===1){if(!e.isConnected){clear(e);for(const x of e.querySelectorAll("*"))clear(x)}}
  }else tree(m.target);
 }schedule()
});
observer.observe(root,{subtree:true,childList:true,attributes:true,attributeFilter:["style","class","hidden","aria-expanded","open"]});
function refresh(){tree(root);schedule()}
function stop(){
 stopped=true;observer.disconnect();cancelAnimationFrame(frame);window.removeEventListener("resize",refresh);
 document.removeEventListener("visibilitychange",refresh);st.remove();
 for(const e of marked.keys())clear(e);
 queue=[];queued.clear();delete window[key];
}
window[key]={stop,refresh};
tree(root);schedule();window.addEventListener("resize",refresh,{passive:true});document.addEventListener("visibilitychange",refresh);
return "applied";
})(KANNOVA_CONFIG);
