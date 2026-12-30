// Observer only. Never add a blocking phase or a callback for subresources.
const refusals418=new Map();
browser.webRequest.onHeadersReceived?.addListener(d=>{
    if(d.type!=="main_frame"||d.tabId<0)return;
    if(d.statusCode===403 || d.statusCode===429)refusals418.set(d.tabId,hostOf(parsedURL(d.url)));
    else refusals418.delete(d.tabId);
},{urls:["https://*/*"],types:["main_frame"]});
const configs=new Map();
const sponsorPolicies=new Map();
const updates=new Map();
let networkVersion="";
let rules=Object.create(null);
let extraDomains=Object.create(null), genericRules=[];
fetch(browser.runtime.getURL("extra-network-rules.json")).then(r=>r.json()).then(r=>{
    if(r.schema!==1 || !r.domains || !Array.isArray(r.generic))return;
    extraDomains=r.domains; genericRules=r.generic;
}).catch(()=>{});
fetch(browser.runtime.getURL("network-rules.json")).then(r=>r.json()).then(r=>{if(!networkVersion)rules=r;}).catch(()=>{});
const parsedURL=u=>{try{return new URL(u)}catch(_){return null}};
const hostOf=u=>u?u.hostname.toLowerCase().replace(/\.+$/,""):"";
const suffix=(h,d)=>h===d||h.endsWith("."+d);
const protectedURL=(u,h=hostOf(u))=>{
    if(!u)return false;
    const path=u.pathname;
    // Preserve genuine verification and sign-in requests, not advertising
    // on unrelated Google paths. Never answer a verification challenge.
    return suffix(h,"accounts.google.com")||suffix(h,"cloudflare.com")||
        suffix(h,"hcaptcha.com")||suffix(h,"recaptcha.net")||
        path.startsWith("/cdn-cgi/")||
        ((suffix(h,"google.com")||suffix(h,"gstatic.com"))&&path.startsWith("/recaptcha/"));
};
function cosmeticConfig(tab,originHost,level) {
    if(!browser.tabs.sendMessage)return;
    // Reversible and local: notify only the top-frame content script of
    // the existing site policy, without URLs, queries or request logs.
    try {
        const result=browser.tabs.sendMessage(tab,{kannovaCosmetic:true,host:originHost,enabled:level>0},{frameId:0});
        if(result && typeof result.catch==="function")result.catch(()=>{});
    }catch(_){}
}
// Separate, opt-in sponsor delivery from the network-filter map.
function watchVideo(u) {
    if(!u || u.protocol!=="https:" || u.username || u.password || u.port || !suffix(hostOf(u),"youtube.com") || u.pathname!=="/watch" || protectedURL(u))return "";
    const id=u.searchParams.get("v")||"";
    return /^[A-Za-z0-9_-]{11}$/.test(id)?id:"";
}
function sponsorMessage(tab,data) {
    if(!browser.tabs.sendMessage)return;
    try {const r=browser.tabs.sendMessage(tab,{kannovaSponsor:true,...data},{frameId:0});if(r&&typeof r.catch==="function")r.catch(()=>{});}catch(_){}
}
function clearSponsor(tab){if(sponsorPolicies.delete(tab))sponsorMessage(tab,{clear:true});}
const site=h=>{const p=h.split(".");return p.length>=3&&p.at(-1).length===2&&["co","com","org","net","ac"].includes(p.at(-2))?p.slice(-3).join("."):p.slice(-2).join(".");};
browser.runtime.onMessage.addListener((msg,sender)=>{
    if (!msg || !sender.tab || sender.frameId !== 0) return Promise.resolve(null);
    const senderURL=parsedURL(sender.url), messageURL=parsedURL(msg.url);
    const originHost=hostOf(senderURL);
    if (!originHost || hostOf(messageURL)!==originHost) return Promise.resolve(null);
    if (protectedURL(senderURL,originHost) || protectedURL(messageURL,originHost)) {
        if(msg.config) {
            configs.delete(sender.tab.id);
            releaseEarly(sender.tab.id);
            clearSponsor(sender.tab.id);
            cosmeticConfig(sender.tab.id,originHost,0);
        }
        return Promise.resolve(null);
    }
    if (msg.config) {
        // Persist only the host and policy needed for filtering. Avoid retaining
        // paths, invite codes or query strings in the background extension.
        const id = sender.tab.id, level = msg.config.level;
        const outcome=refusals418.get(id)===originHost?{accessDenied418:true}:null;
        const configURL=parsedURL(msg.config.url);
        const configured=hostOf(configURL)===originHost&&!protectedURL(configURL,originHost)&&
            Number.isInteger(level)&&level>=1&&level<=3;
        // A separately validated cosmetic level cannot disable the network layer.
        const cosmeticLevel=msg.config.cosmeticLevel===undefined?level:msg.config.cosmeticLevel;
        cosmeticConfig(id,originHost,configured&&Number.isInteger(cosmeticLevel)&&cosmeticLevel>=1&&cosmeticLevel<=level?cosmeticLevel:0);
        const video=watchVideo(configURL);
        if(video && msg.config.sponsorEnabled===true && messageURL.href===senderURL.href &&
            configURL.href===messageURL.href){
            if(sponsorPolicies.get(id)!==video)clearSponsor(id);
            sponsorPolicies.set(id,video);
        }else clearSponsor(id);
        if (!configured || suffix(originHost,"youtube.com") || suffix(originHost,"google.com")) configs.delete(id);
        else {
            const prior=configs.get(id);
            if(prior && prior.top===originHost && prior.level===level){releaseEarly(id,true);return Promise.resolve(outcome);}
            configs.set(id,{top:originHost,site:site(originHost),level,frames:new Map(),counts:Object.create(null)});
        }
        releaseEarly(id,true);
        return Promise.resolve(outcome);
    }
    const tab=sender.tab.id;
    if(msg.sponsorClear===true){
        clearSponsor(tab);return Promise.resolve(null);
    }
    if(Object.prototype.hasOwnProperty.call(msg,"sponsorSegments")){
        const id=watchVideo(messageURL);
        if(!id||messageURL.href!==senderURL.href||sponsorPolicies.get(tab)!==id||msg.videoId!==id||
            !Array.isArray(msg.sponsorSegments)||msg.sponsorSegments.length>500)return Promise.resolve(null);
        const segments=msg.sponsorSegments.filter(r=>Array.isArray(r)&&r.length===2&&r.every(Number.isFinite)&&
            r[0]>=0&&r[1]>r[0]&&r[1]<=86400);
        sponsorMessage(tab,{url:msg.url,videoId:id,segments});
        return Promise.resolve(null);
    }
    if(msg.filterDiagnostics===true) {
        // Aggregate current-policy counters only. Never persist host, URL,
        // query strings, request body, credentials or request-level history.
        const c=configs.get(tab);
        return Promise.resolve(c&&c.top===originHost?{available:true,counts:{...c.counts}}:{available:false,counts:{}});
    }
    if(msg.filterStart){
        if(typeof msg.filterStart!=="string"||msg.filterStart.length>80||!Number.isInteger(msg.count)||msg.count<1||msg.count>100)return Promise.resolve(null);
        updates.set(tab,{version:msg.filterStart,parts:new Array(msg.count),size:0});return Promise.resolve(null);
    }
    if(msg.filterVersion){
        const u=updates.get(tab);
        if(!u||u.version!==msg.filterVersion||!Number.isInteger(msg.index)||msg.index<0||msg.index>=u.parts.length||typeof msg.chunk!=="string"||msg.chunk.length>120000||u.parts[msg.index]!==undefined)return Promise.resolve(null);
        u.parts[msg.index]=msg.chunk;u.size+=msg.chunk.length;return Promise.resolve(null);
    }
    if(msg.filterEnd){
        const u=updates.get(tab);updates.delete(tab);
        if(!u||u.version!==msg.filterEnd||u.size>12000000||Array.from(u.parts).some(p=>typeof p!=="string"))return Promise.resolve(null);
        try{let next=JSON.parse(u.parts.join(""));let count=0;for(const [d,rr] of Object.entries(next)){if(!/^[a-z0-9][a-z0-9.-]*[a-z0-9]$/.test(d)||!Array.isArray(rr))return Promise.resolve(null);for(const r of rr){if(!Array.isArray(r)||r.length!==6||typeof r[0]!=="string"||!r.slice(1).every(v=>v===0||v===1))return Promise.resolve(null);count++;}}if(count<1000)return Promise.resolve(null);rules=next;networkVersion=u.version;return Promise.resolve("synced:"+u.version);}catch(_){return Promise.resolve(null);}
    }
    if(typeof msg.code!=="string"||msg.code.length>1000000)return Promise.resolve(null);
    // Recheck current document just before execution, preventing stale operations after navigation.
    const target=JSON.stringify(msg.url);
    return browser.tabs.executeScript(sender.tab.id,{frameId:0,code:"if(location.href==="+target+" && !/just a moment|checking your browser/i.test(document.title)){\n"+msg.code+"\n}"}).then(a=>a[0],()=>null);
});
browser.tabs.onRemoved.addListener(id=>{refusals418.delete(id);releaseEarly(id);configs.delete(id);updates.delete(id);sponsorPolicies.delete(id);});
// WebRequest types mapped to the compiler's finite resource mask. A popup
// is deliberately NOT a main_frame alias; native Gecko navigation handles
// new-window requests and the separate exact popup-host deny list.
const TYPE={script:1,image:2,imageset:2,stylesheet:4,object:8,object_subrequest:8,xmlhttprequest:16,
    sub_frame:32,media:64,font:128,ping:256,beacon:256,websocket:512,other:1024,main_frame:2048};
const isBoundary=(p,i)=>i===p.length||!/[\w.%-]/.test(p[i]);
function matchesPath(path,p,separator,end,generic) {
    if(!path)return true;
    const star=path.indexOf("*");
    if(star<0) {
        if(generic) {
            // Only narrow named popup scripts were compiled as generic rules.
            // Require actual end, a query marker or slash etc., not arbitrary
            // extensions such as ".example" or normal text containing a name.
            const i=p.indexOf(path);
            return i>=0&&isBoundary(p,i+path.length)&&(!end||i+path.length===p.length);
        }
        const i=path.length;
        return p.startsWith(path)&&(!separator||isBoundary(p,i))&&(!end||i===p.length);
    }
    const left=path.slice(0,star),right=path.slice(star+1);
    if(!p.startsWith(left))return false;
    if(end) {
        const i=p.length-right.length;
        return i>=left.length&&p.endsWith(right)&&(!separator||isBoundary(p,p.length));
    }
    // At most one wildcard, linear search with no dynamic RegExp.
    let from=left.length;
    for(let i=p.indexOf(right,from);i>=0;i=p.indexOf(right,from)) {
        if(!separator||isBoundary(p,i+right.length))return true;
        from=i+right.length;
    }
    return false;
}
function matchExtra(r,p,lower,source,third,type,level,generic) {
    const [path,exception,thirdOnly,firstOnly,tracker,sep,end,matchCase,positive,negative,include,exclude,scoped]=r;
    if(type===2048&&!(positive&2048))return false; // typed document rule only, on origin-proven redirect.
    if(positive&&!(positive&type)||negative&type||thirdOnly&&!third||firstOnly&&third)return false;
    if(!exception&&!third&&level===1&&!scoped)return false;
    if(exclude.some(h=>suffix(source,h))||include.length&&!include.some(h=>suffix(source,h)))return false;
    return matchesPath(path,matchCase?p:lower,sep,end,generic);
}
function countBlocked(c,kind,type) {
    const key=kind+':'+(type===2048?'document':type===64?'media':type===16?'xhr':type===32?'frame':type===1?'script':'other');
    c.counts[key]=Math.min(1000000,(c.counts[key]||0)+1);
    return {cancel:true};
}
function rememberFrame(c,d,h) {
    if(d.type!=="sub_frame"||!Number.isInteger(d.frameId)||d.frameId<=0)return;
    if(c.frames.size>=64&&!c.frames.has(d.frameId))c.frames.delete(c.frames.keys().next().value);
    c.frames.set(d.frameId,h);
}
// A top-level document can schedule scripts before the native privacy
// settings reach its content port. Only wait for likely blocked requests.
// Never wait for the document itself, media, login or unsuspicious scripts.
// Decisions are recomputed under the actual tab policy or released unchanged.
const arriving=new Map();
function releaseEarly(tab,allowFilter=false) {
    const slot=arriving.get(tab);
    if(!slot)return;
    arriving.delete(tab);
    if(slot.timer!==null)clearTimeout(slot.timer);
    const c=allowFilter&&configs.get(tab);
    for(const item of slot.queue) {
        let result={};
        try{if(c&&c.top===slot.host)result=filterConfigured(item.request,c);}catch(_){}
        item.done(result);
    }
}
function noteDocument(d) {
    releaseEarly(d.tabId);
    if(!Number.isInteger(d.tabId)||d.tabId<0)return;
    const u=parsedURL(d.url),h=hostOf(u);
    if(!h||protectedURL(u,h)||suffix(h,"youtube.com")||suffix(h,"google.com"))return;
    if(arriving.size>=16)releaseEarly(arriving.keys().next().value);
    arriving.set(d.tabId,{host:h,queue:[],timer:null});
}
function beforeConfig(d) {
    const slot=arriving.get(d.tabId);
    if(!slot||slot.queue.length>=16 || typeof setTimeout!=="function" ||
        !(d.type==="script"&&d.frameId===0 || d.type==="sub_frame"&&d.parentFrameId===0))return {};
    const doc=parsedURL(d.documentUrl);
    if(!doc||hostOf(doc)!==slot.host||protectedURL(doc)||d.url.length>8192)return {};
    const u=parsedURL(d.url),h=hostOf(u);
    if(!h||site(h)===site(slot.host)||protectedURL(u,h))return {};
    // Reuse the same matcher, including exceptions, on a disposable state.
    const check={top:slot.host,site:site(slot.host),level:1,frames:new Map(),counts:Object.create(null)};
    if(!filterConfigured(d,check).cancel)return {};
    if(slot.timer===null)slot.timer=setTimeout(()=>releaseEarly(d.tabId),650);
    const request={tabId:d.tabId,type:d.type,frameId:d.frameId,parentFrameId:d.parentFrameId,
        documentUrl:doc.origin+"/",url:d.url};
    return new Promise(done=>slot.queue.push({request,done}));
}
browser.webRequest.onBeforeRequest.addListener(d=>{
    if(d.type==="main_frame"){
        refusals418.delete(d.tabId);
        if(sponsorPolicies.has(d.tabId))clearSponsor(d.tabId);
        noteDocument(d);
    }
    const c=configs.get(d.tabId);
    if(!c || !c.level)return beforeConfig(d);
    return filterConfigured(d,c);
},{urls:["https://*/*"]},["blocking"]);
function filterConfigured(d,c) {
    let u; try { u=new URL(d.url); } catch(_) { return {}; }
    const h=hostOf(u);
    if(!h)return {};
    let source=c.top;
    const main=d.type==="main_frame";
    if(main) {
        // Typed/direct address loads lack originUrl. Also don't carry a
        // previous site's filtering state over onto an explicitly new host.
        // Only an origin-proven cross-site load can be a redirect/ad navigation.
        const originURL=parsedURL(d.originUrl);
        const o=hostOf(originURL);
        const linked=o&&(o===c.top||Array.from(c.frames.values()).includes(o))&&site(h)!==site(o);
        if(!linked||protectedURL(originURL,o)||protectedURL(u,h)) {
            c.frames.clear();
            if(h!==c.top)configs.delete(d.tabId);
            return {};
        }
        source=o;
    } else {
        if(d.documentUrl) {
            const documentURL=parsedURL(d.documentUrl);
            source=hostOf(documentURL);
            if(!source||protectedURL(documentURL,source))return {};
            // Include resources within already-observed frames, but never
            // apply stale policy to a new page or an unknown foreign document.
            if(source!==c.top) {
                const frame=d.type==="sub_frame"?d.parentFrameId:d.frameId;
                if(c.frames.get(frame)!==source)return {};
            }
        }
        if(protectedURL(u,h))return {};
    }
    const third=h!==source&&site(source)!==site(h);
    const p=u.pathname+u.search, lower=p.toLowerCase();
    const type=TYPE[d.type]||0;
    let block=0, extraBlock=0, allow=false;
    for(let domain=h;domain.includes(".");domain=domain.slice(domain.indexOf(".")+1)) {
        const rr=rules[domain];
        if(Array.isArray(rr))for(const [path,exception,thirdOnly,firstOnly,tracker,separator] of rr) {
            // Basic rules only block subresources; navigation requires
            // a typed advanced document rule to avoid blocking user sites.
            if(main&&!exception)continue;
            if(thirdOnly&&!third||firstOnly&&third||!exception&&!third&&c.level===1||!p.startsWith(path))continue;
            if(separator&&p.length>path.length&&!isBoundary(p,path.length))continue;
            if(exception)allow=true;else block=Math.max(block,tracker?2:1);
        }
        const advanced=extraDomains[domain];
        if(type&&p.length<=8192&&Array.isArray(advanced))for(const rule of advanced) {
            if(!matchExtra(rule,p,lower,source,third,type,c.level,false))continue;
            if(rule[1])allow=true;else extraBlock=Math.max(extraBlock,rule[4]?2:1);
        }
    }
    // Seven explicitly named generic popup scripts (no generic path filter
    // for media, XHR, login or ordinary links).
    if(!main&&type===1&&p.length<=8192)for(const rule of genericRules) {
        if(!matchExtra(rule,u.pathname,u.pathname.toLowerCase(),source,third,type,c.level,true))continue;
        if(rule[1])allow=true;else extraBlock=Math.max(extraBlock,rule[4]?2:1);
    }
    if(!allow) {
        if(extraBlock)return countBlocked(c,extraBlock===2?'typed-tracker':'typed-ad',type);
        if(block)return countBlocked(c,block===2?'tracker':'ad',type);
        if(!main&&c.level===3&&third)return countBlocked(c,'strict-third-party',type);
    }
    if(main) {
        c.frames.clear();
        if(h!==c.top)configs.delete(d.tabId);
    } else rememberFrame(c,d,h);
    return {};
}
