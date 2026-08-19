#!/usr/bin/env node
/**
 * gen-tuile-studs — fabrique la texture de fond des panneaux HyperUI.
 *
 * POURQUOI PAS UN ASSET TROUVE SUR LE CATALOGUE : la tuile doit se repeter sans
 * couture et ne porter QUE de l'alpha (pas de couleur), pour se poser telle quelle
 * sur n'importe quel fond de panneau — bois aujourd'hui, autre chose demain. Aucun
 * decal du catalogue ne garantit ca, et un id devine ne se verifie pas.
 *
 * CE QUE LA TUILE CONTIENT : un stud par tuile, un carre arrondi legerement bombe.
 * Bord haut-gauche eclairci, bord bas-droite assombri, interieur a peine eclairci,
 * et le JOINT reste transparent — c'est le degrade du panneau qui se voit dedans.
 * Le relief est donc porte par l'alpha : la texture ne teinte jamais le panneau,
 * elle le sculpte.
 *
 *   node assets/ui/gen-tuile-studs.mjs
 *   -> assets/ui/tuile-studs.png   (128x128, un stud de 128, RGBA)
 *
 * Puis upload (MCP upload_image) en la servant par serve-ui.mjs, et l'id obtenu va
 * dans le `ui.json` de l'ecran. Aucune dependance npm : le PNG est encode ici.
 */
import { deflateSync } from "node:zlib";
import { writeFileSync, mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const ICI = dirname(fileURLToPath(import.meta.url));

const N = 128;          // cote de la tuile en pixels
const MARGE = 10;       // le joint entre deux studs
const RAYON = 26;       // arrondi du stud
const A_CLAIR = 46;     // alpha du liseré éclairé (haut-gauche)
const A_SOMBRE = 52;    // alpha du liseré assombri (bas-droite)
const A_FOND = 14;      // alpha de l'interieur du stud
const EPAISSEUR = 3.5;  // largeur du liseré

/** distance signee a un rectangle arrondi centre (negatif = dedans) */
function distance(x, y, demiL, demiH, r) {
  const dx = Math.abs(x) - (demiL - r);
  const dy = Math.abs(y) - (demiH - r);
  const ax = Math.max(dx, 0), ay = Math.max(dy, 0);
  return Math.hypot(ax, ay) + Math.min(Math.max(dx, dy), 0) - r;
}

const demi = (N - MARGE * 2) / 2;
const centre = N / 2;
const lignes = [];

for (let y = 0; y < N; y++) {
  const ligne = Buffer.alloc(1 + N * 4);   // 1 octet de filtre + RGBA
  ligne[0] = 0;
  for (let x = 0; x < N; x++) {
    const px = x + 0.5 - centre, py = y + 0.5 - centre;
    const d = distance(px, py, demi, demi, RAYON);

    let r = 255, g = 255, b = 255, a = 0;
    if (d < 0) {
      // interieur : fond a peine eclairci
      a = A_FOND;
      // le liseré vit dans les EPAISSEUR premiers pixels du bord ; sa couleur
      // depend de l'orientation — eclaire en haut-gauche, sombre en bas-droite.
      const bord = Math.min(1, Math.max(0, (d + EPAISSEUR) / EPAISSEUR));
      if (bord > 0) {
        // -1 = haut-gauche, +1 = bas-droite
        const sens = (px + py) / (demi * 2);
        const clair = Math.max(0, -sens * 2);
        const sombre = Math.max(0, sens * 2);
        const aClair = A_CLAIR * clair * bord;
        const aSombre = A_SOMBRE * sombre * bord;
        if (aSombre > aClair) { r = 0; g = 0; b = 0; a = Math.min(255, A_FOND + aSombre); }
        else { a = Math.min(255, A_FOND + aClair); }
      }
      // antialiasing du bord interieur
      if (d > -1) a = Math.round(a * (-d));
    }
    const o = 1 + x * 4;
    ligne[o] = r; ligne[o + 1] = g; ligne[o + 2] = b; ligne[o + 3] = Math.round(a);
  }
  lignes.push(ligne);
}

/* ---------------------------------------------------------------- encodage PNG */
const TABLE_CRC = (() => {
  const t = new Int32Array(256);
  for (let n = 0; n < 256; n++) {
    let c = n;
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
    t[n] = c;
  }
  return t;
})();
function crc32(buf) {
  let c = -1;
  for (const o of buf) c = TABLE_CRC[(c ^ o) & 0xff] ^ (c >>> 8);
  return (c ^ -1) >>> 0;
}
function chunk(type, data) {
  const len = Buffer.alloc(4);
  len.writeUInt32BE(data.length);
  const corps = Buffer.concat([Buffer.from(type, "ascii"), data]);
  const crc = Buffer.alloc(4);
  crc.writeUInt32BE(crc32(corps));
  return Buffer.concat([len, corps, crc]);
}

const ihdr = Buffer.alloc(13);
ihdr.writeUInt32BE(N, 0);
ihdr.writeUInt32BE(N, 4);
ihdr[8] = 8;    // 8 bits par canal
ihdr[9] = 6;    // RGBA
const png = Buffer.concat([
  Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
  chunk("IHDR", ihdr),
  chunk("IDAT", deflateSync(Buffer.concat(lignes), { level: 9 })),
  chunk("IEND", Buffer.alloc(0)),
]);

mkdirSync(ICI, { recursive: true });
const sortie = join(ICI, "tuile-studs.png");
writeFileSync(sortie, png);
console.log(`tuile-studs.png ecrite (${N}x${N}, ${png.length} o) -> ${sortie}`);
