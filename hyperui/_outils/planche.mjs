#!/usr/bin/env node
/**
 * Planche de controle HyperUI — assemble les captures de TOUS les ecrans en une
 * seule page, pour les relire d'un coup au lieu d'ouvrir dix-huit onglets.
 *
 *   node hyperui/_outils/planche.mjs [desktop|phone-portrait|phone|tablet]
 *
 * Ecrit hyperui/_planche-<appareil>.html (au .gitignore : ce n'est qu'un montage
 * des shot-*.png deja versionnes). Refaire les captures AVANT, sinon la planche
 * montre l'etat d'hier.
 *
 * RECADRAGE : une capture de preview porte la barre d'appareils en haut et
 * l'inspecteur a droite — utiles quand on regarde UN ecran, du bruit quand on en
 * compare dix-huit. La page les rogne au chargement, a partir de la taille
 * naturelle de l'image : rien n'est code en dur, une capture prise dans une autre
 * fenetre se recadre pareil.
 */
import { readdirSync, existsSync, writeFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const HYPERUI = dirname(dirname(fileURLToPath(import.meta.url)));
const appareil = process.argv[2] || "desktop";

// cotes du chrome de la maquette (templates/viewer.html) : barre du haut et
// panneau d'inspection. A tenir a jour si viewer.html change de gabarit.
const BARRE = 52, INSPECTEUR = 270;

const ecrans = readdirSync(HYPERUI)
  .filter(d => !d.startsWith("_") && existsSync(join(HYPERUI, d, "ui.json")))
  .map(d => ({ slug: d, shot: `${d}/shot-${appareil}.png` }))
  .filter(e => existsSync(join(HYPERUI, e.shot)));

const html = `<!doctype html>
<meta charset="utf-8">
<title>Planche HyperUI — ${appareil}</title>
<style>
  :root { color-scheme: dark; }
  body { margin:0; background:#12161c; color:#e8eef5;
         font-family:"Segoe UI", system-ui, sans-serif; }
  header { padding:18px 24px; border-bottom:1px solid #232a34; }
  h1 { margin:0; font-size:19px; letter-spacing:.2px; }
  p { margin:6px 0 0; font-size:13px; color:#93a2b5; max-width:1100px; }
  .grille { display:grid; grid-template-columns:repeat(auto-fill, minmax(500px, 1fr));
            gap:16px; padding:16px 24px 32px; }
  figure { margin:0; background:#0d1015; border:1px solid #232a34; border-radius:10px;
           overflow:hidden; }
  figcaption { padding:8px 12px; font-size:13px; font-weight:600; letter-spacing:.3px;
               border-bottom:1px solid #232a34; background:#161b22; }
  .vue { overflow:hidden; position:relative; }
  .vue img { display:block; position:absolute; top:0; left:0; max-width:none; }
</style>
<header>
  <h1>Planche de controle HyperUI — ${appareil}</h1>
  <p>${ecrans.length} ecrans, meme DA. Ce qu'on relit ici : le contour des textes
     (aucun bord rase), la croix entierement a l'ecran, le titre qui deborde sans
     etre tranche, et l'absence de vide en bas de fenetre.</p>
</header>
<div class="grille">
${ecrans.map(e => `  <figure><figcaption>${e.slug}</figcaption>
    <div class="vue"><img src="${e.shot}" alt="${e.slug}"></div></figure>`).join("\n")}
</div>
<script>
  // Rogne la barre du haut et l'inspecteur de droite, en px reels de l'image.
  const BARRE = ${BARRE}, INSPECTEUR = ${INSPECTEUR};
  for (const img of document.images) {
    const cadrer = () => {
      const boite = img.parentElement;
      const utileL = img.naturalWidth - INSPECTEUR, utileH = img.naturalHeight - BARRE;
      const k = boite.clientWidth / utileL;
      img.style.width = (img.naturalWidth * k) + "px";
      img.style.top = (-BARRE * k) + "px";
      boite.style.height = (utileH * k) + "px";
    };
    if (img.complete) cadrer(); else img.addEventListener("load", cadrer);
  }
  // (pas de recadrage au redimensionnement : un reload dans une fenetre qui
  //  s'ouvre en headless bouclerait a l'infini — la planche se relit a taille fixe)
</script>
`;

writeFileSync(join(HYPERUI, `_planche-${appareil}.html`), html);
console.log(`✓ planche de ${ecrans.length} ecrans → hyperui/_planche-${appareil}.html`);
