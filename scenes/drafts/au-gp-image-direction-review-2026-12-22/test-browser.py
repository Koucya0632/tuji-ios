#!/usr/bin/env python3
"""Real headless Chrome, isolated profile and local ephemeral server; no real user data."""
import functools, http.server, json, pathlib, subprocess, tempfile, threading, time, urllib.request
import websocket
ROOT=pathlib.Path(__file__).resolve().parent
class Quiet(http.server.SimpleHTTPRequestHandler):
    def log_message(self,*args): pass
server=http.server.ThreadingHTTPServer(('127.0.0.1',0),functools.partial(Quiet,directory=str(ROOT)))
thread=threading.Thread(target=server.serve_forever,daemon=True);thread.start()
chrome='/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
with tempfile.TemporaryDirectory(prefix='tuji-gp-browser-') as profile:
    proc=subprocess.Popen([chrome,'--headless=new','--disable-gpu','--disable-background-networking','--no-first-run','--remote-debugging-port=0','--remote-allow-origins=*','--user-data-dir='+profile,f'http://127.0.0.1:{server.server_port}/'],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
    try:
        portfile=pathlib.Path(profile)/'DevToolsActivePort'
        for _ in range(150):
            if portfile.exists(): break
            time.sleep(.1)
        port=int(portfile.read_text().splitlines()[0])
        time.sleep(1)
        pages=json.load(urllib.request.urlopen(f'http://127.0.0.1:{port}/json'))
        page=next(x for x in pages if x['type']=='page')
        ws=websocket.create_connection(page['webSocketDebuggerUrl'],timeout=15)
        def evaluate(expression):
            ws.send(json.dumps({'id':1,'method':'Runtime.evaluate','params':{'expression':expression,'returnByValue':True,'awaitPromise':True}}))
            while True:
                data=json.loads(ws.recv())
                if data.get('id')==1:
                    if 'exceptionDetails' in data['result']:raise RuntimeError(data['result']['exceptionDetails'])
                    return data['result']['result'].get('value')
        outcome=evaluate('''(async()=>{
          const pause=ms=>new Promise(r=>setTimeout(r,ms));
          for(let i=0;i<100&&!(document.querySelector('#integrity')?.textContent||'').includes('已核對');i++)await pause(50);
          if(!document.querySelector('#integrity').textContent.includes('已核對'))throw Error('source');
          let blobs=[];URL.createObjectURL=b=>(blobs.push(b),'blob:test');URL.revokeObjectURL=()=>{};HTMLAnchorElement.prototype.click=function(){};
          const pick=(id,v)=>{const x=document.querySelector(`input[name="${id}"][value="${v}"]`);x.checked=true;x.dispatchEvent(new Event('input',{bubbles:true}));};
          pick('first-medical-visit','direction');document.querySelector('#export').click();await pause(100);if(blobs.length)throw Error('empty direction exported');
          document.querySelector('[data-export="new-patient-form"]').click();await pause(100);if(blobs.length!==1)throw Error('partial');
          let partial=JSON.parse(await blobs[0].text());if(partial.items.length!==1||partial.items[0].decision!=='pending'||partial.storage_state!=='unsaved_draft')throw Error('partial contents');
          const n=document.querySelector('#note-first-medical-visit');n.value='新方向';n.dispatchEvent(new Event('input',{bubbles:true}));pick('sit-and-wait','blind-test-v2');document.querySelector('[data-save="first-medical-visit"]').click();await pause(100);let saved=JSON.parse(localStorage.getItem('tuji-au-gp-image-direction-v1-2026-12-22'));if(saved.items[0].note!=='新方向'||saved.items[2].decision!=='pending'||!document.querySelector('#status').textContent.includes('其他詞'))throw Error('partial save');document.querySelector('#save').click();await pause(100);
          document.querySelector('#export').click();await pause(100);let all=JSON.parse(await blobs[1].text());if(all.items.length!==3||all.items[0].note!=='新方向'||all.items[2].decision!=='blind-test-v2'||all.storage_state!=='saved')throw Error('save/export');
          return 'OK: Chrome verified six image hashes, partial export, validation, save and full export';
        })()''')
        print(outcome); ws.close()
    finally:
        proc.terminate()
        try:proc.wait(timeout=10)
        except subprocess.TimeoutExpired:proc.kill();proc.wait()
server.shutdown();server.server_close()
