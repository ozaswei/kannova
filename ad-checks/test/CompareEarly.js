// Local network-filter policy replay. No live network requests or host lookups.
const vm=require('node:vm'),fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
const root=process.argv[2]||'ad413/source/assets/kannova-extension';
const files=process.argv[3]||'ad413';
const inputs=fs.readFileSync(files+'/evidence/replay.jsonl','utf8').trim().split('\n').map(JSON.parse);
const seeds=Object.fromEntries(fs.readFileSync(files+'/sites.tsv','utf8').trim().split('\n').map(s=>s.split('\t')));
let request,receive,close;
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>receive=f}},tabs:{onRemoved:{addListener:f=>close=f},sendMessage:async()=>{}},webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
vm.runInNewContext(fs.readFileSync(path.join(root,'background.js'),'utf8'),{URL,Promise,setTimeout,clearTimeout,browser,fetch:async x=>({json:async()=>JSON.parse(fs.readFileSync(path.join(root,x)))})});
const delay=ms=>new Promise(done=>setTimeout(done,ms));
(async()=>{
 await delay(60);
 let tabId=0;
 for(const {name,host,early,after} of inputs){
   tabId++;
   const url=seeds[name], test={tabId,type:'script',frameId:0,url:'https://'+host+'/sample.js',documentUrl:url,originUrl:url};
   request({type:'main_frame',frameId:0,tabId,url});
   const pending=request(test);
   await delay(30);
   await receive({url,config:{url,level:1}},{url,frameId:0,tab:{id:tabId}});
   const current=!!(await pending).cancel;
   assert.equal(current,after,host);
   assert.equal(!!(await request(test)).cancel,after,host);
   close(tabId);
   console.log(JSON.stringify({name,host,early,after,current}));
 }
})().catch(e=>{console.error(e);process.exitCode=1});
