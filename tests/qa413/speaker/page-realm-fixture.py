#!/usr/bin/env python3
"""QA-only, isolated HTTPS loopback server. Reuses only the existing disposable QA CA's correctly named leaf.
No external network, third-party accounts, production trust or browser content modification."""
import argparse, pathlib, ssl, http.server, hashlib, json, sys
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--cert-dir',required=True,type=pathlib.Path)
p.add_argument('--port',type=int,default=18447)
a=p.parse_args()
here=pathlib.Path(__file__).resolve().parent
script=(here/'page-realm.js').read_bytes()
html=b'<!doctype html><html><head><meta charset="utf-8"><title>Kannova Owned TLS Fixture</title></head><body><h1 id="marker">QA-owned fixture only</h1><p>Owned standard page realm audio qualification. Generated tone only, local consent tests, no external calls.</p><script src="/page.js"></script></body></html>'
class Handler(http.server.BaseHTTPRequestHandler):
    def log_message(self,*_):pass
    def do_GET(self):
        if self.path=='/':body,ctype=html,'text/html'
        elif self.path=='/page.js':body,ctype=script,'text/javascript'
        else:self.send_error(404);return
        print(json.dumps({'path':self.path,'sha256':hashlib.sha256(body).hexdigest()}),flush=True)
        self.send_response(200);self.send_header('Content-Type',ctype);self.send_header('Content-Length',str(len(body)));self.send_header('Cache-Control','no-store');self.send_header('X-Content-Type-Options','nosniff');self.end_headers()
        self.wfile.write(body)
s=http.server.ThreadingHTTPServer(('127.0.0.1',a.port),Handler)
ctx=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER);ctx.minimum_version=ssl.TLSVersion.TLSv1_2
ctx.load_cert_chain(a.cert_dir/'valid.crt',a.cert_dir/'valid.key')
s.socket=ctx.wrap_socket(s.socket,server_side=True)
print(json.dumps({'fixture_port':a.port,'script_sha256':hashlib.sha256(script).hexdigest()}),flush=True)
try:s.serve_forever()
except KeyboardInterrupt:pass
finally:s.server_close()
