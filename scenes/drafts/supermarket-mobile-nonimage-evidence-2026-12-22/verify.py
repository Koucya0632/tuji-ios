from pathlib import Path
import hashlib, json, sys

P = Path(__file__).resolve().parent
PIN = 'c21b9b554a5d7a6c7b9a09824a9dc6a4437879e66d713642148262b762b32d87'

def need(condition, message):
    if not condition:
        raise ValueError(message)

try:
    raw = (P / 'mapping.json').read_bytes()
    need(hashlib.sha256(raw).hexdigest() == PIN, 'mapping hash mismatch')
    data = json.loads(raw)
    rows = data['rows']
    need(len(rows) == 88, 'expected 88 rows')
    ids = {r['decision_id'] for r in rows}
    need(len(ids) == 44, 'expected 44 decision IDs')
    need(len({(r['decision_id'], r['phase']) for r in rows}) == 88, 'duplicate mapping')
    need(all({r['phase'] for r in rows if r['decision_id'] == i} == {'before', 'after'} for i in ids), 'missing phase')
    need(len({r['image_sha256'] for r in rows}) == 88, 'duplicate image hash')
    need(all(len(r['image_sha256']) == 64 and all(c in '0123456789abcdef' for c in r['image_sha256']) and isinstance(r['bytes'], int) and r['bytes'] > 0 for r in rows), 'invalid image reference')
    print('OK: derived non-image mapping integrity only; images and source originals not verified')
except (OSError, ValueError, KeyError, TypeError) as e:
    print('FAIL:', e, file=sys.stderr)
    sys.exit(1)
