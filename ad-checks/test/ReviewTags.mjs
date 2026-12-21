import vm from 'node:vm';
import fs from 'node:fs';
import {resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
const [folder,ext,baseline]=process.argv.slice(2);
function load(root){
let request,receive,close;
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>receive=f}},tabs:{onRemoved:{addListener:f=>close=f},sendMessage:async()=>{}},webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
vm.runInNewContext(fs.readFileSync(resolve(root,'background.js'),'utf8'),{URL,Promise,setTimeout,clearTimeout,browser,fetch:async x=>({json:async()=>JSON.parse(fs.readFileSync(resolve(root,x)))})});
return {request,receive,close};
}
const {request,receive,close}=load(ext);
const ref=baseline?load(baseline):null;
const {StaticNetFilteringEngine:Engine}=await import(pathToFileURL(resolve(folder,'index.js')).href);
const engine=await Engine.create();
const lists=['ublock/filters.min.txt','ublock/badware.min.txt','ublock/privacy.min.txt','ublock/quick-fixes.min.txt','ublock/unbreak.min.txt','thirdparties/pgl.yoyo.org/as/serverlist','thirdparties/urlhaus-filter/urlhaus-filter-online.txt','thirdparties/easylist/easylist.txt','thirdparties/easylist/easyprivacy.txt'].map(name=>({name,raw:fs.readFileSync(resolve(folder,'assets',name),'utf8')}));
await engine.useLists(lists);
let tabId=0;
for(const line of fs.readFileSync(0,'utf8').split('\n')){
 if(!line)continue;
 const {name,originURL,url,host,type}=JSON.parse(line);
 const result=engine.matchRequest({originURL,url,type});
 tabId++;
 const sample={tabId,type,documentUrl:originURL,originUrl:originURL,url,frameId:type==='script'?0:1,parentFrameId:0};
 request({tabId,type:'main_frame',frameId:0,url:originURL});
 const pending=request(sample);
 await receive({url:originURL,config:{url:originURL,level:1}},{url:originURL,frameId:0,tab:{id:tabId}});
 const early=!!(await pending).cancel;
 const configured=!!(await request(sample)).cancel;
 close(tabId);
 let before=null,after=null;
 if(ref){
   ref.request({tabId,type:'main_frame',frameId:0,url:originURL});
   before=!!(await ref.request(sample)).cancel;
   await ref.receive({url:originURL,config:{url:originURL,level:1}},{url:originURL,frameId:0,tab:{id:tabId}});
   after=!!(await ref.request(sample)).cancel;
   ref.close(tabId);
 }
 console.log(JSON.stringify({name,host,type,ubo:result===1,early,configured,before,after}));
}
await Engine.release();
