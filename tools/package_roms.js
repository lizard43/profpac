#!/usr/bin/env node
'use strict';

// TorrentZip packaging: compress the newly assembled ROM bytes and original
// PLD members using the pinned classic zlib implementation. Verify the final
// container against the original before publishing. No game-code generation.
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');
const assert = require('node:assert/strict');
const {deflateRaw} = require('./vendor/pako-deflate.js');
const [baseline, output, romDir] = process.argv.slice(2);
if (!baseline || !output || !romDir) throw Error('Usage: node tools/package_roms.js BASELINE OUTPUT ROM_DIR');
const original = fs.readFileSync(baseline);
const crcTable = Uint32Array.from({length:256}, (_, i)=>{
    for(let bit=0;bit<8;bit++) i=(i>>>1)^((i&1)?0xedb88320:0);
    return i>>>0;
});
function crc32(data) {
    let c=0xffffffff;
    for(const byte of data)c=(c>>>8)^crcTable[(c^byte)&255];
    return (c^0xffffffff)>>>0;
}
const eocd=original.lastIndexOf(Buffer.from([0x50,0x4b,0x05,0x06]));
assert.ok(eocd>=0,'original ZIP end record');
const directory=original.readUInt32LE(eocd+16);
const length=original.readUInt32LE(eocd+12);
const members=new Map();
for(let p=directory;p<directory+length;){
    assert.equal(original.readUInt32LE(p),0x02014b50);
    const nameLen=original.readUInt16LE(p+28), extraLen=original.readUInt16LE(p+30), commentLen=original.readUInt16LE(p+32);
    const name=original.toString('utf8',p+46,p+46+nameLen);
    const offset=original.readUInt32LE(p+42), size=original.readUInt32LE(p+20);
    assert.equal(original.readUInt32LE(offset),0x04034b50);
    assert.equal(original.readUInt16LE(p+10),8);
    const start=offset+30+original.readUInt16LE(offset+26)+original.readUInt16LE(offset+28);
    const source=zlib.inflateRawSync(original.subarray(start,start+size));
    assert.equal(source.length,original.readUInt32LE(p+24),name);
    assert.equal(crc32(source),original.readUInt32LE(p+16),name);
    const rom=/^(?:pps[1-9]|ppq(?:[1-9]|1[0-4]))$/.test(name);
    const bytes=rom?fs.readFileSync(path.join(romDir,name)):source;
    assert.ok(bytes.equals(source),name+' differs from original contents');
    assert.ok(rom||/^pls153a_/.test(name),name+' unexpected archive member');
    members.set(name,bytes);
    p+=46+nameLen+extraLen+commentLen;
}
assert.equal(members.size,33);
assert.equal([...members.keys()].filter(n=>/^pp[qs]/.test(n)).length,23);

const locals=[],central=[];
let offset=0;
for(const name of [...members.keys()].sort((a,b)=>a.toLowerCase()<b.toLowerCase()?-1:1)){
    const bytes=members.get(name),packed=Buffer.from(deflateRaw(bytes,{level:9})),filename=Buffer.from(name);
    const h=Buffer.alloc(30),c=Buffer.alloc(46),crc=crc32(bytes);
    h.writeUInt32LE(0x04034b50,0); h.writeUInt16LE(20,4);
    h.writeUInt16LE(2,6); h.writeUInt16LE(8,8);
    h.writeUInt16LE(0xbc00,10); h.writeUInt16LE(0x2198,12); // TorrentZip fixed DOS time/date.
    h.writeUInt32LE(crc,14); h.writeUInt32LE(packed.length,18); h.writeUInt32LE(bytes.length,22);
    h.writeUInt16LE(filename.length,26);
    c.writeUInt32LE(0x02014b50,0); h.copy(c,6,4,30);
    c.writeUInt32LE(offset,42);
    locals.push(h,filename,packed); central.push(c,filename);
    offset+=h.length+filename.length+packed.length;
}
const cd=Buffer.concat(central);
const comment=Buffer.from('TORRENTZIPPED-'+crc32(cd).toString(16).toUpperCase().padStart(8,'0'));
const end=Buffer.alloc(22);
end.writeUInt32LE(0x06054b50); end.writeUInt16LE(members.size,8); end.writeUInt16LE(members.size,10);
end.writeUInt32LE(cd.length,12); end.writeUInt32LE(offset,16); end.writeUInt16LE(comment.length,20);
const archive=Buffer.concat([...locals,cd,end,comment]);
assert.ok(archive.equals(original),'reconstructed TorrentZip differs from original');
fs.writeFileSync(output+'.tmp',archive); fs.renameSync(output+'.tmp',output);
console.log('MAME ZIP: byte-exact (33 members)');
