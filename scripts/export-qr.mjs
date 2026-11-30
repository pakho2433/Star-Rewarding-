import { mkdir, readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import QRCode from 'qrcode';
import { identities } from '../lib/catalog.ts';
import { PNG } from 'pngjs';
import { RGBLuminanceSource, BinaryBitmap, HybridBinarizer, QRCodeReader } from '@zxing/library';

// Optional fourth argument is a local student array; student names need not be committed to GitHub.
const output = path.resolve(process.argv[2] ?? 'outputs');
const origin = new URL(process.argv[3] ?? 'http://127.0.0.1:5175').href.replace(/\/$/, '');
const students = process.argv[4] ? JSON.parse(await readFile(process.argv[4], 'utf8')) : identities.filter(i => i.role === 'student');
if (!Array.isArray(students) || !students.length) throw Error('A non-empty student array is required');
for (const key of ['id', 'token']) if (new Set(students.map(s => s[key])).size !== students.length) throw Error(`Duplicate ${key}`);
const escape = v => String(v).replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');
const className = new Set(students.map(s => s.class)).size === 1 ? students[0].class : '';
const title = `${className ? className + ' · ' : ''}${students.length} 位學生 QR 卡`;
await mkdir(output, { recursive: true });
const cards = [], manifest = [];
for (const s of students) {
  if (!/^[a-zA-Z0-9_-]+$/.test(s.id) || !s.token || !s.en || !s.class || !s.no) throw Error('Invalid student record');
  const url = origin + '/?student=' + encodeURIComponent(s.token);
  const options = { scale: 12, maskPattern: 0, margin: 4, errorCorrectionLevel: 'M' };
  const png = await QRCode.toBuffer(url, options);
  const image = PNG.sync.read(png), luminance = new Uint8ClampedArray(image.width * image.height);
  for (let n = 0; n < luminance.length; n++) luminance[n] = (image.data[n * 4] + 2 * image.data[n * 4 + 1] + image.data[n * 4 + 2]) / 4;
  const decoded = new QRCodeReader().decode(new BinaryBitmap(new HybridBinarizer(new RGBLuminanceSource(luminance, image.width, image.height))));
  if (decoded.getText() !== url) throw Error('QR decoding verification failed: ' + s.id);
  await writeFile(path.join(output, s.id + '-qr.png'), png);
  await writeFile(path.join(output, s.id + '-qr.svg'), await QRCode.toString(url, {...options, type: 'svg'}));
  cards.push(`<article><div class="brand">✦ 星賞 STAR REWARDING</div><span class="class">${escape(s.class)} · ${escape(s.no)}</span><h2>${escape(s.zh || s.en)}</h2>${s.zh && s.zh !== s.en ? `<p>${escape(s.en)}</p>` : ''}<img alt="${escape(s.en)} QR code" src="data:image/png;base64,${png.toString('base64')}"><strong>老師掃碼，記錄成長</strong><a href="${escape(url)}">開啟學生加減分頁</a></article>`);
  manifest.push([s.no,s.en,s.class,url,s.id+'-qr.png']);
  console.log('Verified QR: ' + s.id);
}
await writeFile(path.join(output, 'student-qr-cards.html'), `<!doctype html><html lang="zh-Hant"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>星賞 · ${escape(title)}</title><style>
*{box-sizing:border-box}body{font:16px/1.6 system-ui,sans-serif;color:#59426f;background:#fcf7ff;margin:0;padding:28px}header{text-align:center;margin-bottom:28px}h1{font-size:28px}h2{font-size:23px;margin:10px 0;line-height:1.25;min-height:30px}p{color:#786789}.cards{display:grid;grid-template-columns:repeat(3,1fr);gap:18px;max-width:1150px;margin:auto}article{text-align:center;background:white;border:2px solid #e9ddf5;border-radius:22px;padding:22px 16px;break-inside:avoid}article:nth-child(3n+2){background:#f0fbf5;border-color:#d8eee0}article:nth-child(3n){background:#fff8e7;border-color:#f5e8c6}.brand{font-size:11px;letter-spacing:2px;color:#806391}.class{display:block;margin-top:12px;font-weight:700;color:#775596}img{display:block;width:100%;max-width:240px;margin:8px auto}a{display:block;color:#765098;font-size:12px;margin-top:8px}button{background:#895eb3;color:white;border:0;border-radius:12px;padding:12px 24px;font:inherit;cursor:pointer}footer{text-align:center;font-size:13px;margin:28px auto;max-width:950px;color:#786789}@media(max-width:700px){.cards{grid-template-columns:1fr}}@page{size:A4 portrait;margin:12mm}@media print{body{background:white;padding:0}header,footer,a{display:none}.cards{display:block;max-width:none}article{display:inline-block;vertical-align:top;width:48%;height:82mm;margin:0 1% 4mm;padding:4mm;border-radius:4mm;page-break-inside:avoid}h2{font-size:18px;min-height:23px;margin:3mm 0 0}.class{margin:1mm 0;font-size:13px}.brand{font-size:9px}img{width:48mm;height:48mm;margin:0 auto}strong{font-size:11px}article:nth-child(6n){break-after:page}}
</style><header><h1>星賞 · ${escape(title)}</h1><p>每一份努力，都值得被看見。</p><button onclick="window.print()">列印 / 儲存 PDF</button></header><section class="cards">${cards.join('')}</section><footer>QR code 只識別學生，加減分須由老師身份操作。網址：${escape(origin)}</footer></html>`, 'utf8');
const csv = '\ufeff' + [['編號','學生','班別','QR 連結','PNG 檔名'],...manifest].map(row=>row.map(v=>'"'+String(v).replaceAll('"','""')+'"').join(',')).join('\r\n');
await writeFile(path.join(output,'QR名冊.csv'),csv,'utf8');
console.log(`Verified ${students.length} unique QR codes`);
