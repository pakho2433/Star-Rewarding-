import { mkdir, writeFile } from "node:fs/promises";
import path from "node:path";
import QRCode from "qrcode";
import { identities } from "../lib/catalog.ts";
import { PNG } from "pngjs";
import {
  RGBLuminanceSource,
  BinaryBitmap,
  HybridBinarizer,
  QRCodeReader,
} from "@zxing/library";
const output = path.resolve(process.argv[2] ?? "outputs");
const origin = new URL(process.argv[3] ?? "http://127.0.0.1:5175").href.replace(
  /\/$/,
  "",
);
await mkdir(output, { recursive: true });
const cards = [];
for (const s of identities.filter((i) => i.role === "student")) {
  const url = origin + "/?student=" + s.token;
  const png = await QRCode.toBuffer(url, {
    scale: 12,
    maskPattern: 0,
    margin: 4,
    errorCorrectionLevel: "M",
  });
  const image = PNG.sync.read(png),
    luminance = new Uint8ClampedArray(image.width * image.height);
  for (let n = 0; n < luminance.length; n++)
    luminance[n] =
      (image.data[n * 4] + 2 * image.data[n * 4 + 1] + image.data[n * 4 + 2]) /
      4;
  const result = new QRCodeReader().decode(
    new BinaryBitmap(
      new HybridBinarizer(
        new RGBLuminanceSource(luminance, image.width, image.height),
      ),
    ),
  );
  if (result.getText() !== url)
    throw Error("QR decoding verification failed: " + s.id);
  await writeFile(path.join(output, s.id + "-qr.png"), png);
  await writeFile(
    path.join(output, s.id + "-qr.svg"),
    await QRCode.toString(url, { type: "svg", scale: 12,
    maskPattern: 0, margin: 4 }),
  );
  cards.push(
    `<article><div class="brand">✦ 星賞 STAR REWARDING</div><h2>${s.zh}</h2><p>${s.en} · ${s.class} / ${s.no}</p><img alt="${s.en} QR code" src="data:image/png;base64,${png.toString("base64")}"><strong>老師掃碼，記錄成長</strong><p>${s.token}</p><a href="${url}">開啟學生加減分頁</a></article>`,
  );
  console.log("Verified QR: " + s.id + " -> " + url);
}
await writeFile(
  path.join(output, "student-qr-cards.html"),
  `<!doctype html><html lang="zh-Hant"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>星賞 · 3 位學生 QR 卡</title><style>*{box-sizing:border-box}body{font:16px/1.6 system-ui,sans-serif;color:#173a2e;background:#f4f8f5;margin:0;padding:32px}header{text-align:center;margin-bottom:30px}h1{font-size:30px}h2{font-size:26px;margin:18px 0 4px}p{color:#7d9184}.cards{display:grid;grid-template-columns:repeat(3,1fr);gap:22px;max-width:1200px;margin:auto}article{text-align:center;background:white;border:1px solid #d1e3d4;border-radius:18px;padding:28px 18px}.brand{font-size:13px;letter-spacing:2px;color:#76987b}img{display:block;width:100%;max-width:330px;margin:auto}a{display:block;color:#37805c}button{background:#24724f;color:white;border:0;border-radius:8px;padding:12px 22px;font:inherit;cursor:pointer}footer{text-align:center;font-size:14px;margin:28px auto;max-width:950px;color:#809581}@media(max-width:700px){.cards{grid-template-columns:1fr}}@media print{body{background:white;padding:0}header button,footer,a{display:none}header{margin-bottom:20px}.cards{grid-template-columns:repeat(3,1fr);gap:12px}article{break-inside:avoid;padding:25px 10px}h2{font-size:23px}p{font-size:13px}.brand{font-size:10px}}</style><header><h1>星賞 · 學生個人 QR code</h1><p>每一份努力，都值得被看見。 / Every little effort deserves to shine.</p><button onclick="window.print()">列印 / 儲存 PDF</button></header><section class="cards">${cards.join("")}</section><footer>功能測試 · 虛構學生。QR code 只識別學生，加減分須由老師身份操作。GitHub Pages 測試版，不需要 ChatGPT 帳戶。網址：${origin}</footer></html>`,
  "utf8",
);
