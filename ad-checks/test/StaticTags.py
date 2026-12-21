"""Review initial public HTML tags only. Sends nothing to the referenced script URLs."""
from bs4 import BeautifulSoup
from concurrent.futures import ThreadPoolExecutor
import json,sys,subprocess,urllib.parse,pathlib
def collect(row):
 name,url=row.split('\t')
 p=subprocess.run(['curl','-sS','--proto','=https','--proto-redir','=https','-L','--max-time','15','--max-redirs','4','--max-filesize','5000000','-w','\n%{http_code} %{url_effective}',url],capture_output=True)
 if p.returncode:return []
 body,sep,desc=p.stdout.rpartition(b'\n')
 if not desc.startswith(b'200 '):return []
 final=desc.decode()[4:]
 doc=BeautifulSoup(body,'html.parser')
 items=[]
 for el in doc.select('script[src],iframe[src]'):
  link=urllib.parse.urljoin(final,el['src'])
  try:u=urllib.parse.urlsplit(link)
  except ValueError:continue
  if u.scheme!='https' or not u.hostname or u.username or u.password or len(link)>8192:continue
  items.append(dict(name=name,originURL=final,url=link,host=u.hostname,type='script' if el.name=='script' else 'sub_frame'))
 return items
with ThreadPoolExecutor(3) as pool:
 for items in pool.map(collect,(pathlib.Path(sys.argv[1])/'sites.tsv').read_text().splitlines()):
  for row in items:print(json.dumps(row))
