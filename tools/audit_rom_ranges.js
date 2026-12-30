#!/usr/bin/env node
'use strict';

// Inventory the original zmac listing, validating its emitted bytes against
// native assembler output. Source annotations supply record types; this audit
// neither decodes ROM instructions nor interprets TERSE definitions.
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const root = path.resolve(__dirname, '..');
const read = p => fs.readFileSync(path.join(root, p));
const component = name => JSON.parse(read('dictionary/' + name + '.json'));
const compatibility = component('compatibility');
const question = component('question-words');
const game = component('game-words');
const layouts = [
    ...compatibility.bankLayouts.map(l => ({...l, selector: ''})),
    ...question.banks.map(b => ({rom:b.rom, start:b.window[0], end:b.window[1], configuration:b.configuration, selector:b.selector}))
];
const colonAddresses = new Set([...game.words,...question.words].map(w => w.rom+':'+w.address));
const hex = n => '$'+n.toString(16).toUpperCase().padStart(4,'0');
const columns = ['ROM','Configuration','Selector','Start','End inclusive','Bytes','Kind','Source anchor','First source line','Last source line','Consumer or source evidence'];
const ranges = [];
const counts = {};

function classify(layout, address, statement, label, bytes) {
    const [code, comment=''] = statement.split(/;(.*)/s);
    const op = code.trim().match(/^([a-z]+)\b/i)?.[1]?.toLowerCase();
    if (!op) throw new Error(layout.rom + ' ' + hex(address) + ': statement unavailable');
    if (op === 'rst' && /\$08\b/i.test(code) &&
        (colonAddresses.has(layout.rom+':'+address)||/colon entry/i.test(comment))) {
        return 'TERSE colon entry';
    }
    if (!['db','dw','ds','defb','defw','defs'].includes(op)) return 'Native Z80 mnemonic';
    if (/X reference, Y reference, source-byte width, height|\brow\s+\d+:\s*[.123]/i.test(comment)) return 'Native 2-bpp image record';
    if (/counted string|counted ASCII/i.test(comment)) return 'Counted text';
    if (/execution token/i.test(comment)) return 'TERSE execution token';
    if (/inline (?:word|byte)|branch target|case(?:s)? (?:target|table)|loop target/i.test(comment)) return 'TERSE inline operand';
    if (/root-directory pointer|tier \d|action count|action pointer|action list|bucket count|initializer (?:pointer|count)|directory pointer/i.test(comment)||(/^QUESTION_(?:TIER_\d_BUCKET|ROOT_DIRECTORY)$/.test(label)&&/entry \d/i.test(comment))) return 'Directory or action-list record';
    if (label === 'SOUND_PATTERN_DATA_8000' && layout.rom === 'pps3') return 'Sound pattern data';
    if (layout.rom === 'pps7') return 'Program data (format review)';
    if (/^(?:dw|defw)\b/i.test(code.trim())&&/^(?:XT_|CFG[01]_XT_|_)[\w]+\b/.test(code.trim().replace(/^dw\s+/i,''))) return 'Symbolic execution-address word';
    if (/^\s*dw\s+/i.test(code)) return 'Word declaration (review)';
    if (bytes.every(v=>v===0xff)||bytes.every(v=>v===0)) return 'Uniform byte declaration (review)';
    return 'Byte declaration (review)';
}
for (const layout of layouts) {
    const rom=read('roms/'+layout.rom);
    const size=layout.end-layout.start+1;
    assert.equal(rom.length,size,layout.rom);
    const source=read('src/'+layout.rom+'.asm').toString().split(/\r?\n/);
    const listing=read('build/professor_pacman_'+layout.rom+'.lst').toString().split(/\r?\n/);
    const marker='**** src/'+layout.rom+'.asm ****';
    let active=false,label='',pending=null,cursor=layout.start;
    const local=[];
    function flush() {
        if(!pending)return;
        const {address,sourceLine,statement,bytes,anchor}=pending;
        assert.equal(address,cursor,layout.rom+' listing continuity '+hex(cursor));
        assert.deepEqual(Buffer.from(bytes),rom.subarray(address-layout.start,address-layout.start+bytes.length),layout.rom+' listing bytes '+hex(address));
        cursor+=bytes.length;
        const detail=classify(layout,address,statement,anchor,bytes);
        counts[detail]=(counts[detail]||0)+bytes.length;
        const kind=/^(?:TERSE colon entry|TERSE execution token|TERSE inline operand|Symbolic execution-address word)$/.test(detail)? "TERSE encoding or address word":detail;
        // Keep evidence-backed labels with structured regions. Review ranges
        // use physical boundaries so preceding code labels do not imply ownership.
        const name=/review\)$/.test(kind)?'':anchor;
        const prev=local.at(-1);
        if(prev&&prev.end+1===address&&prev.kind===kind&&prev.anchor===name){
            prev.end=address+bytes.length-1;prev.bytes+=bytes.length;prev.lastLine=sourceLine;
        }else local.push({rom:layout.rom,configuration:layout.configuration,selector:layout.selector,start:address,end:address+bytes.length-1,bytes:bytes.length,kind,anchor:name,firstLine:sourceLine,lastLine:sourceLine});
        pending=null;
    }
    for(const line of listing) {
        if(line===marker){if(active){flush();break;}active=true;continue;}
        if(!active)continue;
        const row=line.match(/^\s*(\d+):\t([0-9A-F]{4})[ ]+([0-9A-F]+)[ ]*\t/i);
        if(row){
            flush();const sourceLine=Number(row[1]),address=parseInt(row[2],16),statement=source[sourceLine-1];
            assert.ok(statement!==undefined,layout.rom+' source line '+sourceLine);
            const bytes=Buffer.from(row[3],'hex');assert.equal(bytes.length*2,row[3].length);
            pending={address,sourceLine,statement,bytes:[...bytes],anchor:label};continue;
        }
        const continuation=line.match(/^\t[ ]+([0-9A-F]+)[ ]*$/i);
        if(continuation&&pending){pending.bytes.push(...Buffer.from(continuation[1],'hex'));continue;}
        const sourceRow=line.match(/^\s*(\d+):\t/);
        if(sourceRow){flush();const sourceLine=Number(sourceRow[1]);const name=source[sourceLine-1]?.match(/^([A-Za-z_][\w]*):\s*$/);if(name)label=name[1];}
    }
    flush();assert.equal(cursor,layout.end+1,layout.rom+' coverage end');
    for(const r of local){if(!r.anchor)r.anchor=layout.rom.toUpperCase()+'_'+hex(r.start).slice(1)+'_'+hex(r.end).slice(1);ranges.push(r);}
}
const total=ranges.reduce((n,r)=>n+r.bytes,0);assert.equal(total,303104);
const perRom={};
for(const r of ranges){const p=perRom[r.rom]||={bytes:0,reviewBytes:0,ranges:0};p.bytes+=r.bytes;p.ranges++;if(/review\)$/.test(r.kind))p.reviewBytes+=r.bytes;}
function evidence(r) {
    switch(r.kind) {
    case 'Native 2-bpp image record': return 'Image header / raster rows; APPLY_OBJECT_DESCRIPTOR and native draw path';
    case 'Sound pattern data': return 'SOUND_APPLY_PATTERN_* and paired sound-state update words';
    case 'Directory or action-list record': return 'Root, tier, initializer or action-list source annotation';
    case 'Counted text': return 'Counted-string source annotation';
    case 'Program data (format review)': return 'PPS7 data inventory; format and consumers under review';
    case 'TERSE encoding or address word': return 'Explicit token, operand or symbolic address annotation';
    default: return '';
    }
}
const tsv=[columns.join('\t'),...ranges.map(r=>[r.rom,r.configuration,r.selector===''?'':hex(r.selector),hex(r.start),hex(r.end),r.bytes,r.kind,r.anchor,r.firstLine,r.lastLine,evidence(r)].join('\t'))].join('\n')+'\n';
fs.writeFileSync(path.join(root,'build/rom-ranges.tsv'),tsv);
fs.writeFileSync(path.join(root,'build/rom-range-summary.json'),JSON.stringify({total,ranges:ranges.length,categories:counts,perRom},null,2)+'\n');
console.log('ROM range audit: '+layouts.length+' ROMs; '+total+' bytes; '+ranges.length+' contiguous source ranges; listing bytes match native ROMs.');
console.log(Object.entries(counts).map(([k,v])=>k+': '+v).join('\n'));
