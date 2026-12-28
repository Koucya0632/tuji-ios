'use strict';
// Isolated storage logic, injected dependencies permit offline race tests.
globalThis.makeReviewStore = function ({ key, page, manifest, ids, storage, locks, read, restore, notify, ready = () => true }) {
  let snapshot = null, blocked = false, dirty = false;
  const valid = v => v && !Array.isArray(v) && typeof v === 'object' &&
    Object.keys(v).sort().join(',') === 'items,manifest,page,schema' && v.schema === 1 && v.page === page &&
    v.manifest === manifest && Array.isArray(v.items) && v.items.length === ids.length &&
    v.items.every((x, i) => x && !Array.isArray(x) && Object.keys(x).sort().join(',') === 'decision,id,note' &&
      x.id === ids[i] && ['pending', 'pass', 'modify', 'later'].includes(x.decision) && typeof x.note === 'string' &&
      (x.decision !== 'modify' || x.note.trim().length > 0));
  const encode = () => JSON.stringify({ schema: 1, page, manifest, items: read() });
  try {
    snapshot = storage.getItem(key);
    if (snapshot !== null) {
      const value = JSON.parse(snapshot);
      if (!valid(value)) throw Error('bad_storage');
      restore(value.items); notify('已還原本頁暫存；通過項目匯出前請重新核對檔案。');
    }
  } catch { blocked = true; notify('暫存損壞或無法讀取；不會覆寫，請下載原始備份。'); }
  return {
    changed() { dirty = true; },
    isDirty() { return dirty; },
    backup() { return storage.getItem(key); },
    async save() {
      if (blocked || !locks?.request) return 'blocked';
      try {
        return await locks.request(key, () => {
          if (storage.getItem(key) !== snapshot) { blocked = true; return 'conflict'; }
          const encoded = encode();
          if (!valid(JSON.parse(encoded)) || !ready()) return 'invalid';
          storage.setItem(key, encoded); snapshot = encoded;
          dirty = encode() !== encoded;
          return dirty ? 'unsaved_draft' : 'saved';
        });
      } catch { blocked = true; return 'storage_error'; }
    },
    async stateForExport() {
      if (blocked || !locks?.request) return 'unsaved_draft';
      try {
        return await locks.request(key, () => {
          if (storage.getItem(key) !== snapshot) { blocked = true; return 'conflict_draft'; }
          return snapshot !== null && !dirty && snapshot === encode() ? 'saved' : 'unsaved_draft';
        });
      } catch { blocked = true; return 'unsaved_draft'; }
    },
  };
};
