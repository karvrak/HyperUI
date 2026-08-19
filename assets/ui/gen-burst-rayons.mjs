#!/usr/bin/env node
/**
 * gen-burst-rayons — DOUBLURE DE MAQUETTE du halo de rayons.
 *
 * EN JEU, le halo est l'asset tout fait `rbxassetid://125970712929671` (le
 * « UIKitBurst » releve dans Lucky Train : ScaleType Fit, transparence 0.46, taille
 * 1.4 de la carte, centre en 0.5/0.55). Ce PNG ne le remplace PAS : un rbxassetid ne
 * s'affiche pas en HTML, et sans doublure la maquette montrerait une carte vide la ou
 * le jeu montre un halo. Il sert donc uniquement de `previewImage`.
 *
 * Douze branches, alpha seul, degradees vers l'exterieur : la texture ne colore rien,
 * elle eclaire. Aucune dependance npm — le PNG est encode ici.
 *
 *   node assets/ui/gen-burst-rayons.mjs
 *   -> assets/ui/burst-rayons.png   (256x256, RGBA)
 */
import { deflateSync } from "node:zlib";
import { writeFileSync, mkdirSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const ICI = dirname(fileURLToPath(import.meta.url));

const N = 256;            // cote de l'image
const BRANCHES = 12;      // nombre de rayons
const A_MAX = 210;        // alpha au coeur d'un rayon
const COEUR = 0.06;       // rayon du disque central plein (fraction de la demi-image)
const BORD = 0.72;        // ou l'alpha s'eteint completement

const centre = (N - 1) / 2;
const lignes = [];

for (let y = 0; y < N; y++) {
  const ligne = Buffer.alloc(1 + N * 4);
  ligne[0] = 0;
  for (let x = 0; x < N; x++) {
    const dx = (x - centre) / centre, dy = (y - centre) / centre;
    const r = Math.hypot(dx, dy);
    let a = 0;
    if (r < BORD) {
      // secteur : une branche sur deux est allumee
      const ang = Math.atan2(dy, dx) / (Math.PI * 2) + 0.5;   // 0..1
      const secteur = ang * BRANCHES;
      const dansLaBranche = (Math.floor(secteur) % 2) === 0;
      // adoucissement des bords du secteur : sinon l'escalier de pixels se voit
      const frac = secteur - Math.floor(secteur);
      const doux = Math.min(1, Math.min(frac, 1 - frac) * 6);
      // fondu radial : plein au centre, eteint au bord
      const fondu = r < COEUR ? 1 : Math.max(0, 1 - (r - COEUR) / (BORD - COEUR));
      a = A_MAX * fondu * (dansLaBranche ? doux : 0);
      // le coeur reste lumineux quel que soit le secteur, sinon le centre clignote
      if (r < COEUR * 2) a = Math.max(a, A_MAX * (1 - r / (COEUR * 2)));
    }
    const o = 1 + x * 4;
    ligne[o] = 255; ligne[o + 1] = 255; ligne[o + 2] = 255; ligne[o + 3] = Math.round(a);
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
const crc32 = (buf) => {
  let c = -1;
  for (const o of buf) c = TABLE_CRC[(c ^ o) & 0xff] ^ (c >>> 8);
  return (c ^ -1) >>> 0;
};
function chunk(type, data) {
  const len = Buffer.alloc(4); len.writeUInt32BE(data.length);
  const corps = Buffer.concat([Buffer.from(type, "ascii"), data]);
  const crc = Buffer.alloc(4); crc.writeUInt32BE(crc32(corps));
  return Buffer.concat([len, corps, crc]);
}
const ihdr = Buffer.alloc(13);
ihdr.writeUInt32BE(N, 0); ihdr.writeUInt32BE(N, 4);
ihdr[8] = 8; ihdr[9] = 6;
const png = Buffer.concat([
  Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
  chunk("IHDR", ihdr),
  chunk("IDAT", deflateSync(Buffer.concat(lignes), { level: 9 })),
  chunk("IEND", Buffer.alloc(0)),
]);

mkdirSync(ICI, { recursive: true });
const sortie = join(ICI, "burst-rayons.png");
writeFileSync(sortie, png);
console.log(`burst-rayons.png ecrite (${N}x${N}, ${png.length} o) -> ${sortie}`);
