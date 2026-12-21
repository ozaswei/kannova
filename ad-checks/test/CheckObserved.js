// In-memory replay of observed host names. Never issues any requests.
const vm=require('node:vm'),fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
const base=process.argv[2]||'check412/source/assets/kannova-extension';
let receive, request;
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>receive=f}},tabs:{sendMessage:()=>Promise.resolve([]),onRemoved:{addListener:f=>{}}},webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
vm.runInNewContext(fs.readFileSync(path.join(base,'background.js'),'utf8'),{browser,URL,fetch:async x=>({json:async()=>JSON.parse(fs.readFileSync(path.join(base,x),'utf8'))})});
const files=process.argv[3]||'ad413';
const seeds=Object.fromEntries(fs.readFileSync(files+'/sites.tsv','utf8').trim().split('\n').map(s=>s.split('\t')));
const records=fs.readFileSync(files+'/evidence/html.jsonl','utf8').trim().split('\n').map(JSON.parse);
const probes=[['WatchSeriesSC','jc.oofierkouroi.qpon'],['WatchSeriesSC','example.com'],['GoGoAnime','tq.minusesasfast.com']];
for(const r of records)for (const name of r.external||[])if(new URL(seeds[r.name]).hostname!==name&&!probes.some(x=>x[0]===r.name&&x[1]===name))probes.push([r.name,name]);
async function test(){
 let id=0;
 for(const [name,host] of probes){
  const src=seeds[name],tabId=++id,sender={frameId:0,url:src,tab:{id:tabId}};
  function blocked(type){return !!request({tabId,type,frameId:0,url:'https://'+host+'/sample.js',originUrl:src,documentUrl:src}).cancel}
  let early=blocked('script');
  await receive({url:src,config:{url:src,level:1,cosmeticLevel:1}},sender);
  let after=blocked('script'),frame=blocked('sub_frame'),doc=blocked('main_frame');
  await receive({url:src,config:{url:src,level:0,cosmeticLevel:0}},sender);
  assert.equal(blocked('script'),false);
  console.log(JSON.stringify({name,host,early,after,frame,doc}))
 }
}
setTimeout(()=>test().catch(e=>{console.error(e);process.exitCode=1}),100)
