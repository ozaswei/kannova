#!/usr/bin/env python3
"""Exercise the named phone input and release across Firefox content script
compartments. Uses a local HTTPS fixture, a temporary Firefox profile,
mock output and a silent frame. No real microphone or external service.
Requires Firefox, geckodriver, OpenSSL and NSS certutil.
"""
import argparse, base64, hashlib, http.server, json, pathlib, secrets, socket, ssl
import subprocess, tempfile, threading, time, urllib.request, zipfile

HTML="""<!doctype html><button id="accept">Choose phone</button><script>
window.result={events:[]};window.addEventListener("message",ev=>{if(ev.data?.phase)result.events.push(ev.data.phase)});
window.original=MediaDevices.prototype.enumerateDevices;
document.querySelector("button").onclick=async()=>{
 try{
 const list=await navigator.mediaDevices.enumerateDevices();
 result.list=list.map(v=>v.label);
 const chosen=list.find(v=>v.label==="Test phone (Kannova)");
 window.stream=await navigator.mediaDevices.getUserMedia({audio:{deviceId:{exact:chosen.deviceId}}});
 result.state=stream.getAudioTracks()[0].readyState;
 setTimeout(()=>{result.pageClean=navigator.mediaDevices.enumerateDevices===original&&!navigator.mediaDevices.hasOwnProperty("getUserMedia")},1100);
 }catch(e){result.err=String(e)+e.stack}
}
</script>"""
def free_port():
    with socket.socket() as s:
        s.bind(('127.0.0.1',0));return s.getsockname()[1]
def shell(*cmd):
    subprocess.run(cmd,check=True,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
def wait_for(f,seconds,reason):
    stop=time.monotonic()+seconds
    last=None
    while time.monotonic()<stop:
        try:
            last=f()
            if last:return last
        except Exception as e:last=str(e)
        time.sleep(.15)
    raise RuntimeError(f'{reason}; last={last}')
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--firefox',required=True,type=pathlib.Path)
    p.add_argument('--driver',required=True,type=pathlib.Path)
    p.add_argument('--asset',required=True,type=pathlib.Path)
    p.add_argument('--report',required=True,type=pathlib.Path)
    a=p.parse_args()
    firefox,driver,asset=map(pathlib.Path.resolve,(a.firefox,a.driver,a.asset))
    sha=hashlib.sha256(asset.read_bytes()).hexdigest()
    report={'asset_sha256':sha,'scope':'Real desktop Gecko WebExtension source / synthetic native message substitute; not Android capture, Discord call, or native GeckoView bridge','passed':False}
    with tempfile.TemporaryDirectory(prefix='kannova-voice-gecko-') as tmp:
        d=pathlib.Path(tmp);profile=d/'profile';profile.mkdir()
        ca=d/'ca.crt';cak=d/'ca.key';cert=d/'leaf.crt';key=d/'leaf.key';csr=d/'leaf.csr';ext=d/'ext'
        shell('openssl','req','-x509','-newkey','rsa:2048','-nodes','-keyout',str(cak),'-out',str(ca),'-days','1','-subj','/CN=Kannova isolated desktop QA CA','-addext','basicConstraints=critical,CA:TRUE','-addext','keyUsage=critical,keyCertSign,cRLSign')
        shell('openssl','req','-new','-newkey','rsa:2048','-nodes','-keyout',str(key),'-out',str(csr),'-subj','/CN=127.0.0.1')
        ext.write_text('basicConstraints=critical,CA:FALSE\nkeyUsage=critical,digitalSignature,keyEncipherment\nextendedKeyUsage=serverAuth\nsubjectAltName=IP:127.0.0.1\n')
        shell('openssl','x509','-req','-in',str(csr),'-CA',str(ca),'-CAkey',str(cak),'-CAcreateserial','-out',str(cert),'-days','1','-extfile',str(ext))
        shell('certutil','-N','-d','sql:'+str(profile),'--empty-password')
        shell('certutil','-A','-d','sql:'+str(profile),'-n','Kannova temporary owned fixture CA','-t','C,,','-i',str(ca))
        class Handler(http.server.BaseHTTPRequestHandler):
            def log_message(self,*args):pass
            def do_GET(self):
                if self.path!='/channels/@me/123' and self.path!='/owned.html':
                    self.send_error(404);return
                self.send_response(200);self.send_header('Content-Type','text/html; charset=utf-8');self.end_headers()
                self.wfile.write(HTML.encode())
        server=http.server.ThreadingHTTPServer(('127.0.0.1',0),Handler)
        context=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER);context.load_cert_chain(cert,key)
        server.socket=context.wrap_socket(server.socket,server_side=True)
        threading.Thread(target=server.serve_forever,daemon=True).start()
        origin=f'https://127.0.0.1:{server.server_port}'
        url=origin+'/channels/@me/123'
        report['adapter_mode']='owned origin gate substituted'
        js=asset.read_text()
        assert js.count('location.origin==="https://discord.com"')==1
        js=js.replace('location.origin==="https://discord.com"','location.origin==='+json.dumps(origin))
        report['fixture_asset_sha256']=hashlib.sha256(js.encode()).hexdigest()
        sid=base64.urlsafe_b64encode(secrets.token_bytes(16)).decode().rstrip('=')
        # Exact production JS followed by a test-only message source. No production bridge or Android native transport simulated as passed.
        qa_js=r"""
        const send=(kind,extra={})=>KannovaVoiceSource399.receive({voice399:kind,url:location.href,sid:SID,...extra},m=>{
            window.postMessage({phase:m.voice399},location.origin);
            if(m.voice399==="accepted")setTimeout(()=>{
                send("start");send("pcm",{seq:0,pcm:btoa(String.fromCharCode(...new Uint8Array(1280)))});
                setTimeout(()=>send("stop"),700);
            },10);
        });
        const ok=send("offer",{adapter:"discord-named",label:"Test phone"});
        window.postMessage({phase:ok?"offered":"error"},location.origin);
        """.replace('SID',json.dumps(sid))
        xpi=d/'test-source.xpi'
        manifest={'manifest_version':2,'name':'Kannova isolated voice source QA','version':'1.0','browser_specific_settings':{'gecko':{'id':'qa-voice-source@kannova.local'}},'content_scripts':[{'matches':['https://127.0.0.1/*'],'js':['voice-source.js','qa-source.js'],'run_at':'document_idle'}]}
        with zipfile.ZipFile(xpi,'w') as z:
            z.writestr('manifest.json',json.dumps(manifest));z.writestr('voice-source.js',js);z.writestr('qa-source.js',qa_js)
        port=free_port();base=f'http://127.0.0.1:{port}'
        opener=urllib.request.build_opener(urllib.request.ProxyHandler({}))
        def webdriver(method,path,payload=None):
            data=None if payload is None else json.dumps(payload).encode()
            req=urllib.request.Request(base+path,data=data,headers={'Content-Type':'application/json'},method=method)
            with opener.open(req,timeout=60) as resp:
                result=json.load(resp)
            val=result.get('value')
            if isinstance(val,dict) and isinstance(val.get('error'),str) and 'stacktrace' in val and 'message' in val:raise RuntimeError(result)
            return val
        driver_log=d/'driver.log';session=None
        with driver_log.open('wb') as out:
            proc=subprocess.Popen([str(driver),'--port',str(port)],stdout=out,stderr=out)
            try:
                wait_for(lambda:webdriver('GET','/status').get('ready'),20,'driver not ready')
                caps={'capabilities':{'alwaysMatch':{'browserName':'firefox','acceptInsecureCerts':False,'moz:firefoxOptions':{'binary':str(firefox),'args':['-headless','-profile',str(profile)],'prefs':{'media.peerconnection.enabled':True,'media.peerconnection.ice.loopback':True,'media.peerconnection.ice.default_address_only':False,'media.cubeb.force_mock_context':True,'media.autoplay.default':0,'browser.shell.checkDefaultBrowser':False}}}}}
                session=webdriver('POST','/session',caps)['sessionId'];root='/session/'+session
                def script(s,args=[]):return webdriver('POST',root+'/execute/sync',{'script':s,'args':args})
                # Temporary unsigned install is solely for our own QA extension. No genuine XPI is altered.
                webdriver('POST',root+'/moz/addon/install',{'path':str(xpi),'temporary':True})
                webdriver('POST',root+'/url',{'url':url})
                wait_for(lambda:script("return result.events.includes('offered')"),8,"not offered")
                el=webdriver('POST',root+'/element',{'using':'css selector','value':'#accept'})
                webdriver('POST',root+'/element/'+next(iter(el.values()))+'/click',{})
                wait_for(lambda:script("return result.pageClean || result.err"),8,"stream failed or native devices not restored")
                report["result"]=script("return result")
                report["cleanup"]=script("return window.stream?.getAudioTracks()[0]?.readyState==='ended'&&result.pageClean&&navigator.mediaDevices.enumerateDevices===MediaDevices.prototype.enumerateDevices")
                report["passed"]=bool(report["cleanup"] and report["result"].get("state")=="live" and "accepted" in report["result"]["events"])
            except Exception as e:
                report['error']=str(e)
                if session:
                    try:report['result']=webdriver('POST','/session/'+session+'/execute/sync',{'script':'return window.result || null','args':[]})
                    except Exception:pass
            finally:
                if session:
                    try:webdriver('DELETE','/session/'+session)
                    except Exception:pass
                proc.terminate()
                try:proc.wait(10)
                except subprocess.TimeoutExpired:proc.kill()
                server.shutdown()
    a.report.parent.mkdir(parents=True,exist_ok=True)
    a.report.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
    return 0 if report['passed'] else 1
if __name__=='__main__':raise SystemExit(main())
