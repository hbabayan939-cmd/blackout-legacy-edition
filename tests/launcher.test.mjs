import test from 'node:test';
import assert from 'node:assert/strict';
import { createServer } from 'node:http';
import { launch } from './launch.mjs';
import { defaultPort, serve } from './server.mjs';

test('one browser request after readiness, verified reuse, owner-only shutdown', async () => {
  assert.equal(defaultPort, 5173);
  const opened = [];
  const open = url => opened.push(url);
  const owner = await launch(0, open);
  try {
    const shared = await launch(Number(new URL(owner.url).port), open);
    assert.equal(shared, undefined);
    assert.deepEqual(opened, [owner.url + '/', owner.url + '/']);
    assert.equal((await fetch(owner.url + '/tests/driver.js')).status, 404);
  } finally { await owner.close(); }
  await assert.rejects(fetch(owner.url));
});

test('unrelated listener survives a conflict and is never opened', async () => {
  const foreign = createServer((req,res) => res.end('<title>DEAD SIGNAL</title>'));
  await new Promise(resolve => foreign.listen(0, '127.0.0.1', resolve));
  let opened = false;
  try {
    await assert.rejects(launch(foreign.address().port, () => opened = true), /busy/);
    assert.ok(foreign.listening && !opened);
  } finally { foreign.close(); }
});

