// Real Chromium playback of a locally synthesized WebM on a fully intercepted
// controlled test page. Tests Kannova fallback, NOT the genuine SponsorBlock
// extension, YouTube account, ad-block bypass or any live third-party service.
const fs=require('node:fs'),path=require('node:path'),os=require('node:os'),assert=require('node:assert/strict'),cp=require('node:child_process');
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||'playwright');
const source=fs.readFileSync(path.join(process.argv[2]||path.resolve(__dirname,'../assets/kannova-extension'),'sponsor.js'),'utf8');
(async()=>{
 let checks=0;const dir=fs.mkdtempSync(path.join(os.tmpdir(),'kannova-sponsor-'));
 let browser;
 try{
  const video=path.join(dir,'fixture.webm');
  cp.execFileSync('ffmpeg',['-v','error','-y','-f','lavfi','-i','color=c=black:s=160x90:r=15:d=12','-c:v','libvpx','-deadline','realtime','-an',video]);
  browser=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH||'/usr/bin/chromium',args:['--no-sandbox','--autoplay-policy=no-user-gesture-required']});
  const page=await browser.newPage();
  await page.addInitScript(()=>{window.browser={runtime:{id:'tools@kannova.local',onMessage:{addListener(fn){window.__deliverSponsor=fn;}}}};});
  await page.addInitScript({content:source});
  const bytes=fs.readFileSync(video);
  await page.route('https://**/*',r=>{
   const url=new URL(r.request().url());
   if(url.pathname==='/fixture.webm'){
    const range=r.request().headers().range;
    const m=range&&range.match(/^bytes=(\d+)-(\d*)$/);
    if(m){
     const start=Number(m[1]),end=m[2]?Math.min(Number(m[2]),bytes.length-1):bytes.length-1;
     return r.fulfill({status:206,headers:{'content-type':'video/webm','accept-ranges':'bytes','content-range':'bytes '+start+'-'+end+'/'+bytes.length},body:bytes.subarray(start,end+1)});
    }
    return r.fulfill({contentType:'video/webm',headers:{'accept-ranges':'bytes'},body:bytes});
   }
   return r.fulfill({contentType:'text/html',body:'<!doctype html><title>Controlled video</title><video src="/fixture.webm" width="160" height="90" muted playsinline></video>'});
  });
  const url='https://www.youtube.com/watch?v=ABCDEFGHIJK',id='ABCDEFGHIJK';
  await page.goto(url);
  await page.waitForFunction(()=>document.querySelector('video').readyState>=2);
  const deliver=(segments=[[2,5]],videoId=id,sender='tools@kannova.local',extra={})=>page.evaluate(({url,segments,videoId,sender,extra})=>window.__deliverSponsor({kannovaSponsor:true,url,videoId,segments,...extra},{id:sender}),{url,segments,videoId,sender,extra});
  const position=(at,play=true)=>page.evaluate(async({at,play})=>{
   const v=document.querySelector('video');v.pause();v.currentTime=at;
   if(v.seeking)await new Promise(r=>v.addEventListener('seeked',r,{once:true}));if(play)await v.play();
  },{at,play});
  const below=async(label)=>{await page.waitForTimeout(600);const v=await page.evaluate(()=>document.querySelector('video').currentTime);assert(v<4.5,label+': '+v);checks++;};
  await deliver([[2,5]],id,'untrusted');await position(2.1);await below('foreign extension rejected');
  await deliver([[2,5]],'ZZZZZZZZZZZ');await position(2.1);await below('wrong video rejected');
  await deliver();await position(2.1,false);await below('paused does not seek');
  await page.evaluate(()=>document.body.classList.add('ad-showing'));await position(2.1);await below('ad-playing guard');
  await page.evaluate(()=>document.body.classList.remove('ad-showing'));
  await page.waitForFunction(()=>document.querySelector('video').currentTime>=5,{},{timeout:5000});checks++;
  await deliver([[2,4],[3,6],['bad',9],[-2,9]]);await position(2.1);
  await page.waitForFunction(()=>document.querySelector('video').currentTime>=6,{},{timeout:5000});checks++;
  await deliver([]);await position(2.1);await below('empty policy revokes');
  await deliver();await deliver([],id,'tools@kannova.local',{clear:true});await position(2.1);await below('explicit clear');
  await deliver([[2,13]]);await position(2.1);await below('range beyond actual duration not skipped');
  await deliver();await page.evaluate(()=>document.title='Just a moment...');await position(2.1);await below('verification page not modified');
  await page.evaluate(()=>document.title='Controlled video');await deliver();
  await page.evaluate(()=>history.pushState({},'', '/watch?v=ZZZZZZZZZZZ'));await position(2.1);await below('navigation revokes');
  console.log('PASS '+checks+' actual browser synthesized-video sponsor fallback behavior checks');
 }finally{if(browser)await browser.close();fs.rmSync(dir,{recursive:true,force:true});}
})().catch(e=>{console.error(e);process.exitCode=1;});
