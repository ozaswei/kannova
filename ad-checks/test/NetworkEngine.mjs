import {pathToFileURL} from 'node:url';
import {resolve} from 'node:path';
import fs from 'node:fs';
import assert from 'node:assert/strict';
const [folder,folder2]=process.argv.slice(2);
const {StaticNetFilteringEngine:Engine}=await import(pathToFileURL(resolve(folder,'index.js')).href);
const engine=await Engine.create();
const raw=fn=>fs.readFileSync(resolve(folder2,fn),'utf8');
const inputs=raw('evidence/replay.jsonl').trim().split('\n').map(JSON.parse);
const seeds=Object.fromEntries(raw('sites.tsv').trim().split('\n').map(s=>s.split('\t')));
const lists=['ublock/filters.min.txt','ublock/badware.min.txt','ublock/privacy.min.txt','ublock/quick-fixes.min.txt','ublock/unbreak.min.txt','thirdparties/pgl.yoyo.org/as/serverlist','thirdparties/urlhaus-filter/urlhaus-filter-online.txt','thirdparties/easylist/easylist.txt','thirdparties/easylist/easyprivacy.txt'].map(name=>({name,raw:fs.readFileSync(resolve(folder,'assets',name),'utf8')}));
const samples=inputs.map(({name,host})=>({name,host,type:'script',url:'https://'+host+'/sample.js'}));
for (const type of ['popup','popunder','main_frame'])for(const host of ['jc.oofierkouroi.qpon','example.com'])samples.push({name:'WatchSeriesSC',host,type,url:'https://'+host+'/'});
for (let preset of [false,true]){
 if (preset) lists.push({name:'custom',raw:raw('preset/Kannova-413-My-filters.txt')});
 await engine.useLists(lists);
 for (const {name,host,type,url} of samples) {
   const result=engine.matchRequest({originURL:seeds[name],url,type});
   const rule=result?engine.toLogData()?.raw:'';
   console.log(JSON.stringify({preset,name,host,type,result,rule}));
   if(host==='example.com')assert.notEqual(result,1);
   if(preset&&host==='jc.oofierkouroi.qpon'&&type!=='script')assert.equal(result,1,type);
 }
}
await Engine.release();
