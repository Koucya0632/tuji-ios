import pathlib,hashlib,json,zipfile
D=pathlib.Path(__file__).resolve().parent;archive=pathlib.Path('/Users/rex/Downloads/Tokyo Station.zip')
def sha(p):
 h=hashlib.sha256()
 with p.open('rb') as f:
  for b in iter(lambda:f.read(1024*1024),b''):h.update(b)
 return h.hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(sha(D/'inventory.json')=='0ca7d6e4084708d6d57133fdee624eed82b816ebfdf6399327ba254d7c1b78be','inventory')
e=json.loads((D/'inventory.json').read_text());need(archive.stat().st_size==e['archive_bytes'] and sha(archive)==e['archive_sha256'],'archive')
need(sha(D/'metadata.pdf')==e['pdf_sha256'],'pdf')
with zipfile.ZipFile(archive) as z:
 rows=[{'name':i.filename,'bytes':i.file_size,'crc32':format(i.CRC,'08x')} for i in z.infolist()];need(rows==e['entries'] and len(rows)==12 and sum(x['name'].lower().endswith('.wav') for x in rows)==11,'zip list');pdf=next(x['name'] for x in rows if x['name'].lower().endswith('.pdf'));need(z.read(pdf)==(D/'metadata.pdf').read_bytes(),'pdf entry')
print('archive bytes/SHA, 11 WAV metadata entries and exact PDF bytes verified; no WAV extracted or played')
