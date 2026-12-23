// Paired audio lives in the extension world. No PCM is posted to page scripts.
// Only a locally consented lease can expose a real MediaStream to its exact document.
(() => {
    "use strict";
    const NAME="kannovaRequestPairedMicrophone", OFFER=60000, LIVE=600000, STALE=2500;
    let session=null;
    const page=window.wrappedJSObject || window;
    const validHome=()=>location.protocol==="https:"&&window.isSecureContext&&window.top===window&&
        !document.hidden&&!/just a moment|checking your browser|attention required/i.test(document.title)&&
        !/(?:\/cdn-cgi\/|\/captcha\/|\/recaptcha\/|\/challenge\/|\/oauth\/|\/authorize(?:\/|$)|\/login(?:\/|$))/.test(location.pathname);
    const current=s=>session===s&&s.url===location.href&&validHome();
    // This is an opt-in input routing feature, not a browser-capability shim.
    // Keep the origin and channel route aligned with native VoicePolicy399.
    const discordTarget=()=>location.origin==="https://discord.com"&&
        /^\/channels\/(?:@me|[0-9]+)(?:\/[0-9]+)?\/?$/.test(location.pathname);
    function tell(s,kind){try{s.post({voice399:kind,sid:s.sid,url:s.url});}catch(_){}}
    const lease=s=>typeof s==="string"&&/^[A-Za-z0-9_-]{21}[AQgw]$/.test(s);
    function stop(inform=true){
        const s=session;if(!s)return;session=null;
        clearInterval(s.timer);clearTimeout(s.requestTimer);
        if(s.abort){try{s.abort();}catch(_){}s.abort=null;}
        if(s.stream)for(const track of s.stream.getTracks())track.stop();
        for(const stream of s.clones)for(const track of stream.getTracks())track.stop();
        for(const source of s.sources){try{source.stop();}catch(_){}try{source.disconnect();}catch(_){}}
        s.sources.clear();
        if(s.ctx)try{s.ctx.close().catch(()=>{});}catch(_){}
        try{if(page[NAME]===s.fn)delete page[NAME];}catch(_){}
        // Restore the actual native method if the page hasn't replaced it.
        if(s.media&&s.adapterFn)try{
            if(s.media.getUserMedia===s.adapterFn)
                Reflect.deleteProperty(s.media,"getUserMedia");
        }catch(_){}
        if(s.media&&s.enumFn)try{
            if(s.media.enumerateDevices===s.enumFn)Reflect.deleteProperty(s.media,"enumerateDevices");
            navigator.mediaDevices.dispatchEvent(new Event("devicechange"));
        }catch(_){}
        if(inform)tell(s,"stop");
    }
    function call(s){
        // User activity must be real; never infer this from a remote packet.
        // Return a page-compartment Promise and a genuine wrapped DOM MediaStream.
        return new window.Promise((resolve,reject)=>{
            const rejectSafe=()=>reject(new window.DOMException("Paired microphone not available","NotAllowedError"));
            if(!current(s)||!navigator.userActivation||!navigator.userActivation.isActive||
                s.requested&&!s.accepted||
                performance.now()-s.offered>=OFFER){rejectSafe();return;}
            if(s.accepted){
                if(s.clones.size>=4){rejectSafe();return;}
                // Device previews sometimes request a fresh track before releasing
                // the old one. All handed-out clones share the original lease.
                const duplicate=s.stream.clone();
                s.clones.add(duplicate);
                resolve(window.wrappedJSObject?cloneInto(duplicate,page,{wrapReflectors:true}):duplicate);
                return;
            }
            s.requested=true;s.abort=rejectSafe;
            s.requestTimer=setTimeout(()=>{if(session===s&&!s.accepted)stop();},5000);
            try{
                const Context=window.AudioContext||window.webkitAudioContext;
                if(!Context)throw Error("WebAudio unavailable");
                const ctx=s.ctx=new Context();
                const destination=s.destination=ctx.createMediaStreamDestination();
                s.stream=destination.stream;
                ctx.resume().then(()=>{
                    if(!current(s)||ctx.state!=="running"||performance.now()-s.offered>=OFFER){stop();rejectSafe();return;}
                    try{
                        const issued=s.stream.clone();
                        s.clones.add(issued);
                        const v=window.wrappedJSObject?cloneInto(issued,page,{wrapReflectors:true}):issued;
                        clearTimeout(s.requestTimer);s.abort=null;s.accepted=true;tell(s,"accepted");resolve(v);
                    }catch(_){stop();rejectSafe();}
                },()=>{stop();rejectSafe();});
            }catch(_){stop();rejectSafe();}
        });
    }
    // Match only this document's explicit input ID. Never substitute the
    // phone for a browser-default, built-in, camera or multi-device request.
    function namedAudio(s,constraints){
        if(!constraints||constraints.video||typeof constraints.audio!=="object"||!constraints.audio)return null;
        const a=constraints.audio,d=a.deviceId;
        const matches=v=>v===s.deviceId||Array.isArray(v)&&v.length===1&&v[0]===s.deviceId;
        if(a.groupId!==undefined||!(matches(d)||d&&typeof d==="object"&&
            matches(d.exact===undefined?d.ideal:d.exact)))return null;
        const unsupported=[];
        // The paired stream is an AudioContext track, not an OS hardware
        // endpoint. Never promise a constraint it cannot honor.
        for(const k of Object.keys(a)){
            if(k==="deviceId")continue;
            const v=a[k];
            if(k==="advanced"&&v&&v.length)unsupported.push(k);
            else if(v&&typeof v==="object"&&
                (v.exact!==undefined||v.min!==undefined||v.max!==undefined))unsupported.push(k);
        }
        return unsupported;
    }
    function installAdapter(s){
        if(!discordTarget()||typeof window.RTCPeerConnection!=="function"||
            !navigator.mediaDevices||
            typeof navigator.mediaDevices.getUserMedia!=="function")throw Error("Native media unavailable");
        const raw=page.navigator.mediaDevices,name="getUserMedia";
        if(!raw||Object.getOwnPropertyDescriptor(raw,name))throw Error("Page media adapter already present");
        const native=raw[name], list=raw.enumerateDevices;
        if(typeof list!=="function"||Object.getOwnPropertyDescriptor(raw,"enumerateDevices"))
            throw Error("Device list unavailable");
        const reflect=value=>window.wrappedJSObject?cloneInto(value,page):value;
        function enumerate(){
            const result=window.wrappedJSObject ? window.MediaDevices.prototype.enumerateDevices.call(navigator.mediaDevices) : Reflect.apply(list,raw,arguments);
            return new window.Promise((resolve,reject)=>result.then(devices=>{
                try{
                    if(current(s)&&!Array.prototype.some.call(devices,item=>item.deviceId===s.deviceId)){
                        const info={kind:"audioinput",deviceId:s.deviceId,groupId:"",label:s.label};
                        const item=reflect(info);
                        const json=()=>reflect(info);
                        Object.defineProperty(item,"toJSON",{value:window.wrappedJSObject?exportFunction(json,page):json});
                        Array.prototype.push.call(devices,item);
                    }
                    resolve(devices);
                }catch(_){resolve(devices);}
            },reject));
        }
        function routed(constraints){
            // A saved reference cannot extend a revoked lease or expose audio
            // on a subsequent document. Normal browser behavior resumes.
            if(!current(s))return Reflect.apply(native,raw,arguments);
            const mode=namedAudio(s,constraints);
            if(mode===null)return Reflect.apply(native,raw,arguments);
            if(mode.length)return new window.Promise((_,reject)=>reject(new window.DOMException(
                "Paired input does not support mandatory constraint "+mode[0],"OverconstrainedError")));
            return call(s);
        }
        s.media=raw;
        s.adapterFn=window.wrappedJSObject?exportFunction(routed,page):routed;
        Object.defineProperty(raw,name,{value:s.adapterFn,configurable:true,writable:true,enumerable:false});
        // Save the same page-reflected wrapper that later reads will return
        // (Gecko's exportFunction result can be a distinct compartment wrapper).
        s.adapterFn=raw[name];
        const enumFn=window.wrappedJSObject?exportFunction(enumerate,page):enumerate;
        Object.defineProperty(raw,"enumerateDevices",{value:enumFn,configurable:true,writable:true});
        s.enumFn=raw.enumerateDevices;
        navigator.mediaDevices.dispatchEvent(new Event("devicechange"));
    }
    function offer(msg,post){
        if(session||!validHome()||!lease(msg.sid)||msg.url!==location.href||typeof post!=="function")return false;
        if(msg.adapter!==undefined&&msg.adapter!=="discord-named")return false;
        // Do not overwrite sites' own functions/properties.
        try{if(NAME in page)return false;}catch(_){return false;}
        const s={sid:msg.sid,url:msg.url,post,offered:performance.now(),requested:false,accepted:false,
            live:false,last:-1,heard:0,started:0,next:0,sources:new Set(),clones:new Set()};
        session=s;
        try{
            if(msg.adapter==="discord-named"){
                s.deviceId="kannova-"+Array.from(crypto.getRandomValues(new Uint32Array(4)),n=>n.toString(16).padStart(8,"0")).join("");
                s.label=(String(msg.label||"Phone").replace(/[^a-zA-Z0-9 ._()-]/g,"").slice(0,40).trim()||"Phone")+" (Kannova)";
                installAdapter(s);
            }else if(window.wrappedJSObject){
                if(typeof exportFunction!=="function"||typeof cloneInto!=="function")throw Error("Isolation unavailable");
                exportFunction(()=>call(s),page,{defineAs:NAME});
                s.fn=page[NAME];
            }else {s.fn=()=>call(s);Object.defineProperty(page,NAME,{value:s.fn,configurable:true});}
        }catch(_){stop();return false;}
        s.timer=setInterval(()=>{
            const now=performance.now();
            for(const stream of s.clones)if(!stream.getAudioTracks().some(t=>t.readyState==="live"))s.clones.delete(stream);
            if(!current(s)||s.accepted&&!s.clones.size||
               !s.live&&now-s.offered>=OFFER||
               s.live&&(now-s.started>=LIVE||now-s.heard>=STALE))stop();
        },250);
        return true;
    }
    function receive(msg,post){
        if(!msg||msg.url!==location.href||!lease(msg.sid))return false;
        if(msg.voice399==="offer")return offer(msg,post);
        const s=session;
        if(!s||s.sid!==msg.sid||s.url!==msg.url)return false;
        if(msg.voice399==="stop"){stop(false);return true;}
        if(!current(s)||!s.accepted){stop();return false;}
        if(msg.voice399==="start"&&!s.live){
            s.live=true;s.started=s.heard=performance.now();return true;
        }
        if(msg.voice399!=="pcm"||!s.live||!Number.isInteger(msg.seq)||msg.seq<=s.last||msg.seq<0||msg.seq>=15000||
            typeof msg.pcm!=="string"||msg.pcm.length!==1708||s.ctx.state!=="running")return false;
        let bytes;
        try{bytes=atob(msg.pcm);if(bytes.length!==1280||btoa(bytes)!==msg.pcm)return false;}catch(_){return false;}
        const now=s.ctx.currentTime;
        s.last=msg.seq;s.heard=performance.now();
        // Never accumulate more than 160ms of audio or four scheduled frames.
        if(s.sources.size>=4||s.next-now>.12)return false;
        try{
            const buffer=s.ctx.createBuffer(1,640,16000),data=buffer.getChannelData(0);
            for(let n=0;n<640;n++){
                let x=bytes.charCodeAt(2*n)|bytes.charCodeAt(2*n+1)<<8;
                if(x>=32768)x-=65536;
                data[n]=x/32768;
            }
            const src=s.ctx.createBufferSource();src.buffer=buffer;src.connect(s.destination);
            s.sources.add(src);
            src.onended=()=>{s.sources.delete(src);try{src.disconnect();}catch(_){}};
            const when=Math.max(now+.02,s.next);src.start(when);s.next=when+.04;
            return true;
        }catch(_){stop();return false;}
    }
    window.addEventListener("pagehide",()=>stop(),{capture:true});
    document.addEventListener("visibilitychange",()=>{if(document.hidden)stop();});
    // Only extension code receives/forwards these messages. The page-level
    // granted function cannot read lease tokens, inject PCM, or request a capture.
    globalThis.KannovaVoiceSource399=Object.freeze({receive,stop});
})();
