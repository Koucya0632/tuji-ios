import pathlib,hashlib,json,subprocess
D=pathlib.Path(__file__).resolve().parent;P=D.parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(x,m):
 if not x:raise ValueError(m)
need(H(D/'manifest.json')=='89de7bc798f2942f50d9784d793fa70f20cabd3aca06061e705ddbd888304ba4','manifest')
need(H(P/'scene-working.json')=='3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6','scene')
need(H(P/'accepted-question-review-original.json')=='75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f','receipt')
need(H(P/'review-sidecar.json')=='57fec6ce50d44ecc06a6a0d5fdc1a42ff2f5eebff7774223513562308da7f4b9','sidecar');scene=json.loads((P/'scene-working.json').read_text());side=json.loads((P/'review-sidecar.json').read_text());receipt=json.loads((P/'accepted-question-review-original.json').read_text());q=next(q for q in scene['questions'] if q['id']=='station-transfer.direction');ref=next(x for x in side['questions'] if x['id']==q['id']);need(ref['receipt'] in receipt['entries'] and ref['receipt']['status']=='可採用','receipt binding');need([x['text'] for x in q['phrasings']]==ref['review_text']['三種問法'],'accepted text')
m=json.loads((D/'manifest.json').read_text());need(m['voice']=='ja-JP-Chirp3-HD-Kore' and m['ambience']=='none' and m['source_sha256']==H(P/'scene-working.json'),'request');rows=m['records'];need(len(rows)==2,'count')
for i,(record,duration) in enumerate(zip(rows,(3.504,3.024))):
 f=D/record['file'];need(record['text']==q['phrasings'][i+1]['text'] and record['requested_speaking_rate']==(1 if i==0 else 1.25) and f.stat().st_size==record['bytes'] and H(f)==record['sha256'],'candidate')
 info=json.loads(subprocess.run(['ffprobe','-v','error','-show_entries','format=format_name,duration','-of','json',str(f)],capture_output=True,text=True,check=True).stdout)['format'];need(info['format_name']=='mp3' and abs(float(info['duration'])-duration)<0.001,'container or duration')
fixed=json.loads((P/'transfer-reveal-only-candidate-2026-12-22/fixed.json').read_text());need(H(P/'transfer-reveal-only-candidate-2026-12-22/fixed.json')=='c5481de77f1a7e151d4007a3723281a77da65979fe1fdce111035d18c8ebf5b8','audio inventory');need({f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()}==fixed['audio'],'original audio set')
print('receipt text, source, returned bytes, MP3 duration and 29 unchanged originals verified; no playback')
