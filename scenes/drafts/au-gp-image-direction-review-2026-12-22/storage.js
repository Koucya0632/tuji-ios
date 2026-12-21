'use strict';
globalThis.makeReviewStore = function ({key, page, manifest, ids, storage, locks, read, restore, notify}) {
  let snapshot = null, blocked = false, dirty = false, hasRaw = false;
  const validItem = (v, i) => v && !Array.isArray(v) && typeof v === 'object' &&
    Object.keys(v).sort().join(',') === 'decision,id,note' && v.id === ids[i] &&
    ['pending','no-image','later','direction',...(v.id === 'sit-and-wait' ? ['blind-test-v2'] : [])].includes(v.decision) &&
    typeof v.note === 'string' && (v.decision !== 'direction' || v.note.trim().length > 0);
  const valid = v => v && !Array.isArray(v) && typeof v === 'object' &&
    Object.keys(v).sort().join(',') === 'items,manifest,page,schema' && v.schema === 1 && v.page === page &&
    v.manifest === manifest && Array.isArray(v.items) && v.items.length === ids.length && v.items.every(validItem);
  const encode = () => JSON.stringify({schema:1,page,manifest,items:read()});
  try {
    snapshot = storage.getItem(key); hasRaw = snapshot !== null;
    if (hasRaw) { const value = JSON.parse(snapshot); if (!valid(value)) throw Error('bad_storage'); restore(value.items); notify('已還原此頁暫存。'); }
  } catch { blocked = true; notify('暫存損壞或無法讀取；不會覆寫。若仍可讀取，可下載原始備份。'); }
  return {
    validItem,
    changed() { dirty = true; },
    isDirty() { return dirty; },
    hasRaw() { return hasRaw; },
    backup() { return storage.getItem(key); },
    async save() {
      if (blocked || !locks?.request) return 'blocked';
      try { return await locks.request(key, () => {
        if (storage.getItem(key) !== snapshot) { blocked = true; dirty = true; return 'conflict'; }
        const encoded = encode(); if (!valid(JSON.parse(encoded))) return 'invalid';
        storage.setItem(key, encoded); snapshot = encoded; hasRaw = true; dirty = encode() !== encoded;
        return dirty ? 'unsaved_draft' : 'saved';
      }); } catch { blocked = true; dirty = true; return 'storage_error'; }
    },
    async saveItem(id) {
      if (blocked || !locks?.request) return 'blocked';
      try { return await locks.request(key, () => {
        if (storage.getItem(key) !== snapshot) { blocked = true; dirty = true; return 'conflict'; }
        const index = ids.indexOf(id), now = read();
        if (index < 0 || !validItem(now[index], index)) return 'invalid';
        const saved = snapshot === null ? {schema:1,page,manifest,items:ids.map(x=>({id:x,decision:'pending',note:''}))} : JSON.parse(snapshot);
        if (!valid(saved)) { blocked = true; return 'blocked'; }
        saved.items[index] = now[index];
        const encoded = JSON.stringify(saved);
        storage.setItem(key, encoded); snapshot = encoded; hasRaw = true; dirty = encode() !== encoded;
        return dirty ? 'partial_saved' : 'saved';
      }); } catch { blocked = true; dirty = true; return 'storage_error'; }
    },
    async stateForExport() {
      if (blocked || !locks?.request) return 'unsaved_draft';
      try { return await locks.request(key, () => {
        if (storage.getItem(key) !== snapshot) { blocked = true; return 'conflict_draft'; }
        return snapshot !== null && !dirty && snapshot === encode() ? 'saved' : 'unsaved_draft';
      }); } catch { blocked = true; return 'unsaved_draft'; }
    }
  };
};
