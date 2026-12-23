/* Run with PLAYWRIGHT_MODULE and CHROMIUM_PATH set to local installs.
 * Tests real Chromium (synthetic pages), not live Amazon or Android WebView. */
const fs=require('fs'),path=require('path'),assert=require('assert');
const {chromium}=require(process.env.PLAYWRIGHT_MODULE||'playwright');
const src=fs.readFileSync(path.join(__dirname,'../src/main/assets/kannova-theme.js'),'utf8');
const dynamic=fs.readFileSync(path.join(__dirname,'../src/main/assets/darkreader.js'),'utf8').replace('global.DarkReader = {}','global.__kannovaDarkReader32 = {}');
const palettes=[
 ['#17141e','#30263d','#e8e0f1','#c9b4ea'],
 ['#1c1914','#342d23','#ede3cf','#d4b77e'],
 ['#201517','#382326','#f0dce0','#e5b9be'],
 ['#141d18','#26382e','#e0efe3','#b9d4c0'],
 ['#151719','#24272b','#e3e5e8','#a6c8ff'],
 ['#000000','#151515','#e9e0f3','#cbb5ed']
];
const fixture=`<!doctype html><html><head><style>
html,body{background:#fff;color:#111;margin:0;font:18px sans-serif}
#card{background:#fff;color:#111;padding:10px}
#black{background:#181818;color:#000}
#white{background:#fff;color:#eee}
#strip{background-image:linear-gradient(90deg,#fff,#333,#fff);color:#fff;padding:12px}
#alphaStrip{background-image:linear-gradient(90deg,rgba(255,255,255,1),rgba(255,255,255,0),rgba(255,255,255,1));color:#fff;padding:12px}
#product{display:block;width:120px;height:80px;background:white}
#product img{width:100%;height:100%;mix-blend-mode:multiply}
#darkCard{background:#1b1b1b;color:#000}
#hero{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='8' height='8'%3E%3Crect fill='red' width='8' height='8'/%3E%3C/svg%3E");width:100px;height:80px}
#overlay{position:absolute;inset:40px;background:linear-gradient(transparent,rgba(0,0,0,.4));pointer-events:none}
#input{background:#fff;color:#111}
#native{color:#fff;background:#056032}
#live{background:#fff;color:#111}
.changed{background:#222!important;color:#000!important}
</style></head><body><h1>Marketplace theme regression fixture</h1>
<div id="card" style="padding:10px"><div id="white">White on white</div><div id="black">Black on black</div></div>
<div id="strip">Gradient section title</div><div id="alphaStrip">Transparent neutral gradient heading</div>
<div id="product"><img src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='10' height='10'%3E%3Crect fill='white' width='10' height='10'/%3E%3Ccircle cx='5' cy='5' r='4' fill='gray'/%3E%3C/svg%3E"></div>
<div id="hero">Brand image</div><video width="100" height="100"></video><div id="overlay"></div>
<div id="darkCard">Existing dark card</div><div id="native">Branded surface</div><input id="input" placeholder="Search">
<div id="live">Dynamic change</div></body></html>`;
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,headless:true,args:['--no-sandbox','--disable-dev-shm-usage','--disable-gpu']});
 const page=await browser.newPage({viewport:{width:1280,height:720}});
 await page.setContent(fixture);await page.waitForTimeout(100);
 const snapshot=async selector=>page.$eval(selector,e=>{const s=getComputedStyle(e);return {bg:s.backgroundColor,fg:s.color,image:s.backgroundImage,blend:s.mixBlendMode,filter:s.filter,style:e.getAttribute('style')}});
 const original={};for(const k of ['#card','#strip','#alphaStrip','#product','#product img','#hero','#overlay','#native','#input'])original[k]=await snapshot(k);
 function lum(v){return v.match(/[\d.]+/g).slice(0,3).map(x=>{x=+x/255;return x<=.04045?x/12.92:((x+.055)/1.055)**2.4}).reduce((a,b,i)=>a+b*[.2126,.7152,.0722][i],0)}
 async function checkContrast(sel){const x=await snapshot(sel),a=lum(x.bg),b=lum(x.fg);assert((Math.max(a,b)+.05)/(Math.min(a,b)+.05)>=4.5,sel+JSON.stringify(x))}
 for(const p of palettes){
  assert.equal(await page.evaluate(src.replace('KANNOVA_CONFIG',JSON.stringify({dark:true,palette:p}))),"applied");
  await page.waitForTimeout(180);
  for(const sel of ['#card','#black','#white','#strip','#alphaStrip','#darkCard','#input'])await checkContrast(sel);
  assert.equal((await snapshot('#strip')).image,'none');assert.equal((await snapshot('#alphaStrip')).image,'none');
  assert.equal((await snapshot('#hero')).image,original['#hero'].image);
  assert.equal((await snapshot('#overlay')).image,original['#overlay'].image);
  assert.equal((await snapshot('#overlay')).bg,original['#overlay'].bg);
  assert.equal((await snapshot('#product')).bg,original['#product'].bg);
  assert.equal((await snapshot('#product img')).blend,'normal');
  assert.equal((await snapshot('#product img')).filter,'none');
  assert.equal((await snapshot('#card')).style,original['#card'].style);
  assert.equal(await page.locator('#kannova32-theme').count(),1);
  console.log('PASS palette',p[0],'contrast, gradient, media and untouched inline style');
 }
 await page.evaluate(()=>{const newEl=document.createElement('div');newEl.id='added';newEl.setAttribute('style','background:white;color:#eee');newEl.textContent='Lazy card';document.body.appendChild(newEl);document.querySelector('#live').classList.add('changed');});
 await page.waitForTimeout(250);await checkContrast('#added');await checkContrast('#live');
 console.log('PASS live DOM update and class mutation');
 await page.evaluate(()=>window.__kannovaTheme32.stop());
 for(const k of Object.keys(original))assert.deepStrictEqual(await snapshot(k),original[k],k);
 assert.equal(await page.locator('[data-kannova32-palette]').count(),0);
 console.log('PASS exact restoration of original attributes, gradients, media, text, inline styles');
 // repeat fresh-document switch; gentle and original modes
 await page.setContent(fixture);await page.evaluate(src.replace('KANNOVA_CONFIG',JSON.stringify({dark:true,palette:palettes[0],simple:true})));await page.waitForTimeout(180);
 assert.equal((await snapshot('#strip')).image,original['#strip'].image);assert.equal((await snapshot('#overlay')).image,original['#overlay'].image);
 await page.evaluate(src.replace('KANNOVA_CONFIG',JSON.stringify({original:true})));assert.equal(await page.locator('#kannova32-theme').count(),0);
 console.log('PASS gentle mode and Original transition');
 await page.setContent(fixture);
 const result=await page.evaluate('(function(){try{(function(){var module,exports,define;'+dynamic+'\n})();var d=window.__kannovaDarkReader32;if(!d)return false;d.enable({mode:1,brightness:100,contrast:100,sepia:0,darkSchemeBackgroundColor:"#151719",darkSchemeTextColor:"#e3e5e8"},{invert:[],css:"",ignoreInlineStyle:[],ignoreImageAnalysis:["*"]});return d.isEnabled();}catch(e){console.error(e);return false}})()');
 assert.equal(result,true);await page.waitForTimeout(400);assert(await page.locator('style.darkreader').count()>0);
 await page.evaluate(()=>window.__kannovaDarkReader32.disable());await page.waitForTimeout(100);assert.equal(await page.locator('style.darkreader').count(),0);
 console.log('PASS bundled dynamic engine loads and disables in real Chromium');
 // The default renderer also handles Soft Light and rapid changes without reloading.
 await page.setContent(`<!doctype html><style>
 html,body{background:#151515;color:white}
 #late { visibility:hidden; animation:reveal .1s .05s forwards }
 @keyframes reveal { to { visibility:visible } }
 #late, #editor {background:#151515!important;color:white!important;transition:background-color .22s}
 #editor { -webkit-text-fill-color:white }
 #offer {background:#8ec641;color:white}
 #logo {background-image:linear-gradient(#23232300,#1115),url(data:image/png;base64,iVBORw0KGgo=)}
 </style><div id="late">Price</div><div id="offer">Offer</div><input id="editor" value="a draft">
 <div id="logo"></div><div id="newText"></div>`);
 const picture=(await snapshot('#logo')).image;
 const light=['#f3f0eb','#e6e1da','#39332e','#634a95'];
 const apply=p=>page.evaluate(src.replace('KANNOVA_CONFIG',JSON.stringify({dark:p!==light,palette:p})));
 await page.focus('#editor');
 await page.locator('#editor').evaluate(e=>e.setSelectionRange(2,5));
 await apply(palettes[4]);await apply(palettes[1]);await apply(light);
 await page.waitForFunction(()=>!window.__kannovaTheme32.pending);
 await page.waitForTimeout(400);
 for(const sel of ['#late','#editor','#offer'])await checkContrast(sel);
 assert.equal((await snapshot('#logo')).image,picture);
 assert.equal(await page.locator('#editor').evaluate(e=>getComputedStyle(e).webkitTextFillColor), (await snapshot('#editor')).fg);
 assert.deepStrictEqual(await page.locator('#editor').evaluate(e=>[document.activeElement===e,e.value,e.selectionStart,e.selectionEnd]),[true,'a draft',2,5]);
 await page.evaluate(()=>{const e=document.querySelector('#newText');e.appendChild(document.createTextNode(''));});
 await page.waitForTimeout(120);
 await page.evaluate(()=>{document.querySelector('#newText').firstChild.data='New price'});
 await page.waitForFunction(()=>document.querySelector('#newText').hasAttribute('data-kannova32-palette'));
 await page.evaluate(()=>window.__kannovaTheme32.stop());
 assert.equal(await page.locator('[data-kannova32-palette],#kannova32-theme').count(),0);
 console.log('PASS Soft Light, rapid changes, late CSS reveal, text updates, branded buttons, text selection, photo backgrounds and reset');
 await browser.close();
})().catch(e=>{console.error(e);process.exit(1)});
