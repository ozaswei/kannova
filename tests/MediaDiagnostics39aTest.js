// Local, isolated Chromium fixture. Actual media element events, not live URLs.
const assert=require('node:assert/strict'), fs=require('node:fs');
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||'playwright');
const source=fs.readFileSync(process.argv[2]||__dirname+'/../assets/kannova-extension/bridge.js','utf8');
function wav(){
 const n=24000,buf=Buffer.alloc(44+n*2);
 buf.write('RIFF');buf.writeUInt32LE(36+n*2,4);buf.write('WAVE',8);
 buf.write('fmt ',12);buf.writeUInt32LE(16,16);buf.writeUInt16LE(1,20);buf.writeUInt16LE(1,22);
 buf.writeUInt32LE(8000,24);buf.writeUInt32LE(16000,28);buf.writeUInt16LE(2,32);buf.writeUInt16LE(16,34);
 buf.write('data',36);buf.writeUInt32LE(n*2,40);
 return 'data:audio/wav;base64,'+buf.toString('base64');
}
(async()=>{
 const b=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,headless:true,
 args:['--no-sandbox','--disable-dev-shm-usage','--disable-gpu','--autoplay-policy=no-user-gesture-required']});
 try{
  const p=await b.newPage();await p.setContent('<video id="m" muted></video><img id="img">');
  await p.evaluate(()=>{window.msgs=[];window.browser={runtime:{connectNative:()=>({
    postMessage:m=>msgs.push(m),onMessage:{addListener:f=>window.recv=f},onDisconnect:{addListener:()=>{}}}),sendMessage:async()=>null}};});
  await p.addScriptTag({content:source});
  await p.evaluate(()=>{const m=document.querySelector('#m');m.dispatchEvent(new Event('error'));document.querySelector('#img').src='data:image/png;base64,eA==';});
  await p.waitForTimeout(100);
  assert.equal(await p.evaluate(()=>msgs.filter(m=>'mediaError'in m).length),0);
  console.log('PASS image and untrusted synthetic video error ignored');
  await p.evaluate(()=>{document.querySelector('#m').src='data:video/mp4;base64,YmFk';});
  await p.waitForFunction(()=>msgs.some(m=>'mediaError' in m));
  const e=await p.evaluate(()=>msgs.find(m=>'mediaError' in m));
  assert.equal(e.mediaError,4);assert.deepEqual(Object.keys(e).sort(),['mediaError','url']);
  console.log('PASS real unsupported media source reported as code 4, without source URI or text');
  // Play valid local PCM sample immediately after the error.
  await p.evaluate(data=>{const m=document.querySelector('#m');m.src=data;m.play().catch(()=>{});},wav());
  await p.waitForFunction(()=>msgs.some(m=>m.mediaStatus==='playing'));
  assert.deepEqual(Object.keys(await p.evaluate(()=>msgs.find(m=>m.mediaStatus==='playing'))).sort(),['mediaStatus','url']);
  console.log('PASS actual local playback recovery');
  // Intercept a local synthetic request, then intentionally hold it until after
  // the 12s debounce. No external server is accessed.
  let release;
  const hold=new Promise(r=>release=r);
  await p.route('https://fixture.test/stall.webm',async route=>{await hold;try{await route.abort();}catch(_){}});
  try{
   await p.evaluate(()=>{const old=document.querySelector('#m');old.pause();old.src='https://fixture.test/stall.webm';old.play().catch(()=>{});});
   await p.waitForFunction(()=>msgs.some(m=>m.mediaStatus==='waiting'),{},{timeout:16000});
   const w=await p.evaluate(()=>msgs.find(m=>m.mediaStatus==='waiting'));
   assert.deepEqual(Object.keys(w).sort(),['mediaStatus','url']);
   console.log('PASS sustained media wait after bounded delay');
  }finally{release();}
 }finally{await b.close();}
})().catch(e=>{console.error(e);process.exitCode=1;});
