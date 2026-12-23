// Run from run-apk-web-tests.sh against the actual theme asset in the APK.
const assert = require("node:assert/strict");
const {chromium} = require(process.env.PLAYWRIGHT_MODULE || "playwright");
const path = require("path");
const src = require("fs").readFileSync(path.join(__dirname, "../src/main/assets/kannova-theme.js"), "utf8");
const dark = {dark:true,palette:["#151719","#24272b","#e3e5e8","#a6c8ff"]};
const light = {dark:false,palette:["#f3f0eb","#e6e1da","#39332e","#634a95"]};
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH,args:["--no-sandbox"]});
 try{
  const page=await browser.newPage({viewport:{width:900,height:540}});
  const errors=[];
  page.on("pageerror",e=>errors.push(e.message));
  let requests=0;
  await page.route("**/*",async route=>{
   requests++;
   if(route.request().url()==="https://fixture.test/"){
    await route.fulfill({contentType:"text/html",body:`<!doctype html><style>body{background:#fff}img,svg{width:42px;height:42px}div{background:#fff}</style>
    <div id="card">Products
    <svg id="fixed" viewBox="0 0 42 42"><path fill="#000" d="M0 0 H21 V42 H0Z"/></svg>
    <svg id="adapt" viewBox="0 0 42 42"><path fill="currentColor" d="M0 0 H21 V42 H0Z"/></svg>
    <img id="remote" alt="Brand logo" src="https://cdn.test/brand.svg">
    <img id="photo" alt="Phone" src="https://cdn.test/shoe.svg"></div>
    <div id="scrim" style="position:fixed;inset:0;pointer-events:none;opacity:.4;background:black"></div>
    <div style="background:#080808" id="dim">Night</div>
    <div style="height:1500px"></div><section id="far">Other items</section>`});
   }else await route.fulfill({contentType:"image/svg+xml",body:'<svg xmlns="http://www.w3.org/2000/svg" width="42" height="42"><rect width="21" height="42"/></svg>'});
  });
  await page.goto("https://fixture.test/");
  await page.evaluate(async()=>{
   function bitmap(color,type="png",width=21){
    const canvas=document.createElement("canvas");canvas.width=canvas.height=42;
    const ctx=canvas.getContext("2d");ctx.fillStyle=color;ctx.fillRect(0,0,width,42);
    return canvas.toDataURL("image/"+type,1);
   }
   const png=bitmap("#000");
   function insert(parent,id,src){
    const img=new Image();img.id=id;img.src=src;
    document.getElementById(parent).append(img);
   }
   for(let i=0;i<24;i++)insert("card","dup"+i,png);
   insert("card","alpha",bitmap("rgba(0,0,0,0.75)","webp"));
   insert("card","opaque",bitmap("#111","png",42));
   insert("card","orange",bitmap("#ff8600"));
   insert("card","external","data:image/svg+xml,"+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="42" height="42"><rect width="21" height="42"/></svg>'));
   insert("dim","white",bitmap("#fff"));
   insert("far","offscreen",bitmap("#222"));
   await Promise.all([...document.images].map(i=>i.decode()));
   window.reads=0;
   const read=CanvasRenderingContext2D.prototype.getImageData;
   CanvasRenderingContext2D.prototype.getImageData=function(...a){window.reads++;return read.apply(this,a)};
  });
  const run=async cfg=>page.evaluate(src.replace("KANNOVA_CONFIG",JSON.stringify(cfg)));
  const bg=id=>page.evaluate(id=>getComputedStyle(document.getElementById(id)).backgroundColor,id);
  const wait=id=>page.waitForFunction(id=>document.getElementById(id).matches('[data-kannova32-palette~="paper"],[data-kannova32-palette~="night"]'),id);
  const read=()=>page.evaluate(()=>window.reads);
  const original=await page.evaluate(()=>document.body.innerHTML);
  const clear="rgba(0, 0, 0, 0)";
  await run(dark);
  await wait("external");await wait("dup23");
  for(const id of ["dup0","alpha","external","fixed","remote"])assert.equal(await bg(id),"rgb(255, 255, 255)",id);
  for(const id of ["photo","orange","opaque","adapt","offscreen","white"])assert.equal(await bg(id),clear,id);
  assert.equal(await read(),5,"visible, readable, distinct sources only");
  await page.evaluate(()=>window.__kannovaTheme32.refresh());
  await wait("dup23");await page.waitForTimeout(350);
  assert.equal(await read(),5,"refresh reuses the sample cache");
  await page.evaluate(()=>document.querySelector("#far").scrollIntoView());
  await wait("offscreen");assert.equal(await read(),6);
  await page.evaluate(()=>window.scrollTo(0,0));
  await page.evaluate(()=>document.querySelector("#dup0").src=document.querySelector("#opaque").src);
  await page.waitForFunction(()=>!document.querySelector("#dup0").hasAttribute("data-kannova32-palette"));
  await page.evaluate(()=>document.querySelector("#dup0").src=document.querySelector("#dup1").src);
  await wait("dup0");
  assert.equal(await read(),6);
  const perf=await page.evaluate(async()=>{
   const tick=()=>new Promise(resolve=>requestAnimationFrame(resolve));
   const bar=document.createElement("section");
   bar.innerHTML="<div><span>Player</span></div>".repeat(200);
   document.body.appendChild(bar);
   while(true){await tick();if(!window.__kannovaTheme32.pending)break}
   let scans=0;
   const scan=bar.querySelectorAll.bind(bar);
   bar.querySelectorAll=selector=>{if(selector==="*")scans++;return scan(selector)};
   for(let frame=0;frame<12;frame++){
    for(let j=0;j<10;j++)bar.style.transform="translateX("+(frame*10+j)+"px)";
    await tick();
   }
   await tick();
   const animation=scans;
   bar.style.color="rgb(3, 4, 5)";
   bar.classList.add("changed");
   bar.firstElementChild.classList.add("nested");
   await tick();await tick();
   bar.remove();
   return {animation,changed:scans};
  });
  assert.deepEqual(perf,{animation:0,changed:1},"120 transform updates should not rewalk a video subtree, color and class updates coalesce");
  console.log("PASS motion-only updates and color invalidation",perf);
  await run(light);await wait("white");
  assert.equal(await bg("scrim"),"rgb(0, 0, 0)","translucent overlay above a photo");
  assert.equal(await bg("white"),"rgb(0, 0, 0)");
  assert.equal(await bg("dup1"),clear);
  await run({original:true});
  assert.equal(await page.evaluate(()=>document.body.innerHTML),original,"exact restoration");
  await run(dark);await run({original:true});
  await page.waitForTimeout(300);
  assert.equal(await page.locator("[data-kannova32-palette]").count(),0);
  assert.equal(requests,3,"no new requests");
  assert.deepEqual(errors,[]);
  console.log("PASS transparent PNG, WebP, SVG, CORS fallback, original colors, lazy visibility, cache, source changes, clean cancellation");
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
