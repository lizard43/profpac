#!/usr/bin/env node
'use strict';

// Independent validation of the existing DNA dictionary components against
// native assembler output and declared source symbols.
const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');
const assert = require('node:assert/strict');
const root = path.resolve(__dirname, '..');
const read = name => fs.readFileSync(path.join(root, name));
const component = name => JSON.parse(read('docs/dictionary/' + name + '.json'));
const compatibility = component('compatibility');
const runtime = component('runtime');
const roots = component('root-words');
const platform = component('platform-words');
const game = component('game-words');
const question = component('question-words');

for (const c of [runtime, roots, platform, game, question]) {
    assert.equal(c.compatibilityId, compatibility.compatibilityId, c.id);
    assert.equal(c.version, compatibility.version, c.id);
}
const roms = new Map();
const hashes = {...compatibility.requiredROMs.program, ...compatibility.requiredROMs.questions};
for (const [name, expected] of Object.entries(hashes)) {
    const buffer = read('roms/' + name);
    const actual = crypto.createHash('sha1').update(buffer).digest('hex');
    assert.equal(actual, expected, name);
    roms.set(name, buffer);
}
const pps1 = roms.get('pps1');
for (const segment of runtime.segments) {
    assert.equal(pps1.subarray(segment.address, segment.address + segment.length).toString('hex'),
        segment.bytesHex.toLowerCase(), segment.purpose);
}
for (const word of roots.words) {
    assert.equal(pps1.subarray(word.address, word.address + word.length).toString('hex'),
        word.bytesHex.toLowerCase(), word.symbol);
}
const equates = new Map();
for (const name of ['profpac_common.include', 'profpac_question_common.include']) {
    for (const match of read('src/' + name).toString().matchAll(/^([\w]+)\s+equ\s+\$([0-9a-f]+)\b/gmi)) {
        equates.set(match[1].toLowerCase(), parseInt(match[2], 16));
    }
}
const platformLayouts = new Map(compatibility.bankLayouts.map(b => [b.rom, b]));
for (const word of platform.words) {
    assert.equal(equates.get(word.symbol.toLowerCase()), word.address, word.symbol);
    for (const context of word.bankContexts) {
        const layout = platformLayouts.get(context.rom);
        assert.ok(layout && word.address >= layout.start && word.address <= layout.end, word.symbol);
        assert.equal(context.configuration, layout.configuration, word.symbol);
    }
}

// Source labels are explicit annotations: use the following addressed source
// statement to verify each dictionary entry, without inferring any new words.
const sourceSymbols = new Map();
for (const name of roms.keys()) {
    const symbols = new Map();
    let label = null;
    for (const line of read('src/' + name + '.asm').toString().split(/\r?\n/)) {
        const found = line.match(/^([A-Za-z_][\w]*):\s*$/);
        if (found) { label = found[1]; continue; }
        if (/^\s*(?:;|$)/.test(line)) continue;
        if (label) {
            const address = line.match(/;\s*\$([0-9a-f]{4})\b/i);
            if (address) symbols.set(label.toLowerCase(), parseInt(address[1], 16));
            label = null;
        }
    }
    sourceSymbols.set(name, symbols);
}
const layouts = new Map(compatibility.bankLayouts.map(b => [b.rom, b.start]));
for (const bank of question.banks) layouts.set(bank.rom, bank.window[0]);
for (const word of [...game.words, ...question.words]) {
    assert.equal(sourceSymbols.get(word.rom).get(word.symbol.toLowerCase()), word.address, word.id);
    const offset = word.address - layouts.get(word.rom);
    assert.equal(roms.get(word.rom)[offset], 0xcf, word.id + ' RST $08');
}
console.log('Dictionary: ' + roms.size + ' ROM hashes, ' + roots.words.length +
    ' root spans, ' + platform.words.length + ' aliases, ' + game.words.length +
    ' game and ' + question.words.length + ' question colon entries verified.');
