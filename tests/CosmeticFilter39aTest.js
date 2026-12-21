// Controlled local fixtures. No actual site content, ads, verification or user data.
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||'playwright');
const source=fs.readFileSync(path.join(process.argv[2]||path.resolve(__dirname,'../assets/kannova-extension'),'cosmetic.js'),'utf8');
(async()=>{
  const browser=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH||'/usr/bin/chromium',args:['--no-sandbox']});
  let checks=0;
  try{
    const page=await browser.newPage();
    await page.addInitScript(()=>{
      window.browser={runtime:{id:'tools@kannova.local',onMessage:{addListener(fn){window.__deliverCosmetic=fn;}}}};
    });
    await page.addInitScript({content:source});
    const html='<title>Example media</title><main id="story">Article</main><div id="ad-overlay">Advertisement</div><section class="ad-popup">Ad popup</section><div class="ad-wrapper"><video></video></div><div class="ads-wrapper"><form><input></form></div><div class="ad-popup-content"><iframe src="https://fixture.example/captcha"></iframe></div><ytd-promoted-sparkles-text-search-renderer>Promoted result</ytd-promoted-sparkles-text-search-renderer><ytd-video-renderer>Ordinary video</ytd-video-renderer><div class="ad_banner">Banner</div>';
    await page.route('https://**/*',r=>r.fulfill({contentType:'text/html',body:r.request().url().includes('/captcha')?'<!doctype html><title>Verification fixture</title>Verify':html}));
    const cfg=(enabled,host=null,id='tools@kannova.local')=>page.evaluate(({enabled,host,id})=>window.__deliverCosmetic({kannovaCosmetic:true,enabled,host:host||location.hostname},{id}),{enabled,host,id});
    const check=async(selector,isVisible,label)=>{assert.equal(await page.locator(selector).isVisible(),isVisible,label);checks++;};
    await page.goto('https://fixture.example/');
    await check('#ad-overlay',true,'no config means unmodified site');
    await cfg(true,'wrong.host');await check('#ad-overlay',true,'stale host ignored');
    await cfg(true,null,'untrusted');await check('#ad-overlay',true,'foreign sender ignored');
    await cfg(true);
    await check('#ad-overlay',false,'exact ad overlay hidden');
    await check('.ad-popup',false,'exact popup class hidden');
    await check('#story',true,'ordinary content remains');
    await check('.ad-wrapper',true,'video wrapper remains');
    await check('.ads-wrapper',true,'form wrapper remains');
    await check('.ad-popup-content',true,'embedded captcha remains');
    await check('ytd-promoted-sparkles-text-search-renderer',true,'YouTube rules not applied elsewhere');
    await page.evaluate(()=>document.body.insertAdjacentHTML('beforeend','<div class="ads-wrapper" id="lateAd">late ad</div>'));
    await check('#lateAd',false,'late DOM node covered with zero observer');
    await cfg(false);
    await check('#ad-overlay',true,'turning off restores site');
    await check('#lateAd',true,'late node restored');
    await page.goto('https://mediafire.com/');
    await cfg(true);
    await check('.ad_banner',true,'EasyList domain exception kept');
    await page.goto('https://www.youtube.com/watch?v=fixture');
    await cfg(true);
    await check('ytd-promoted-sparkles-text-search-renderer',false,'promoted result card hidden');
    await check('ytd-video-renderer',true,'ordinary result card retained');
    await check('.ad-wrapper',true,'player left alone');
    await check('.ad-popup',true,'generic selector not applied to YouTube');
    await page.goto('https://fixture.example/cdn-cgi/challenge');
    await cfg(true);
    await check('#ad-overlay',true,'challenge path preserved');
    await page.goto('https://www.hcaptcha.com/demo');
    await cfg(true);
    await check('#ad-overlay',true,'verification domain preserved');
    await page.goto('https://accounts.google.com/signin');
    await cfg(true);
    await check('#ad-overlay',true,'sign in preserved');
    await page.goto('https://fixture.example/verification');
    await page.evaluate(()=>document.title='Just a moment...');
    await cfg(true);
    await check('#ad-overlay',true,'challenge title avoids CSS');
    console.log('PASS '+checks+' cosmetic filtering fixture checks');
  }finally{await browser.close();}
})().catch(e=>{console.error(e);process.exitCode=1;});
