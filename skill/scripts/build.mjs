#!/usr/bin/env node
/**
 * HyperUI build — transforme un ui.json en :
 *   1. preview.html  — maquette autonome (viewport Roblox simule, aucune dependance reseau)
 *   2. build.lua     — script Studio qui construit la ScreenGui dans StarterGui, idempotent
 *
 * Usage :
 *   node build.mjs <dossier | chemin/ui.json> [--theme override.json]
 *
 * ui.json est la source de verite. Les tokens de theme.json sont resolus UNE FOIS
 * en un arbre "resolu" que la preview ET le Lua consomment : ce que la preview
 * montre est ce que Studio construit. Voir references/ui-schema.md.
 */
import { readFileSync, writeFileSync, existsSync, statSync } from "node:fs";
import { join, dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const SKILL_DIR = dirname(dirname(fileURLToPath(import.meta.url)));

/* ------------------------------------------------------------------ entree */
const argv = process.argv.slice(2);
let arg = null, themeOverride = null;
for (let i = 0; i < argv.length; i++) {
  if (argv[i] === "--theme") themeOverride = resolve(argv[++i]);
  else if (!arg) arg = argv[i];
}
if (!arg) { console.error("Usage : node build.mjs <dossier | ui.json> [--theme override.json]"); process.exit(1); }

let jsonPath = resolve(arg);
if (existsSync(jsonPath) && statSync(jsonPath).isDirectory()) jsonPath = join(jsonPath, "ui.json");
if (!existsSync(jsonPath)) { console.error("Introuvable : " + jsonPath); process.exit(1); }
const outDir = dirname(jsonPath);
const ui = JSON.parse(readFileSync(jsonPath, "utf8"));

/* thème : défaut du skill + override optionnel fusionné par section */
const baseTheme = JSON.parse(readFileSync(join(SKILL_DIR, "theme.json"), "utf8"));
const theme = { colors:{}, fonts:{}, radius:{}, spacing:{}, stroke:{}, text:{} };
for (const sec of Object.keys(theme)) Object.assign(theme[sec], baseTheme[sec] || {});
if (themeOverride) {
  const ov = JSON.parse(readFileSync(themeOverride, "utf8"));
  for (const sec of Object.keys(theme)) Object.assign(theme[sec], ov[sec] || {});
}

/* -------------------------------------------------------------- helpers */
const TYPES = {
  Frame:"Frame", CanvasGroup:"CanvasGroup", TextLabel:"TextLabel", TextButton:"TextButton",
  TextBox:"TextBox", ImageLabel:"ImageLabel", ImageButton:"ImageButton", ScrollingFrame:"ScrollingFrame",
};
const errors = [], warnings = [];

function resolveColor(v, ctx) {
  if (v == null) return undefined;
  if (v === "none") return null;                 // fond transparent
  if (Array.isArray(v)) {
    if (v.length === 3 && v.every(n => Number.isInteger(n) && n >= 0 && n <= 255)) return v;
    errors.push(ctx + " : couleur [r,g,b] 0-255 invalide."); return [255,0,255];
  }
  if (typeof v === "string") {
    if (v[0] === "$") { const c = theme.colors[v.slice(1)];
      if (!c) { errors.push(ctx + " : token couleur inconnu `" + v + "`."); return [255,0,255]; } return c; }
    if (v[0] === "#") { const h = v.slice(1);
      const n = parseInt(h.length === 3 ? h.split("").map(x=>x+x).join("") : h, 16);
      if (isNaN(n)) { errors.push(ctx + " : hex invalide `" + v + "`."); return [255,0,255]; }
      return [(n>>16)&255, (n>>8)&255, n&255]; }
  }
  errors.push(ctx + " : couleur invalide `" + JSON.stringify(v) + "`."); return [255,0,255];
}
function resolveNum(v, section, ctx) {
  if (v == null) return undefined;
  if (typeof v === "number") return v;
  if (typeof v === "string" && v[0] === "$") { const n = theme[section][v.slice(1)];
    if (n == null) { errors.push(ctx + " : token " + section + " inconnu `" + v + "`."); return 0; } return n; }
  errors.push(ctx + " : valeur " + section + " invalide `" + JSON.stringify(v) + "`."); return 0;
}
function resolveFont(v, ctx) {
  if (v == null) return undefined;
  if (typeof v === "string" && v[0] === "$") { const f = theme.fonts[v.slice(1)];
    if (!f) { errors.push(ctx + " : token police inconnu `" + v + "`."); return "Gotham"; } return f; }
  return v;
}
function checkUDim2(v, key, ctx) {
  if (v == null) return undefined;
  if (!Array.isArray(v) || v.length !== 4 || v.some(n => typeof n !== "number" || !isFinite(n)))
    { errors.push(ctx + " : `" + key + "` doit être [scaleX,offX,scaleY,offY] numérique."); return [0,0,0,0]; }
  return v;
}

// surcharge responsive d'un breakpoint : sous-ensemble de proprietes reflowables
function resolvePartial(v, id) {
  const P = {};
  if (v.size !== undefined) P.size = checkUDim2(v.size, "size", id);
  if (v.position !== undefined) P.position = checkUDim2(v.position, "position", id);
  if (v.anchor !== undefined) P.anchor = v.anchor;
  if (v.visible !== undefined) P.visible = v.visible;
  if (v.transparency !== undefined) P.transparency = v.transparency;
  if (v.fill !== undefined) P.fill = v.fill === "none" ? null : resolveColor(v.fill, id + ".fill");
  if (v.aspectRatio !== undefined) P.aspectRatio = v.aspectRatio;
  if (v.layout !== undefined) {
    const L = {};
    if (v.layout.direction) L.direction = v.layout.direction;
    if (v.layout.cell) L.cell = checkUDim2(v.layout.cell, "layout.cell", id);
    if (v.layout.gap) L.gap = checkUDim2(v.layout.gap, "layout.gap", id);
    if (v.layout.padding !== undefined) L.padding = resolveNum(v.layout.padding, "spacing", id + ".layout.padding");
    P.layout = L;
  }
  return P;
}

/* résout un noeud (tokens -> valeurs) ; alimente preview ET lua */
function resolveNode(node, ctx, parentHasLayout) {
  const id = (ctx ? ctx + " > " : "") + (node.name || "(sans nom)");
  if (!node.type || !TYPES[node.type]) errors.push(id + " : `type` invalide `" + node.type + "`.");
  if (!node.name) errors.push(id + " : `name` requis.");

  const r = { type: node.type, name: node.name };
  r.size = checkUDim2(node.size, "size", id);
  r.position = checkUDim2(node.position, "position", id);
  if (node.anchor != null) {
    if (!Array.isArray(node.anchor) || node.anchor.length !== 2) errors.push(id + " : `anchor` doit être [x,y].");
    else r.anchor = node.anchor;
  }
  if (node.rotation) r.rotation = node.rotation;
  if (node.fill !== undefined) r.fill = resolveColor(node.fill, id + ".fill");
  if (node.transparency != null) r.transparency = node.transparency;
  if (node.visible === false) r.visible = false;
  if (node.clip) r.clip = true;
  if (node.autoSize) r.autoSize = node.autoSize;
  if (node.active) r.active = true;
  if (node.zindex != null) r.zindex = node.zindex;
  if (node.order != null) r.order = node.order;
  if (node.groupTransparency != null) r.groupTransparency = node.groupTransparency;
  if (node.autoButtonColor === false) r.autoButtonColor = false;

  if (node.corner != null) {
    if (typeof node.corner === "string" || typeof node.corner === "number")
      r.corner = resolveNum(node.corner, "radius", id + ".corner");
    else if (Array.isArray(node.corner)) r.corner = node.corner;
  }
  if (node.stroke) r.stroke = {
    color: resolveColor(node.stroke.color ?? "$stroke", id + ".stroke.color") || [0,0,0],
    thickness: resolveNum(node.stroke.thickness ?? 2, "stroke", id + ".stroke.thickness"),
    transparency: node.stroke.transparency || 0,
  };
  if (node.gradient) r.gradient = {
    colors: (node.gradient.colors || []).map((c,i) => resolveColor(c, id + ".gradient[" + i + "]")),
    rotation: node.gradient.rotation || 0,
    transparency: node.gradient.transparency || 0,
  };
  if (node.padding != null) {
    const p = node.padding;
    if (Array.isArray(p)) r.padding = p.map((x,i) => resolveNum(x, "spacing", id + ".padding[" + i + "]"));
    else { const n = resolveNum(p, "spacing", id + ".padding"); r.padding = [n,n,n,n]; }
    if (r.padding.length !== 4) { errors.push(id + " : `padding` doit être [t,r,b,l] ou une valeur unique."); r.padding = [0,0,0,0]; }
  }
  if (node.aspectRatio != null) r.aspectRatio = node.aspectRatio;
  if (node.maxSize) r.maxSize = node.maxSize;
  if (node.minSize) r.minSize = node.minSize;
  if (node.shadow !== undefined) {
    if (node.shadow === true) r.shadow = true;
    else if (node.shadow) r.shadow = {
      color: node.shadow.color ? resolveColor(node.shadow.color, id + ".shadow") : undefined,
      transparency: node.shadow.transparency, size: node.shadow.size, y: node.shadow.y,
    };
  }
  if (node.variants) {
    r.variants = {};
    for (const bp of Object.keys(node.variants)) r.variants[bp] = resolvePartial(node.variants[bp], id + "@" + bp);
  }

  if (node.layout) {
    const L = node.layout, R = { type: L.type === "grid" ? "grid" : "list" };
    if (R.type === "grid") {
      R.cell = checkUDim2(L.cell || [0,100,0,100], "layout.cell", id);
      R.gap = checkUDim2(L.gap || [0,0,0,0], "layout.gap", id);
      R.align = L.align || "left"; R.fillDir = L.fillDir || "horizontal";
    } else {
      R.direction = L.direction || "vertical";
      R.padding = resolveNum(L.padding ?? 0, "spacing", id + ".layout.padding");
      R.align = L.align || "left"; R.vAlign = L.vAlign || "top";
      if (L.wraps) R.wraps = true; R.sort = L.sort || "layout";
    }
    r.layout = R;
  }

  if (node.scroll) r.scroll = {
    direction: node.scroll.direction || "y",
    canvas: checkUDim2(node.scroll.canvas || [0,0,0,0], "scroll.canvas", id),
    auto: node.scroll.auto || "none",
    barThickness: node.scroll.barThickness ?? 8,
  };

  // texte
  if (node.text != null) r.text = String(node.text);
  if (node.placeholder != null) r.placeholder = String(node.placeholder);
  if (node.font != null) r.font = resolveFont(node.font, id + ".font");
  if (node.textColor != null) r.textColor = resolveColor(node.textColor, id + ".textColor");
  if (node.textSize != null) r.textSize = resolveNum(node.textSize, "text", id + ".textSize");
  if (node.textScaled) r.textScaled = true;
  if (node.textWrapped != null) r.textWrapped = node.textWrapped;
  if (node.textTruncate) r.textTruncate = true;
  if (node.textAlign) r.textAlign = node.textAlign;
  if (node.textVAlign) r.textVAlign = node.textVAlign;
  if (node.richText) r.richText = true;
  if (node.textTransparency != null) r.textTransparency = node.textTransparency;
  if (node.textStroke) r.textStroke = {
    color: resolveColor(node.textStroke.color ?? "$black", id + ".textStroke") || [0,0,0],
    transparency: node.textStroke.transparency || 0,
  };

  // image
  if (node.image != null) r.image = node.image;
  if (node.scaleType) r.scaleType = node.scaleType;
  if (node.imageColor != null) r.imageColor = resolveColor(node.imageColor, id + ".imageColor");
  if (node.imageTransparency != null) r.imageTransparency = node.imageTransparency;
  if (node.slice) r.slice = node.slice;
  if (node.tileSize) r.tileSize = node.tileSize;
  // previewImage : chemin d'un fichier LOCAL, relatif au preview.html, que SEULE la
  // maquette lit (le Lua ne le voit jamais). Un `rbxassetid` ne s'affiche pas en
  // HTML : sans ce champ, une texture de fond ne se juge qu'en jeu — exactement le
  // genre d'ecart qui fait perdre des allers-retours.
  if (node.previewImage) r.previewImage = node.previewImage;
  // previewOnly : le noeud n'existe QUE dans la maquette (ex. cartes de demo d'une
  // grille que le controleur peuple en jeu — sans elles, la maquette d'un inventaire
  // est un panneau vide impossible a juger). build.lua le saute entierement, lui et
  // ses enfants : rien ne part dans Studio.
  if (node.previewOnly) r.previewOnly = true;

  // avertissements
  const isText = r.text != null, isImg = r.image != null;
  if (!r.size && !parentHasLayout && !isText && !isImg && node.name !== undefined)
    warnings.push(id + " : aucune `size` et pas sous un layout — le noeud sera de taille nulle (invisible).");

  r.children = (node.children || []).map(ch => resolveNode(ch, id, !!node.layout));
  return r;
}

if (!ui.name || typeof ui.name !== "string") errors.push("`name` (nom de la ScreenGui) requis à la racine.");
if (!ui.root || typeof ui.root !== "object") errors.push("`root` (noeud racine) requis.");

const resolvedRoot = ui.root ? resolveNode(ui.root, "", false) : null;

if (errors.length) { console.error("✗ ui.json invalide :\n  - " + errors.join("\n  - ")); process.exit(1); }

/* ------------------------------------------- GOUTTIERE DE CONTOUR (controle)
 * « Le T de TON SAC est coupe, le D de DPS TOTAL est coupe » — retour proprio du
 * 20/08, sur trois ecrans a la fois. C'est LA faute la plus repetee de la DA,
 * parce que le contour est INVISIBLE dans le JSON : un contour de glyphes
 * (UIStroke Contextual) deborde de `thickness` px TOUT AUTOUR de la boite du
 * texte. Trois controles, du plus grave au plus sournois :
 *
 *  1. LA BOITE EST PLUS COURTE QUE SON TEXTE + SON CONTOUR. Roblox ne clippe pas
 *     — le contour deborde donc sur les voisins, et la premiere valeur un peu
 *     plus longue ecrite par le controleur sort de la boite.
 *  2. UN CONTENEUR QUI DEFILE (ScrollingFrame, CanvasGroup) SANS GOUTTIERE. Lui
 *     clippe pour de vrai, et rase le contour du premier et du dernier element.
 *     Le remede est un `padding` — c'est REGLE_SCROLL_PADDING.
 *  3. UN TEXTE CONTOURE COLLE AU BORD D'UNE CARTE `clip: true`. Ici le padding
 *     serait le MAUVAIS remede (la vignette 3D doit remplir la carte, regle 13) :
 *     c'est le TEXTE qu'on rentre de `contour + 2` px.
 *
 * A NE PAS CONFONDRE avec ce que la maquette faisait jusqu'au 20/08 : elle
 * clippait le texte sur sa propre boite (`textTruncate` -> overflow hidden), ce
 * que Roblox ne fait JAMAIS — TextTruncate raccourcit la chaine. Corrige dans
 * viewer.html ; ne pas le reintroduire en croyant bien faire.
 */
function controlerGouttieres(racine) {
  const estTexte = (n) => n.text != null || n.placeholder != null;
  // contour de GLYPHES seulement : sur un noeud rempli, `stroke` est un Border.
  const contourDe = (n) => {
    if (!estTexte(n)) return 0;
    if (n.stroke && !n.fill && !n.gradient) return n.stroke.thickness;
    if (n.textStroke) return 1.5;
    return 0;
  };
  const defile = (n) => !!(n.scroll || n.type === "CanvasGroup");
  const clippe = (n) => !!(n.clip || defile(n));

  // Distance connue entre un bord du noeud et le meme bord du parent, en px.
  // `null` = indeterminee (le bord depend d'une part en scale) : on ne dit rien
  // plutot que de crier au loup.
  function distances(n) {
    const p = n.position || [0, 0, 0, 0], t = n.size || [0, 0, 0, 0];
    const a = n.anchor || [0, 0];
    const d = { gauche: null, droite: null, haut: null, bas: null };
    // horizontal
    if (p[0] === 0 && a[0] === 0 && t[0] === 0) d.gauche = p[1];
    if (p[0] === 1 && a[0] === 1 && t[0] === 0) d.droite = -p[1];
    if (p[0] === 0 && a[0] === 0 && t[0] === 1) { d.gauche = p[1]; d.droite = -(p[1] + t[1]); }
    if (p[0] === 0.5 && a[0] === 0.5 && t[0] === 1) { d.gauche = -t[1] / 2 + p[1]; d.droite = -t[1] / 2 - p[1]; }
    // vertical
    if (p[2] === 0 && a[1] === 0 && t[2] === 0) d.haut = p[3];
    if (p[2] === 1 && a[1] === 1 && t[2] === 0) d.bas = -p[3];
    if (p[2] === 0 && a[1] === 0 && t[2] === 1) { d.haut = p[3]; d.bas = -(p[3] + t[3]); }
    return d;
  }

  (function marcher(n, parent) {
    const t = contourDe(n);

    // 1. la boite est-elle assez haute pour le texte ET son contour ?
    if (t > 0 && n.size && n.size[2] === 0) {
      const h = n.size[3], corps = n.textSize || 18;
      const mini = Math.ceil(corps + 2 * t + 1);
      if (h > 0 && h < mini) warnings.push(
        `${n.name} : boite de ${h} px pour un texte de ${corps} px contoure a ${t} px — `
        + `il en faut ${mini}. Le contour deborde sur les voisins, et le premier libelle `
        + `plus long sortira de la boite.`);
    }

    // 3. texte colle au bord d'un conteneur qui clippe
    if (t > 0 && parent && clippe(parent)) {
      const g = Math.ceil(t) + 2, pad = parent.padding || [0, 0, 0, 0];
      const d = distances(n);
      const serres = [];
      if (d.gauche != null && d.gauche + pad[3] < g) serres.push(`gauche ${d.gauche + pad[3]} px`);
      if (d.droite != null && d.droite + pad[1] < g) serres.push(`droite ${d.droite + pad[1]} px`);
      if (d.haut != null && d.haut + pad[0] < g) serres.push(`haut ${d.haut + pad[0]} px`);
      if (d.bas != null && d.bas + pad[2] < g) serres.push(`bas ${d.bas + pad[2]} px`);
      if (serres.length) warnings.push(
        `${parent.name} > ${n.name} : texte contoure a ${t} px colle au bord d'un conteneur `
        + `qui CLIPPE (${serres.join(", ")}) — il faut ${g} px. Le contour sera rase net.`);
    }

    // 2. conteneur qui defile sans gouttiere (le padding EST le remede)
    if (defile(n)) {
      let max = 0;
      (function scan(x, prof) {
        if (x !== n) max = Math.max(max, contourDe(x) || (estTexte(x) ? 0 : (x.stroke ? x.stroke.thickness : 0)));
        if (prof < 2) (x.children || []).forEach(c => scan(c, prof + 1));
      })(n, 0);
      if (max > 0) {
        const g = Math.ceil(max) + 2, pad = n.padding || [0, 0, 0, 0];
        const cotes = [["haut", pad[0]], ["droite", pad[1]], ["bas", pad[2]], ["gauche", pad[3]]]
          .filter(([, v]) => v < g).map(([c, v]) => `${c} ${v}`);
        if (cotes.length) warnings.push(
          `${n.name} : ${n.scroll ? "ScrollingFrame" : "CanvasGroup"} sans gouttiere (${cotes.join(", ")}) `
          + `pour un contour de ${max} px — poser \`padding: [${g}, ${g}, ${g}, ${g}]\` (REGLE_SCROLL_PADDING).`);
      }
    }

    (n.children || []).forEach(c => marcher(c, n));
  })(racine, null);
}
if (resolvedRoot) controlerGouttieres(resolvedRoot);

const resolved = {
  name: ui.name,
  ignoreGuiInset: !!ui.ignoreGuiInset,
  resetOnSpawn: ui.resetOnSpawn ?? false,
  displayOrder: ui.displayOrder ?? 0,
  enabled: ui.enabled ?? true,
  root: resolvedRoot,
};

/* ---------------------------------------------------------- preview.html */
const template = readFileSync(join(SKILL_DIR, "templates", "viewer.html"), "utf8");
let html = template.split("__UI_JSON__").join(JSON.stringify(resolved));
html = html.split("__UI_NAME__").join(ui.name);
writeFileSync(join(outDir, "preview.html"), html);

/* -------------------------------------------------------------- build.lua */
const fmt = n => { const r = Math.round(n * 1000) / 1000; return Object.is(r, -0) ? "0" : String(r); };
const luaStr = s => '"' + String(s).replace(/\\/g, "\\\\").replace(/"/g, '\\"').replace(/\n/g, "\\n") + '"';
const c3 = c => "Color3.fromRGB(" + c[0] + ", " + c[1] + ", " + c[2] + ")";
const udim2 = v => "UDim2.new(" + v.map(fmt).join(", ") + ")";
const XA = { left:"Left", center:"Center", right:"Right" };
const YA = { top:"Top", center:"Center", bottom:"Bottom" };

let counter = 0;
let hasResponsive = false;
const lines = [];
function emit(s) { lines.push(s); }

// ombre douce : ImageLabel 9-slice, frere place AVANT le noeud (rend derriere).
// Expansion symetrique fidele pour un noeud a anchor centre.
function emitShadow(node, parentVar) {
  const sh = node.shadow === true ? {} : node.shadow;
  const c = sh.color || [24, 40, 66], t = sh.transparency != null ? sh.transparency : 0.55;
  const y = sh.y != null ? sh.y : 6, size = sh.size != null ? sh.size : 26;
  const [sx, ox, sy, oy] = node.size || [0, 0, 0, 0];
  const [px, pox, py, poy] = node.position || [0, 0, 0, 0];
  const [ax, ay] = node.anchor || [0, 0];
  emit(`\tdo local m = Instance.new("ImageLabel") m.Name = "Shadow" m.BackgroundTransparency = 1` +
    ` m.Image = "rbxassetid://6014261993" m.ScaleType = Enum.ScaleType.Slice m.SliceCenter = Rect.new(49, 49, 450, 450)` +
    ` m.ImageColor3 = ${c3(c)} m.ImageTransparency = ${fmt(t)}` +
    ` m.Size = UDim2.new(${fmt(sx)}, ${fmt(ox + size * 2)}, ${fmt(sy)}, ${fmt(oy + size * 2)})` +
    ` m.Position = UDim2.new(${fmt(px)}, ${fmt(pox)}, ${fmt(py)}, ${fmt(poy + y)})` +
    // L'ombre est un FRERE dimensionne en SCALE : sans cette contrainte elle ignore
    // le UISizeConstraint du noeud et deborde. Vu en jeu sur SettingsGUI — panneau
    // plafonne a 520x340, ombre a 826x548 : un gros bloc gris autour du cadre.
    ((node.maxSize || node.minSize)
      ? ` do local c = Instance.new("UISizeConstraint")` +
        (node.minSize ? ` c.MinSize = Vector2.new(${fmt(node.minSize[0] + size * 2)}, ${fmt(node.minSize[1] + size * 2)})` : ``) +
        (node.maxSize ? ` c.MaxSize = Vector2.new(${fmt(node.maxSize[0] + size * 2)}, ${fmt(node.maxSize[1] + size * 2)})` : ``) +
        ` c.Parent = m end`
      : ``) +
    ` m.AnchorPoint = Vector2.new(${fmt(ax)}, ${fmt(ay)}) m.ZIndex = ${node.zindex || 1} m.Parent = ${parentVar} end`);
}

// transforme les variantes resolues en structure JSON consommee par le controleur Lua
function variantsForLua(vars) {
  const out = {};
  for (const bp of Object.keys(vars)) {
    const s = vars[bp], o = {};
    if (s.size) o.size = s.size;
    if (s.position) o.position = s.position;
    if (s.anchor) o.anchor = s.anchor;
    if (s.visible !== undefined) o.visible = s.visible;
    if (s.transparency !== undefined) o.transparency = s.transparency;
    if (s.layout) {
      const L = {};
      if (s.layout.direction) L.dir = s.layout.direction === "horizontal" ? "Horizontal" : "Vertical";
      if (s.layout.cell) L.cell = s.layout.cell;
      if (s.layout.gap) L.gap = s.layout.gap;
      if (s.layout.padding !== undefined) L.padding = s.layout.padding;
      o.layout = L;
    }
    out[bp] = o;
  }
  return out;
}

function buildNode(node, parentVar) {
  if (node.shadow) emitShadow(node, parentVar);
  // N[k] plutot qu'un `local nK` par noeud : Luau plafonne une fonction a 200
  // registres locaux, et un ecran riche (labo : 211 instances) depasse. La table
  // ne coute qu'un seul local, quel que soit le nombre de noeuds.
  const v = "N[" + (++counter) + "]";
  emit("\t" + v + " = Instance.new(" + luaStr(TYPES[node.type]) + ")");
  emit("\t" + v + ".Name = " + luaStr(node.name));
  if (node.size) emit("\t" + v + ".Size = " + udim2(node.size));
  if (node.position) emit("\t" + v + ".Position = " + udim2(node.position));
  if (node.anchor) emit("\t" + v + ".AnchorPoint = Vector2.new(" + node.anchor.map(fmt).join(", ") + ")");
  if (node.rotation) emit("\t" + v + ".Rotation = " + fmt(node.rotation));
  // fond
  if (node.fill === null) emit("\t" + v + ".BackgroundTransparency = 1");
  else if (node.fill) {
    emit("\t" + v + ".BackgroundColor3 = " + c3(node.fill));
    if (node.transparency) emit("\t" + v + ".BackgroundTransparency = " + fmt(node.transparency));
  } else if (node.transparency != null) emit("\t" + v + ".BackgroundTransparency = " + fmt(node.transparency));
  emit("\t" + v + ".BorderSizePixel = 0");
  if (node.visible === false) emit("\t" + v + ".Visible = false");
  if (node.clip) emit("\t" + v + ".ClipsDescendants = true");
  if (node.autoSize) emit("\t" + v + ".AutomaticSize = Enum.AutomaticSize." + ({x:"X",y:"Y",xy:"XY"}[node.autoSize] || "Y"));
  if (node.active) emit("\t" + v + ".Active = true");
  if (node.zindex != null) emit("\t" + v + ".ZIndex = " + node.zindex);
  if (node.order != null) emit("\t" + v + ".LayoutOrder = " + node.order);
  if (node.autoButtonColor === false) emit("\t" + v + ".AutoButtonColor = false");
  if (node.type === "CanvasGroup" && node.groupTransparency != null)
    emit("\t" + v + ".GroupTransparency = " + fmt(node.groupTransparency));

  // texte
  if (node.text != null) emit("\t" + v + ".Text = " + luaStr(node.text));
  if (node.placeholder != null) emit("\t" + v + ".PlaceholderText = " + luaStr(node.placeholder));
  if (node.font) emit("\t" + v + ".Font = Enum.Font." + node.font);
  if (node.textColor) emit("\t" + v + ".TextColor3 = " + c3(node.textColor));
  if (node.textScaled) emit("\t" + v + ".TextScaled = true");
  else if (node.textSize != null) emit("\t" + v + ".TextSize = " + node.textSize);
  if (node.textWrapped != null) emit("\t" + v + ".TextWrapped = " + (node.textWrapped ? "true" : "false"));
  if (node.textTruncate) emit("\t" + v + ".TextTruncate = Enum.TextTruncate.AtEnd");
  if (node.textAlign) emit("\t" + v + ".TextXAlignment = Enum.TextXAlignment." + XA[node.textAlign]);
  if (node.textVAlign) emit("\t" + v + ".TextYAlignment = Enum.TextYAlignment." + YA[node.textVAlign]);
  if (node.richText) emit("\t" + v + ".RichText = true");
  if (node.textTransparency) emit("\t" + v + ".TextTransparency = " + fmt(node.textTransparency));
  if (node.textStroke) {
    emit("\t" + v + ".TextStrokeColor3 = " + c3(node.textStroke.color));
    emit("\t" + v + ".TextStrokeTransparency = " + fmt(node.textStroke.transparency));
  }

  // image
  if (node.image != null) emit("\t" + v + ".Image = " + luaStr(node.image));
  if (node.scaleType) emit("\t" + v + ".ScaleType = Enum.ScaleType." +
    ({fit:"Fit",stretch:"Stretch",slice:"Slice",tile:"Tile"}[node.scaleType] || "Stretch"));
  if (node.imageColor) emit("\t" + v + ".ImageColor3 = " + c3(node.imageColor));
  if (node.imageTransparency) emit("\t" + v + ".ImageTransparency = " + fmt(node.imageTransparency));
  if (node.slice) { emit("\t" + v + ".SliceCenter = Rect.new(" + node.slice.join(", ") + ")"); }
  if (node.tileSize) emit("\t" + v + ".TileSize = " + udim2(node.tileSize));

  // scrolling
  if (node.scroll) {
    emit("\t" + v + ".CanvasSize = " + udim2(node.scroll.canvas));
    emit("\t" + v + ".ScrollBarThickness = " + node.scroll.barThickness);
    const AUTO = { none:"None", x:"X", y:"Y", xy:"XY" };
    if (node.scroll.auto !== "none") emit("\t" + v + ".AutomaticCanvasSize = Enum.AutomaticSize." + AUTO[node.scroll.auto]);
  }

  emit("\t" + v + ".Parent = " + parentVar);
  if (node.variants) {
    hasResponsive = true;
    emit("\t" + v + ':SetAttribute("HResV", ' + luaStr(JSON.stringify(variantsForLua(node.variants))) + ")");
  }

  // modificateurs (instances enfants)
  if (node.corner != null) {
    const [sc, off] = Array.isArray(node.corner) ? node.corner : [0, node.corner];
    emit("\tdo local m = Instance.new(\"UICorner\") m.CornerRadius = UDim.new(" + fmt(sc) + ", " + fmt(off) + ") m.Parent = " + v + " end");
  }
  // Border suit la geometrie du FOND : sur un label sans fond, Roblox ne dessine
  // alors rien du tout, alors que la preview y montre un contour de glyphes (voir
  // viewer.html, meme condition). Contextual est ce qui rend les deux identiques.
  if (node.stroke) {
    const isTextNode = node.text != null || node.placeholder != null;
    const mode = (isTextNode && !node.fill && !node.gradient) ? "Contextual" : "Border";
    emit("\tdo local m = Instance.new(\"UIStroke\") m.Color = " + c3(node.stroke.color) +
      " m.Thickness = " + fmt(node.stroke.thickness) + " m.Transparency = " + fmt(node.stroke.transparency) +
      " m.ApplyStrokeMode = Enum.ApplyStrokeMode." + mode + " m.Parent = " + v + " end");
  }
  if (node.gradient) {
    const kps = node.gradient.colors.map((c,i) => "ColorSequenceKeypoint.new(" +
      fmt(node.gradient.colors.length === 1 ? 0 : i/(node.gradient.colors.length-1)) + ", " + c3(c) + ")").join(", ");
    let g = "\tdo local m = Instance.new(\"UIGradient\") m.Color = ColorSequence.new({" + kps + "})" +
      " m.Rotation = " + fmt(node.gradient.rotation);
    if (Array.isArray(node.gradient.transparency)) {
      const ts = node.gradient.transparency.map((t,i) => "NumberSequenceKeypoint.new(" +
        fmt(node.gradient.transparency.length === 1 ? 0 : i/(node.gradient.transparency.length-1)) + ", " + fmt(t) + ")").join(", ");
      g += " m.Transparency = NumberSequence.new({" + ts + "})";
    } else if (node.gradient.transparency) g += " m.Transparency = NumberSequence.new(" + fmt(node.gradient.transparency) + ")";
    emit(g + " m.Parent = " + v + " end");
  }
  if (node.padding) { const [t,r,b,l] = node.padding;
    emit("\tdo local m = Instance.new(\"UIPadding\") m.PaddingTop = UDim.new(0," + t + ") m.PaddingRight = UDim.new(0," + r +
      ") m.PaddingBottom = UDim.new(0," + b + ") m.PaddingLeft = UDim.new(0," + l + ") m.Parent = " + v + " end"); }
  if (node.aspectRatio != null)
    emit("\tdo local m = Instance.new(\"UIAspectRatioConstraint\") m.AspectRatio = " + fmt(node.aspectRatio) + " m.Parent = " + v + " end");
  if (node.maxSize || node.minSize) {
    let m = "\tdo local m = Instance.new(\"UISizeConstraint\")";
    if (node.minSize) m += " m.MinSize = Vector2.new(" + fmt(node.minSize[0]) + ", " + fmt(node.minSize[1]) + ")";
    if (node.maxSize) m += " m.MaxSize = Vector2.new(" + fmt(node.maxSize[0]) + ", " + fmt(node.maxSize[1]) + ")";
    emit(m + " m.Parent = " + v + " end");
  }
  if (node.layout) {
    const L = node.layout;
    if (L.type === "grid") {
      emit("\tdo local m = Instance.new(\"UIGridLayout\") m.CellSize = " + udim2(L.cell) +
        " m.CellPadding = " + udim2(L.gap) + " m.HorizontalAlignment = Enum.HorizontalAlignment." + XA[L.align] +
        " m.SortOrder = Enum.SortOrder.LayoutOrder m.FillDirection = Enum.FillDirection." +
        (L.fillDir === "vertical" ? "Vertical" : "Horizontal") + " m.Parent = " + v + " end");
    } else {
      let m = "\tdo local m = Instance.new(\"UIListLayout\") m.FillDirection = Enum.FillDirection." +
        (L.direction === "horizontal" ? "Horizontal" : "Vertical") +
        " m.Padding = UDim.new(0, " + L.padding + ")" +
        " m.HorizontalAlignment = Enum.HorizontalAlignment." + XA[L.align] +
        " m.VerticalAlignment = Enum.VerticalAlignment." + YA[L.vAlign] +
        " m.SortOrder = Enum.SortOrder." + (L.sort === "name" ? "Name" : "LayoutOrder");
      if (L.wraps) m += " m.Wraps = true";
      emit(m + " m.Parent = " + v + " end");
    }
  }

  for (const ch of (node.children || [])) if (!ch.previewOnly) buildNode(ch, v);
  return v;
}

emit(`--------------------------------------------------------------------
-- ${ui.name} — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = ${luaStr(ui.name)}

if CONFIG.REPLACE_EXISTING then
	local old = CONFIG.PARENT:FindFirstChild(GUI_NAME)
	if old then old:Destroy() end
end

local gui = Instance.new("ScreenGui")
gui.Name = GUI_NAME
gui.ResetOnSpawn = ${resolved.resetOnSpawn ? "true" : "false"}
gui.IgnoreGuiInset = ${resolved.ignoreGuiInset ? "true" : "false"}
gui.DisplayOrder = ${resolved.displayOrder}
gui.Enabled = ${resolved.enabled ? "true" : "false"}
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local N = {}  -- une table d'instances plutot que 200+ locals (plafond Luau)
`);

buildNode(resolvedRoot, "gui");

let nodeCount = 0; (function count(n){ if (n.previewOnly) return; nodeCount++; (n.children||[]).forEach(count); })(resolvedRoot);

if (hasResponsive) {
  const controller = `-- HResController : applique les surcharges responsives (attribut HResV) selon le
-- viewport (breakpoint : portrait / phone / tablet / desktop). Genere par HyperUI.
local HttpService = game:GetService("HttpService")
local gui = script.Parent
local cam = workspace.CurrentCamera

local function bpFor(vp)
	local w, h = vp.X, vp.Y
	if h > w then return "portrait" elseif w < 760 then return "phone" elseif w < 1120 then return "tablet" else return "desktop" end
end
local function ud(a) return UDim2.new(a[1], a[2], a[3], a[4]) end

local reg = {}
for _, inst in ipairs(gui:GetDescendants()) do
	local raw = inst:GetAttribute("HResV")
	if raw then
		local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if ok then
			local ll = inst:FindFirstChildOfClass("UIListLayout")
			local gl = inst:FindFirstChildOfClass("UIGridLayout")
			local base = { Size = inst.Size, Position = inst.Position, AnchorPoint = inst.AnchorPoint,
				Visible = inst.Visible, BackgroundTransparency = inst.BackgroundTransparency }
			if ll then base.llDir, base.llPad = ll.FillDirection, ll.Padding end
			if gl then base.glCell, base.glPad = gl.CellSize, gl.CellPadding end
			reg[#reg + 1] = { inst = inst, data = data, base = base, ll = ll, gl = gl }
		end
	end
end

local function apply(bp)
	for _, e in ipairs(reg) do
		local i, b = e.inst, e.base
		i.Size, i.Position, i.AnchorPoint = b.Size, b.Position, b.AnchorPoint
		i.Visible, i.BackgroundTransparency = b.Visible, b.BackgroundTransparency
		if e.ll then e.ll.FillDirection, e.ll.Padding = b.llDir, b.llPad end
		if e.gl then e.gl.CellSize, e.gl.CellPadding = b.glCell, b.glPad end
		local ov = e.data[bp]
		if ov then
			if ov.size then i.Size = ud(ov.size) end
			if ov.position then i.Position = ud(ov.position) end
			if ov.anchor then i.AnchorPoint = Vector2.new(ov.anchor[1], ov.anchor[2]) end
			if ov.visible ~= nil then i.Visible = ov.visible end
			if ov.transparency then i.BackgroundTransparency = ov.transparency end
			if ov.layout then
				if e.ll then
					if ov.layout.dir then e.ll.FillDirection = Enum.FillDirection[ov.layout.dir] end
					if ov.layout.padding then e.ll.Padding = UDim.new(0, ov.layout.padding) end
				end
				if e.gl then
					if ov.layout.cell then e.gl.CellSize = ud(ov.layout.cell) end
					if ov.layout.gap then e.gl.CellPadding = ud(ov.layout.gap) end
				end
			end
		end
	end
end

local last
local function upd()
	local bp = bpFor(cam.ViewportSize)
	if bp ~= last then last = bp apply(bp) end
end
cam:GetPropertyChangedSignal("ViewportSize"):Connect(upd)
task.defer(upd)
`;
  if (controller.includes("]==]")) { console.error("✗ Controleur responsive contient ]==]"); process.exit(1); }
  emit(`
local resp = Instance.new("LocalScript")
resp.Name = "HResController"
resp.Source = [==[
${controller}]==]
resp.Parent = gui`);
}

if (ui.controller) {
  const ctrlPath = join(outDir, ui.controller);
  if (!existsSync(ctrlPath)) { console.error("✗ controller introuvable : " + ctrlPath); process.exit(1); }
  const ctrlSrc = readFileSync(ctrlPath, "utf8");
  if (ctrlSrc.includes("]==]")) { console.error("✗ Le controller contient `]==]` — impossible de l'embarquer."); process.exit(1); }
  const cls = ui.controllerServer ? "Script" : "LocalScript";
  emit(`
local ctrl = Instance.new(${luaStr(cls)})
ctrl.Name = ${luaStr(ui.controllerName || "IndexController")}
ctrl.Source = [==[
${ctrlSrc}]==]
ctrl.Parent = gui`);
}

emit(`
gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, ${nodeCount}))`);

writeFileSync(join(outDir, "build.lua"), lines.join("\n") + "\n");

/* ----------------------------------------------------------------- rapport */
console.log("✓ " + ui.name + " — " + nodeCount + " instances GUI");
console.log("  → " + join(outDir, "preview.html"));
console.log("  → " + join(outDir, "build.lua"));
if (warnings.length) console.log("⚠ Avertissements :\n  - " + warnings.join("\n  - "));
