/* Kannova independent opt-in creator-segment fallback.
 * Only the native manager's validated segment delivery activates this script.
 * No API calls, URL retention, auto-verification or platform-ad skipping.
 */
(() => {
    "use strict";
    const host=location.hostname.toLowerCase().replace(/\.+$/,"");
    if(!(host==="youtube.com"||host.endsWith(".youtube.com")))return;
    let segments=[],id="",currentURL="";
    const eligible=()=>{
        try{
            const u=new URL(location.href);
            return u.protocol==="https:"&&u.pathname==="/watch"&&
                !/just a moment|checking your browser|verify you are human|security check/i.test(document.title)
                &&/^[A-Za-z0-9_-]{11}$/.test(u.searchParams.get("v")||"");
        }catch(_){return false;}
    };
    const clear=()=>{
        segments=[];id="";currentURL="";
        document.removeEventListener("timeupdate",onTime,true);
    };
    function onTime(event){
        const v=event.target;
        if(!eligible()||currentURL!==location.href||new URL(location.href).searchParams.get("v")!==id){clear();return;}
        if(!event.isTrusted||!(v instanceof HTMLVideoElement)||v.paused||v.ended||v.seeking||
            !v.isConnected||!Number.isFinite(v.duration)||v.duration<=0||!Number.isFinite(v.currentTime)
            ||document.querySelector(".ad-showing")||v.getClientRects().length===0)return;
        for(const [start,end] of segments){
            if(v.currentTime>=start&&v.currentTime<end&&end<v.duration){
                try{v.currentTime=end;}catch(_){}
                break;
            }
        }
    }
    browser.runtime.onMessage.addListener((msg,sender)=>{
        if(!msg||msg.kannovaSponsor!==true||!sender||sender.id!==browser.runtime.id)return;
        if(msg.clear===true){clear();return;}
        if(!eligible()||msg.url!==location.href||msg.videoId!==new URL(location.href).searchParams.get("v")
            ||!Array.isArray(msg.segments)||msg.segments.length>500)return;
        const valid=msg.segments.filter(r=>Array.isArray(r)&&r.length===2&&r.every(Number.isFinite)&&
            r[0]>=0&&r[1]>r[0]&&r[1]<=86400);
        clear();if(!valid.length)return;
        // Coalesce overlapping intervals, preserving exclusive end and preventing repeated seeks.
        valid.sort((a,b)=>a[0]-b[0]);
        for(const r of valid){
            const last=segments[segments.length-1];
            if(last&&r[0]<=last[1])last[1]=Math.max(last[1],r[1]);
            else segments.push(r.slice());
        }
        id=msg.videoId;currentURL=msg.url;
        document.addEventListener("timeupdate",onTime,true);
    });
    window.addEventListener("pagehide",clear);
    window.addEventListener("popstate",clear);
    window.navigation?.addEventListener("currententrychange",clear);
})();
