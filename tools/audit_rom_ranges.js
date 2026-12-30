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
const component = name => JSON.parse(read('docs/dictionary/' + name + '.json'));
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
    // Explicit program data boundaries established from native consumers.
    if (label === 'GLYPH_POINTER_TABLE') return 'Glyph pointer table';
    if (label === 'MOTION_QUARTER_WAVE_TABLE') return 'Motion quarter-wave magnitude table';
    if (/^GLYPH_RECORD_[0-9A-F]{4}$/.test(label)) return 'Glyph record';
    if (/^PROGRAM_IMAGE_SPAN_9D7F_(HEAD|TAIL)$/.test(label)) return 'Cross-ROM image segment';
    if (/^REPLICATED_IMAGE_[0-9A-F]{4}$/.test(label)) return 'Replicated question image record';
    if (/^PROGRAM_IMAGE_[0-9A-F]{4}$/.test(label)) return 'Native 2-bpp image record';
    if (/^PROGRAM_TEXT_[0-9A-F]{4}$/.test(label)) return 'Counted text';
    if (/^PROGRAM_FRAME_LIST_[0-9A-F]{4}$/.test(label)) return 'Animation frame list';
    if (/^PROGRAM_DESCRIPTOR_HEADER_[0-9A-F]{4}$/.test(label)) return 'Extended descriptor prefix';
    if (/^(PROGRAM|QUESTION)_ROM_CHECKSUM_TABLE$/.test(label)) return 'ROM checksum table';
    if (/^PROGRAM_FF_TAIL_[0-9A-F]{4}$/.test(label)) return 'Uniform FF tail (review)';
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
        const name=/review\)$/.test(kind)&&kind!=='Uniform FF tail (review)'?'':anchor;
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
// Independent geometry and pointer checks on the native output.
const records = ranges.filter(r => r.kind === 'Glyph record');
assert.equal(records.length,71);
const table = ranges.find(r => r.kind === 'Glyph pointer table');
assert.equal(table.bytes,192);
const pointers = read('roms/pps1').subarray(table.start,table.end+1);
const targets = new Set();
for(let i=0;i<pointers.length;i+=2) {
    const address=pointers.readUInt16LE(i);
    if(address) targets.add(address);
}
assert.equal(targets.size,records.length);
function recordBytes(r) {
    const layout=layouts.find(l=>l.rom===r.rom);
    return read('roms/'+r.rom).subarray(r.start-layout.start,r.end-layout.start+1);
}
const replicas=ranges.filter(r=>r.kind==='Replicated question image record');
const originalImages=ranges.filter(r=>r.rom.startsWith('ppq')&&r.kind==='Native 2-bpp image record');
for(const r of replicas) {
    const b=recordBytes(r);
    assert.equal(b.length,4+b[2]*b[3],r.anchor+' geometry');
    const match=originalImages.find(o=>o.rom!==r.rom&&o.bytes===r.bytes&&recordBytes(o).equals(b));
    assert.ok(match,r.rom+':'+r.anchor+' original record match');
    r.replicaOf=match.rom.toUpperCase()+':'+hex(match.start)+' ('+match.anchor+')';
}
console.log('Replicated question image records: '+replicas.length+'; '+replicas.reduce((n,r)=>n+r.bytes,0)+' bytes; exact geometry and cross-bank equality.');
const motion = ranges.find(r=>r.anchor==='MOTION_QUARTER_WAVE_TABLE');
assert.equal(motion.start,0x17D0);
assert.equal(motion.end,0x1810);
const coefficients=recordBytes(motion);
assert.deepEqual([...coefficients.subarray(0,3)],[1,1,1]);
assert.equal(coefficients[64],0);
for(let i=4;i<65;i++) assert.ok(coefficients[i]<=coefficients[i-1],'quarter-wave table order');
for(const r of records){
    const b=recordBytes(r);
    assert.ok(targets.delete(r.start+1),r.anchor);
    assert.equal(b.length,5+b[3]*b[4],r.anchor+' glyph geometry');
}
assert.equal(targets.size,0);
const head = ranges.find(r=>r.anchor==='PROGRAM_IMAGE_SPAN_9D7F_HEAD');
const tail = ranges.find(r=>r.anchor==='PROGRAM_IMAGE_SPAN_9D7F_TAIL');
assert.equal(head.rom,'pps7'); assert.equal(tail.rom,'pps8');
assert.equal(head.configuration,tail.configuration);
assert.equal(head.end+1,tail.start);
const span=Buffer.concat([recordBytes(head),recordBytes(tail)]);
assert.equal(span.length,4+span[2]*span[3],'cross-ROM image geometry');
assert.equal(head.start+span.length-1,tail.end);
for(const r of ranges) {
    const b=recordBytes(r);
    if(/^PROGRAM_IMAGE_[0-9A-F]{4}$/.test(r.anchor)) assert.equal(b.length,4+b[2]*b[3],r.anchor+' image geometry');
    if(/^PROGRAM_TEXT_[0-9A-F]{4}$/.test(r.anchor)) {
        assert.equal(b.length,b[0]+1,r.anchor+' string length');
        assert.ok(b.subarray(1).every(v=>v>=32&&v<=126),r.anchor+' printable text');
    }
    if(r.kind==='Extended descriptor prefix') assert.ok(b.length===3&&(b[2]&0x80),r.anchor+' descriptor prefix');
    if(r.kind==='Uniform FF tail (review)') assert.ok(b.every(v=>v===0xff),r.anchor+' fill value');
}
// Configuration-qualified frame-list geometry and restart contract.
const frameLists=ranges.filter(r=>r.kind==='Animation frame list');
assert.equal(frameLists.length,15);
let frameCells=0;
for(const r of frameLists) {
    const b=recordBytes(r);
    assert.equal(b.length%3,0,r.anchor);
    assert.equal(b[b.length-3],0,r.anchor+' terminator');
    assert.equal(b.readUInt16LE(b.length-2),r.start,r.anchor+' restart pointer');
    const cfg=['pps7','pps8'].includes(r.rom)?1:0;
    for(let i=0;i<b.length-3;i+=3) {
        assert.ok(b[i]>0,r.anchor+' frame duration');
        const a=b.readUInt16LE(i+1);
        const target=a<0x2000?'pps1':a<0x4000?'pps2':a<0xA000?(cfg?'pps7':'pps3'):a<0xC000?(cfg?'pps8':'pps4'):'pps9';
        const record=ranges.find(x=>x.rom===target&&x.start===a&&x.kind==='Native 2-bpp image record');
        assert.ok(record,r.anchor+' frame '+target+':'+hex(a));
        frameCells++;
    }
}
console.log('Animation frame lists: '+frameLists.length+' sequences, '+frameCells+' duration/frame entries and 15 restart records.');
assert.equal(ranges.find(r=>r.anchor==='PROGRAM_ROM_CHECKSUM_TABLE').bytes,17*3);
assert.equal(ranges.find(r=>r.anchor==='QUESTION_ROM_CHECKSUM_TABLE').bytes,14*2);
const total=ranges.reduce((n,r)=>n+r.bytes,0);assert.equal(total,303104);
const perRom={};
for(const r of ranges){const p=perRom[r.rom]||={bytes:0,reviewBytes:0,ranges:0};p.bytes+=r.bytes;p.ranges++;if(/review\)$/.test(r.kind))p.reviewBytes+=r.bytes;}
// Final physical review: record repeated complete spans in question devices
// and uniform values. Exact equality establishes storage reuse, not local use.
const questionROMs=layouts.filter(l=>l.rom.startsWith('ppq')).map(l=>({rom:l.rom,data:read('roms/'+l.rom)}));
for(const r of ranges.filter(r=>/review\)$/.test(r.kind))) {
    const b=recordBytes(r);
    if(b.every(v=>v===b[0])) r.reviewEvidence='Uniform '+hex(b[0]).slice(2)+' values; consumer review';
    else if(r.rom.startsWith('ppq')&&r.bytes>=32) {
        const matches=questionROMs.filter(q=>q.rom!==r.rom).flatMap(q=>{
            const offset=q.data.indexOf(b);
            return offset<0?[]:[q.rom.toUpperCase()+':'+hex(0x4000+offset)];
        });
        if(matches.length)r.reviewEvidence='Complete byte-identical span: '+matches.join(', ')+'; format/consumer review';
    }
    r.reviewEvidence||='Physical boundary confirmed; format or consumer review';
}
function evidence(r) {
    switch(r.kind) {
    case 'Replicated question image record': return 'Exact complete image record match '+r.replicaOf+'; local action ownership tracked separately';
    case 'Cross-ROM image segment': return 'Configuration 1: PPS7:$9D7F through PPS8:$A59A; draw operand pps8:$B74E';
    case 'Motion quarter-wave magnitude table': return '65 magnitude coefficients; phase reflection and signed projection PPS1:$1811-$1879';
    case 'Glyph pointer table': return 'Character code minus $20; $09A0/$09AE and native renderer $1FDD';
    case 'Glyph record': return 'Advance byte, geometry and raster; native renderer $1FC4/$2034';
    case 'Animation frame list': return 'Duration and frame pointer; zero-duration restart; native consumer PPS1:$1708-$17CF';
    case 'Extended descriptor prefix': return 'Bit 7 of byte +2 selects variable descriptor; installer $1CB4';
    case 'ROM checksum table': return 'Native diagnostic consumers pps5:$499D/$49B5';
    case 'Uniform FF tail (review)': return 'Observed contiguous $FF values; consumer review retained';
    case 'Native 2-bpp image record': return 'Image header / raster rows; APPLY_OBJECT_DESCRIPTOR and native draw path';
    case 'Sound pattern data': return 'SOUND_APPLY_PATTERN_* and paired sound-state update words';
    case 'Directory or action-list record': return 'Root, tier, initializer or action-list source annotation';
    case 'Counted text': return 'Counted-string source annotation';
    case 'Program data (format review)': return r.reviewEvidence;
    case 'TERSE encoding or address word': return 'Explicit token, operand or symbolic address annotation';
    default: return r.reviewEvidence||'';
    }
}
const tsv=[columns.join('\t'),...ranges.map(r=>[r.rom,r.configuration,r.selector===''?'':hex(r.selector),hex(r.start),hex(r.end),r.bytes,r.kind,r.anchor,r.firstLine,r.lastLine,evidence(r)].join('\t'))].join('\n')+'\n';
fs.writeFileSync(path.join(root,'build/rom-ranges.tsv'),tsv);
fs.writeFileSync(path.join(root,'build/rom-range-summary.json'),JSON.stringify({total,ranges:ranges.length,categories:counts,perRom},null,2)+'\n');
console.log('ROM range audit: '+layouts.length+' ROMs; '+total+' bytes; '+ranges.length+' contiguous source ranges; listing bytes match native ROMs.');
console.log(Object.entries(counts).map(([k,v])=>k+': '+v).join('\n'));
