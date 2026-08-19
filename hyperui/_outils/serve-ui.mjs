#!/usr/bin/env node
/**
 * serve-ui — sert le dossier hyperui/ sur 127.0.0.1:8766, le temps d'installer un
 * ecran dans Studio.
 *
 * POURQUOI : un `build.lua` d'ecran pese des dizaines de Ko. Le coller dans la barre
 * de commande marche, mais le transporter par HTTP evite de le manipuler a la main
 * et permet de reinstaller un ecran d'une ligne. C'est le meme principe que
 * hyperblox/_outils/serve.mjs (qui sert les model.json sur le port 8765) : on ne
 * choisit pas le meme port pour pouvoir faire tourner les deux en meme temps.
 *
 *   node hyperui/_outils/serve-ui.mjs
 *
 * puis dans Studio (barre de commande ou MCP execute_luau) :
 *
 *   local H = game:GetService("HttpService")
 *   loadstring(H:GetAsync("http://127.0.0.1:8766/settings/build.lua"))()
 *
 * `loadstring` doit etre disponible (ServerScriptService.LoadStringEnabled) et
 * HttpService.HttpEnabled a true. A defaut : coller le build.lua a la main.
 *
 * Les chemins sont resolus depuis ce script (import.meta.url), pas depuis le
 * repertoire courant : on peut donc le lancer de n'importe ou.
 */
import { createServer } from "node:http";
import { readFileSync, existsSync, statSync } from "node:fs";
import { join, dirname, normalize, sep } from "node:path";
import { fileURLToPath } from "node:url";

const RACINE = dirname(dirname(fileURLToPath(import.meta.url))); // hyperui/
const PORT = Number(process.argv[2] || 8766);

const TYPES = { ".lua": "text/plain; charset=utf-8", ".json": "application/json; charset=utf-8",
  ".html": "text/html; charset=utf-8", ".png": "image/png" };

// Deux racines : `/...` sert hyperui/, et `/assets/...` sert assets/ du depot.
// C'est ce qui permet d'uploader une texture d'UI (MCP upload_image ne prend que
// des URL http) sans la deplacer hors de assets/, ou vivent les sources graphiques.
const RACINE_ASSETS = join(dirname(RACINE), "assets");

createServer((req, res) => {
  // normalize + refus de `..` : le serveur ne sort jamais de hyperui/
  const rel = normalize(decodeURIComponent(req.url.split("?")[0])).replace(/^[\\/]+/, "");
  const versAssets = rel.startsWith("assets" + sep) || rel.startsWith("assets/");
  const racine = versAssets ? RACINE_ASSETS : RACINE;
  const cible = versAssets ? join(RACINE_ASSETS, rel.slice(7)) : join(RACINE, rel);
  if (!cible.startsWith(racine) || !existsSync(cible) || !statSync(cible).isFile()) {
    res.writeHead(404, { "content-type": "text/plain" });
    res.end("404 " + rel);
    console.log("404", rel);
    return;
  }
  const ext = cible.slice(cible.lastIndexOf("."));
  const corps = readFileSync(cible);
  res.writeHead(200, { "content-type": TYPES[ext] || "application/octet-stream", "content-length": corps.length });
  res.end(corps);
  console.log("200", rel, corps.length + " o");
}).listen(PORT, "127.0.0.1", () => {
  console.log(`hyperui servi sur http://127.0.0.1:${PORT}/  (racine : ${RACINE})`);
  console.log(`exemple : loadstring(game:GetService("HttpService"):GetAsync("http://127.0.0.1:${PORT}/settings/build.lua"))()`);
});
