import fs from 'node:fs';
import { pathToFileURL } from 'node:url';
import {resolve} from 'node:path';
import assert from 'node:assert/strict';
const folder=process.argv[2]||'/tmp/uboparse413';
const rules=process.argv[3]||'ad413/preset';
const fromXpi=name=>import(pathToFileURL(resolve(folder,'js',name+'.js')).href);
const {AstFilterParser}=await fromXpi('static-filtering-parser');
const f=new AstFilterParser({interactive:true});
for (let line of fs.readFileSync(rules+'/Kannova-413-My-filters.txt','utf8').trim().split('\n')) {
 if(!line||line.startsWith('!'))continue;
 f.parse(line);
 assert(f.isFilter()&&!f.hasError(),line);
 console.log('Parsed',f.isNetworkFilter()?'network':'cosmetic',line);
}
const {default:Switches}=await fromXpi('hnswitches');
const s=new Switches();
s.fromString(fs.readFileSync(rules+'/Kannova-413-My-rules.txt','utf8'));
for (const site of ['watchseries.sc','watchseries.bar','miruro.cx'])assert(s.evaluateZ('no-popups',site),site);
assert(!s.evaluateZ('no-popups','example.com'));
console.log(s.toString());
