// Exact candidate/APK assets plus controlled WebRequest fixtures; no live sites.
const fs=require('node:fs'), path=require('node:path'),vm=require('node:vm'),assert=require('node:assert/strict');
const base=process.argv[2]||path.resolve(__dirname,'../assets/kannova-extension');
const actual=JSON.parse(fs.readFileSync(path.join(base,'extra-network-rules.json'),'utf8'));
const popup=new Set(fs.readFileSync(path.join(base,'popup-hosts.txt'),'utf8').trim().split('\n'));
const row=(pattern,{exc=0,third=0,first=0,tracker=0,sep=0,end=0,matchCase=0,positive=0,negative=0,include=[],exclude=[],scoped=0}={})=>
 [pattern,exc,third,first,tracker,sep,end,matchCase,positive,negative,include,exclude,scoped];
const ext={schema:1,domains:{
 'typed.example':[row('/tag',{positive:1,include:['example.test'],exclude:['safe.example.test'],third:1}),row('/tag/allow',{exc:1,positive:1,include:['example.test']})],
 'neg.example':[row('/collect',{negative:64})],
 'first.example.test':[row('/metric',{positive:16,include:['first.example.test'],scoped:1})],
 'glob.example':[row('/aa/*/bb',{sep:1,positive:16}),row('/end/*/segment',{end:1,positive:16}),row('/CaseSensitive',{matchCase:1,positive:1})],
 'frameads.example':[row('/ads',{positive:1,third:1})],
 'docad.example':[row('',{positive:2048})],
 'allow.example':[row('/v',{exc:1,positive:64})],
 'mixed.example':[row('/load',{positive:1,negative:64,tracker:1})],
 // Merge known packaged rules to make tests exercise real bundled assets too.
 '07c225f3.online':actual.domains['07c225f3.online'],
},generic:actual.generic};
let message, request, removed;
const basic={'allow.example':[['',0,0,0,0,0]],'basic.example':[['',0,0,0,0,0],['/ok',1,0,0,0,0]]};
const browser={runtime:{getURL:x=>x,onMessage:{addListener:f=>message=f}},
 tabs:{onRemoved:{addListener:f=>removed=f},executeScript:async()=>['ok']},
 webRequest:{onBeforeRequest:{addListener:f=>request=f}}};
vm.runInNewContext(fs.readFileSync(path.join(base,'background.js'),'utf8'),{browser,URL,fetch:async x=>({json:async()=>x==='extra-network-rules.json'?ext:basic})});
let tests=0;
const eq=(v,w,label)=>{assert.deepEqual(v,w,label);tests++};
const cfg=(u='https://www.example.test/',level=1,id=1)=>message({url:u,config:{url:u,level}},{frameId:0,tab:{id},url:u});
const req=(url,type='script',extra={})=>!!request({url,type,tabId:1,documentUrl:'https://www.example.test/',...extra}).cancel;
(async()=>{
 await new Promise(r=>setImmediate(r)); await cfg();
 eq(req('https://typed.example/tag','script'),true,'type+positive source');
 eq(req('https://typed.example/tag','media'),false,'video not script');
 eq(req('https://typed.example/tag/allow','script'),false,'typed exception');
 eq(req('https://typed.example/TAG','script'),true,'case-insensitive by default');
 eq(req('https://allow.example/v','media'),false,'typed exception overrides broad rule');
 eq(req('https://allow.example/v','script'),true,'exception does not apply to unrelated type');
 eq(req('https://neg.example/collect','media'),false,'negative media type');
 eq(req('https://neg.example/collect','image'),true,'other type allowed to block');
 eq(req('https://glob.example/aa/path/bb/','xmlhttprequest'),true,'bounded glob and separator');
 eq(req('https://glob.example/aa/path/bbc','xmlhttprequest'),false,'glob separator mismatch');
 eq(req('https://glob.example/end/path/segment','xmlhttprequest'),true,'end anchor');
 eq(req('https://glob.example/end/path/segment/','xmlhttprequest'),false,'end anchor mismatch');
 eq(req('https://glob.example/CaseSensitive','script'),true,'match-case');
 eq(req('https://glob.example/casesensitive','script'),false,'match-case lower mismatch');
 eq(req('https://mixed.example/load','script'),true,'combined modifiers');
 eq(req('https://mixed.example/load','media'),false,'combined modifiers unaffected video');
 eq(req('https://www.example.test/player/jspopunder.js','script'),true,'packaged narrow first-party popunder script');
 eq(req('https://www.example.test/player/jspopunder.js','media'),false,'generic script rule not media');
 eq(req('https://www.example.test/player/jspopunder.js.more','script'),false,'generic name boundaries');
 eq(req('https://www.example.test/read?q=/jspopunder.js','script'),false,'query-only string not script path');
 eq(req('https://frame.example/player','sub_frame',{frameId:6,parentFrameId:0}),false,'allowed media frame');
 eq(req('https://frameads.example/ads','script',{documentUrl:'https://frame.example/player',frameId:6}),true,'filter known nested frame');
 eq(req('https://frameads.example/ads','script',{documentUrl:'https://unknown.example/player',frameId:6}),false,'unknown frame stale config fail-open');
 eq(req('https://frame2.example/player','sub_frame',{documentUrl:'https://frame.example/player',frameId:7,parentFrameId:6}),false,'nested frame observed');
 eq(req('https://frameads.example/ads','script',{documentUrl:'https://frame2.example/player',frameId:7}),true,'nested frame filter');
 eq(req('https://challenges.cloudflare.com/turnstile','script'),false,'verification bypass only filtering not challenge');
 eq(req('https://basic.example/path','media'),true,'legacy host filter');
 eq(req('https://basic.example/ok','media'),false,'legacy exception retained');
 let url='https://www.example.test/';
 let diag=await message({url,filterDiagnostics:true},{url,frameId:0,tab:{id:1}});
 const dj=JSON.stringify(diag);
 assert(diag.available&&diag.counts['typed-ad:script']>0&&diag.counts['typed-tracker:script']>0);tests++;
 eq(dj.includes('example'),false,'diagnostics no host identifier');
 eq(dj.includes('/tag'),false,'diagnostics no paths');
 eq(await message({url,filterDiagnostics:true},{url,frameId:1,tab:{id:1}}),null,'reject foreign diagnostic caller');
 eq(req('https://docad.example/','main_frame',{originUrl:url}),true,'origin-proven cross-site explicit document rule');
 eq(req('https://07c225f3.online/','main_frame',{originUrl:url}),true,'known packaged document redirect rule');
 eq(req('https://basic.example/path','main_frame',{originUrl:url}),false,'network host rule alone not top page');
 // state resets on new top-level URL. Don't reuse policy until fresh config.
 eq(req('https://typed.example/tag','script'),false,'stale config cleared on navigation');
 await cfg();
 eq(req('https://docad.example/','main_frame',{originUrl:undefined}),false,'explicit URL direct navigation not blocked');
 await cfg('https://safe.example.test/');
 eq(req('https://typed.example/tag','script',{documentUrl:'https://safe.example.test/'}),false,'negative source restriction');
 await cfg('https://first.example.test/');
 eq(req('https://first.example.test/metric','xmlhttprequest',{documentUrl:'https://first.example.test/'}),true,'explicit first-party typed scoped');
 eq(req('https://first.example.test/metric','media',{documentUrl:'https://first.example.test/'}),false,'first-party media allowed');
 await cfg('https://www.example.test/',0);
 eq(req('https://basic.example/path','script'),false,'protection off respected');
 await cfg('https://accounts.google.com/',3);
 eq(req('https://basic.example/path','script',{documentUrl:'https://accounts.google.com/'}),false,'Google login protected');
 await cfg();removed(1);
 eq(req('https://basic.example/path','script'),false,'tab-close clearing');
 eq(popup.has('07c225f3.online'),true,'packaged exact popup rule');
 eq(popup.has('accounts.google.com'),false,'popup auth exception excluded');
 eq(popup.has('streamtape.com'),false,'path/source exception entire destination excluded');
 eq(popup.has('doubleclick.net'),false,'subdomain/destination exception overlap excluded');
 eq(actual.schema,1,'advanced schema');
 const count=Object.values(actual.domains).reduce((n,r)=>n+r.length,0)+actual.generic.length;
 eq(count,2328,'packaged extra rule count');eq(popup.size,2361,'packaged exact popup host count');
 console.log(`PASS ${tests} advanced filtering + privacy regression assertions; ${count} extra network rules, ${popup.size} exact popup hosts`);
})().catch(e=>{console.error(e);process.exitCode=1;});
