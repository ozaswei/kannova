"""Lab-only. Bind to loopback. Exercise native popup handling using ordinary browser clicks."""
import http.server,ssl,sys
class Owned(http.server.BaseHTTPRequestHandler):
 def do_GET(self):
  if self.path != '/page':
   self.send_error(404);return
  html=b'<!doctype html><title>Kannova popup check</title><meta name="viewport" content="width=device-width"><a href="https://example.com/fixture" target="_blank" rel="noopener" style="display:block;position:fixed;inset:0;background:#393356;color:white;text-align:center">Open an external lab link in a new window</a>'
  self.send_response(200)
  self.send_header('Content-Type','text/html;charset=utf-8')
  self.send_header('Cache-Control','no-store')
  self.send_header('Content-Length',str(len(html)))
  self.end_headers()
  self.wfile.write(html)
server=http.server.ThreadingHTTPServer(('127.0.0.1',18449),Owned)
ctx=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
ctx.load_cert_chain(*sys.argv[1:3])
server.socket=ctx.wrap_socket(server.socket,server_side=True)
server.serve_forever()
