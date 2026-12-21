/* Compare per-request URL construction and filter decisions on mock extension events.
 * node FilterCostTest.js candidate-background.js [baseline-background.js]
 */
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
async function run(path,baseline) {
 let message, request, parses=0;
 class Counter extends URL {constructor(...args){super(...args);parses++;}}
 const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>message=f}},
    tabs:{onRemoved:{addListener:()=>{}}},webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
 const fixture={'tracker.example':[['',0,1,0,1,0],['/ok',1,0,0,0,0]]};
 const context=vm.createContext({browser,URL:Counter,fetch:async()=>({json:async()=>fixture})});
 vm.runInContext(fs.readFileSync(path,'utf8'),context);
 await new Promise(done=>setImmediate(done));
 const url='https://discord.com/channels/@me', tab={id:2};
 await message({url,config:{url,level:1}},{tab,frameId:0,url});
 parses=0;
 const check=(asset,doc=url)=>!!request({tabId:tab.id,url:asset,documentUrl:doc,type:'script'}).cancel;
 for(let i=0;i<100;i++){
    assert(!check("https://discord.com/assets/"+i));
    assert(!check("https://cdn.example.com/img/"+i));
    assert(check("https://tracker.example/path/"+i));
    assert(!check("https://tracker.example/ok/"+i));
 }
 console.log(baseline?'3.8':'Candidate','400 requests, URL constructor calls',parses);
 if(!baseline) assert.equal(parses,800);
 assert(!check('https://tracker.example/path','https://other.example/path'));
 if(!baseline) {
    assert(!check('https://tracker.example/path','https://discord.com/cdn-cgi/test'));
    assert(!check('https://tracker.example/cdn-cgi/protected'));
    assert(!check('https://tracker.example/path','not a URL'));
    assert(!check('bad URL'));
    await message({url,config:{url,level:0}},{tab,frameId:0,url});
    assert(!check('https://tracker.example/path'));
 }
}
(async()=>{
 if (process.argv[3]) await run(process.argv[3],true);
 await run(process.argv[2],false);
 console.log('PASS actor isolation, disabled and challenge guards, blocked path and exception');
})().catch(e=>{console.error(e);process.exitCode=1});
