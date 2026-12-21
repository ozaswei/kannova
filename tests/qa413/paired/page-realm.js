/* Test only. Actual owned HTTPS page paired stream from synthetic controller PCM. No hardware microphone or external RTC. */
function rtcPaired(onDone){
 const mode="plain";
 const marker=document.getElementById('marker');
 if(document.title!=='Kannova Owned TLS Fixture'||marker?.textContent!=='QA-owned fixture only'||!isSecureContext)return false;
const id='qa-paired-button';
 if(document.getElementById(id))return false;
 const output=document.createElement('pre');output.id='qa-paired-result';output.textContent='pending';document.body.appendChild(output);
 const btn=document.createElement('button');btn.id=id;btn.textContent='Request approved paired synthetic audio and test local peers';
 Object.assign(btn.style,{position:'fixed',top:'50%',left:'50%',transform:'translate(-50%,-50%)',width:'76vw',height:'28vh',zIndex:'2147483647',background:'#514ac2',color:'#fff',border:'2px solid #fff',fontSize:'22px'});
 const result={stage:'waiting',status:'pending',mode,activation:false,pageRealm:window.qa410PageScript===true,api:{rtc:typeof RTCPeerConnection==='function',audio:typeof AudioContext==='function',gum:typeof navigator.mediaDevices?.getUserMedia==='function',scriptTransform:typeof RTCRtpScriptTransform==='function',senderTransform:typeof RTCRtpSender!=='undefined'&&'transform'in RTCRtpSender.prototype,receiverTransform:typeof RTCRtpReceiver!=='undefined'&&'transform'in RTCRtpReceiver.prototype,worker:typeof Worker==='function',crypto:!!crypto.subtle,wasm:typeof WebAssembly==='object'},candidatesA:0,candidatesB:0,packets:0,samples:0,connected:false,opus:false,live:false,peak:null,transformedA:0,transformedB:0,cleanup:false};
 const show=()=>{output.textContent=JSON.stringify(result)};
 const sleep=ms=>new Promise(r=>setTimeout(r,ms));
 const bounded=(p,ms,stage)=>{result.stage=stage;return new Promise((resolve,reject)=>{const t=setTimeout(()=>reject(new Error(stage+' timed out')),ms);Promise.resolve(p).then(v=>{clearTimeout(t);resolve(v)},e=>{clearTimeout(t);reject(e)})})};
 let a,b,ctx,paired,track,analyser,wa,wb,url,audio,run=false;
 const workerScript=`let count=0;self.onrtctransform=e=>{const t=e.transformer;t.readable.pipeThrough(new TransformStream({transform(frame,c){if(++count<=5||count%16===0)self.postMessage(count);c.enqueue(frame)}})).pipeTo(t.writable).catch(()=>{});};`;
 btn.addEventListener('click',async e=>{
  if(!e.isTrusted||!navigator.userActivation?.isActive||run)return;
  run=true;result.activation=true;btn.remove();show();
  try {
   if(!result.api.rtc||!result.api.audio)throw new Error('WebRTC or WebAudio API unavailable');
   ctx=new AudioContext();
   // START both calls synchronously in this real externally authored trusted click.
   const started=ctx.resume(), request=window.kannovaRequestPairedMicrophone();
   request.then(s=>{if(!run)s.getTracks().forEach(t=>t.stop())},()=>{});
   await bounded(started,10000,'resume local peer AudioContext from trusted click');
   paired=await bounded(request,10000,'receive genuine approved paired stream');result.stream=paired instanceof MediaStream&&paired.getAudioTracks().length===1&&paired.getAudioTracks()[0].readyState==='live';
   if(!result.stream)throw Error('paired response is not a genuine live MediaStream in page realm');
   if(ctx.state!=='running')throw Error('audio context not running');
   result.audioState=ctx.state;result.stage='construct peers';
   const config={iceServers:[]};a=new RTCPeerConnection(config);b=new RTCPeerConnection(config);
   const qa=[],qb=[];
   a.onicecandidate=e=>{if(e.candidate){result.candidatesA++;if(b.remoteDescription)b.addIceCandidate(e.candidate).catch(()=>result.addCandidateErrors=(result.addCandidateErrors||0)+1);else qa.push(e.candidate)}};
   b.onicecandidate=e=>{if(e.candidate){result.candidatesB++;if(a.remoteDescription)a.addIceCandidate(e.candidate).catch(()=>result.addCandidateErrors=(result.addCandidateErrors||0)+1);else qb.push(e.candidate)}};
   b.ontrack=e=>{
    try {
     track=e.track;let stream=new MediaStream([track]);audio=document.createElement('audio');audio.autoplay=true;audio.volume=0;audio.srcObject=stream;document.body.append(audio);audio.play().catch(()=>{});
     let incoming=ctx.createMediaStreamSource(stream);analyser=ctx.createAnalyser();analyser.fftSize=4096;analyser.smoothingTimeConstant=0;
     let quiet=ctx.createGain();quiet.gain.value=0;incoming.connect(analyser).connect(quiet).connect(ctx.destination);
     if(wb)e.receiver.transform=new RTCRtpScriptTransform(wb);
    }catch(x){result.receiverSetupError=x.name+': '+x.message}
   };
   const sender=a.addTrack(paired.getAudioTracks()[0],paired);
   if(mode==='encoded'&&result.api.scriptTransform&&result.api.senderTransform&&result.api.receiverTransform&&result.api.worker){
    try{
     url=URL.createObjectURL(new Blob([workerScript],{type:'text/javascript'}));wa=new Worker(url);wb=new Worker(url);
     wa.onmessage=e=>{if(Number.isInteger(e.data))result.transformedA=Math.max(result.transformedA,e.data)};
     wb.onmessage=e=>{if(Number.isInteger(e.data))result.transformedB=Math.max(result.transformedB,e.data)};
     sender.transform=new RTCRtpScriptTransform(wa);
    }catch(x){result.transformSetupError=x.name+': '+x.message}
   }
   const offer=await bounded(a.createOffer(),10000,'offer');await bounded(a.setLocalDescription(offer),10000,'offer local description');
   await bounded(b.setRemoteDescription(offer),10000,'offer remote description');
   for(const c of qa)await b.addIceCandidate(c).catch(()=>{});qa.length=0;
   const answer=await bounded(b.createAnswer(),10000,'answer');await bounded(b.setLocalDescription(answer),10000,'answer local description');await bounded(a.setRemoteDescription(answer),10000,'answer remote description');
   for(const c of qb)await a.addIceCandidate(c).catch(()=>{});qb.length=0;
   result.opus=/opus\/48000/i.test(offer.sdp)&&/opus\/48000/i.test(answer.sdp);result.stage='await real RTP and transformed frames';
   for(let i=0;i<60;i++){
    await sleep(250);
    result.connected=a.connectionState==='connected'&&b.connectionState==='connected';result.peerA=a.connectionState;result.peerB=b.connectionState;result.iceA=a.iceConnectionState;result.iceB=b.iceConnectionState;result.live=track?.readyState==='live';
    const stats=await bounded(b.getStats(),12500,'inbound RTP report');result.stage='read inbound RTP counters';
    stats.forEach(s=>{if(s.type==='inbound-rtp'&&(s.kind==='audio'||s.mediaType==='audio')){result.packets=Math.max(result.packets,s.packetsReceived||0);result.samples=Math.max(result.samples,s.totalSamplesReceived||0)}});
    result.connected=a.connectionState==='connected'&&b.connectionState==='connected';result.peerA=a.connectionState;result.peerB=b.connectionState;result.iceA=a.iceConnectionState;result.iceB=b.iceConnectionState;result.live=track?.readyState==='live';
    if(analyser&&result.packets>=25){const bins=new Float32Array(analyser.frequencyBinCount);analyser.getFloatFrequencyData(bins);let ix=0;for(let j=1;j<bins.length;j++)if(bins[j]>bins[ix])ix=j;const db=bins[ix];if(Number.isFinite(db))result.peak={hz:ix*ctx.sampleRate/analyser.fftSize,db:Math.round(db)}}
    if(result.connected&&result.packets>=70&&result.live&&result.peak&&Math.abs(result.peak.hz-440)<=20&&result.peak.db>-60&&(mode==='plain'||(result.transformedA>0&&result.transformedB>0)))break;
   }
   result.status='complete';
  }catch(err){result.status='error';result.errorStage=result.stage;result.error=String(err.name)+': '+String(err.message).slice(0,160)}
  finally {
   run=false;paired?.getTracks().forEach(t=>t.stop());track?.stop();if(audio){audio.pause();audio.srcObject=null;audio.remove()}
   try{a?.close()}catch(_){}try{b?.close()}catch(_){}try{wa?.terminate()}catch(_){}try{wb?.terminate()}catch(_){}if(url)URL.revokeObjectURL(url);
   const finalStage=result.stage;try{if(ctx)await bounded(ctx.close(),5000,'close AudioContext')}catch(_){}result.stage=finalStage;
   result.cleanup=(!a||a.connectionState==='closed')&&(!b||b.connectionState==='closed')&&(!ctx||ctx.state==='closed')&&(!paired||paired.getTracks().every(t=>t.readyState==='ended'));
   show();onDone();
  }
 },{once:true});
 document.body.append(btn);
 return true;
}

window.qa410PageScript=document.currentScript?.src===location.origin+'/page.js';
document.documentElement.setAttribute('data-qa-page-script',window.qa410PageScript?'external-owned':'invalid');
if(window.qa410PageScript&&document.title==='Kannova Owned TLS Fixture'&&document.getElementById('marker')?.textContent==='QA-owned fixture only'&&isSecureContext){
 const ready=document.createElement('pre');ready.id='qa-paired';ready.textContent='waiting for local approved offer';document.body.append(ready);
 const timer=setInterval(()=>{
   if(typeof window.kannovaRequestPairedMicrophone==='function'){
     clearInterval(timer);ready.textContent='ready';rtcPaired(()=>{ready.textContent='done'});
   }
 },100);setTimeout(()=>clearInterval(timer),120000);
}
