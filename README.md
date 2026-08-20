# HyperUI

**Interface Roblox → maquette HTML → ScreenGui.** Un skill [Claude Code](https://claude.com/claude-code)
pour concevoir des interfaces Roblox au style cartoon des gros simulateurs :
un `ui.json` (arbre d'instances GUI) est la **source de vérité**, un
`preview.html` autonome sert de maquette à valider dans le navigateur
(viewport Roblox simulé, sélecteur d'appareil desktop/tablette/téléphone,
inspecteur au clic), et un `build.lua` généré depuis le même JSON construit la
ScreenGui dans Studio. **Ce que la maquette montre est ce que Studio construit.**

| Paramètres | Bonus quotidien | Temps de jeu |
| --- | --- | --- |
| ![settings](hyperui/settings/shot-desktop.png) | ![quotidien](hyperui/quotidien/shot-desktop.png) | ![playtime](hyperui/playtime/shot-desktop.png) |

**Ce que ça donne à l'échelle d'un jeu entier** — les 18 écrans de Monster
Harvest, tous sortis du même `theme.json` :

![La planche des 18 écrans](skill/examples/planche-desktop.png)

La planche vit dans `skill/examples/`, avec sa version téléphone portrait et
l'index de ce dont chaque écran est la référence. Ce dépôt en publie sept en
entier (`hyperui/` ci-dessous) ; les autres appartiennent au jeu.

## Contenu du dépôt

```
skill/          ← le skill Claude Code : à copier dans .claude/skills/hyperui/
  SKILL.md         workflow complet (cadrer → composer → vérifier → valider → construire)
  theme.json       design tokens partagés (rôles : panel/surface/well/label) + recettes de la DA
  references/      ui-schema.md (schéma JSON), design-system.md (mapping Roblox↔CSS,
                   responsive), components.md (templates + règles du style)
  scripts/         build.mjs : ui.json → preview.html + build.lua (validation ET
                   contrôle des gouttières de contour — voir plus bas)
  templates/       viewer.html : la maquette (polices Luckiest Guy / Fredoka One embarquées)
  examples/        la planche des 18 écrans (desktop + portrait) et son index

hyperui/        ← organisation type d'un projet + les écrans de référence
  _outils/serve-ui.mjs   sert hyperui/ en HTTP : installer un écran dans Studio en 1 ligne
  _outils/planche.mjs    assemble les captures de tous les écrans en une page de contrôle
  _base/                 la planche de référence des composants (à copier-coller)
  settings/              écran Paramètres (le plus simple, identité MARRON)
  quotidien/             grille de récompenses + carte vedette + responsive portrait
  playtime/              grille + barre de progression + paliers verrouillés
  sac/                   inventaire à onglets : vignette 3D pleine carte, voiles sombres
                         (identité BLEUE)
  echange/               trade joueur↔joueur : 3 vues, identité ORANGE (theme override),
                         barre d'actions sur une rangée en paysage
  renaissance/           rebirth : identité ROSE, comparatif en bandeau d'une ligne
                         sur mobile (variants portrait + tablet)

assets/ui/      ← doublures locales des textures (studs, halo) pour la maquette,
                   avec leurs générateurs
```

## Installation

1. Copier `skill/` dans `.claude/skills/hyperui/` de votre projet.
2. Copier `hyperui/_outils/` (et, pour démarrer, `hyperui/_base/`) dans un
   dossier `hyperui/` à la racine du projet.
3. Node ≥ 18. Aucune dépendance npm.

## Utilisation

```powershell
# générer la maquette + le script Studio d'un écran
node .claude/skills/hyperui/scripts/build.mjs hyperui/settings --theme hyperui/settings/theme-marron.json
# (sans son --theme, un écran à identité de couleur retombe en vert)

# servir hyperui/ pour installer dans Studio sans copier-coller
node hyperui/_outils/serve-ui.mjs
```

Puis dans la barre de commande de Studio (HttpEnabled + loadstring requis) :

```lua
loadstring(game:GetService("HttpService"):GetAsync("http://127.0.0.1:8766/settings/build.lua"))()
```

Le script est idempotent (remplace la ScreenGui du même nom). Il ne génère que
la **présentation** ; le câblage (clics, remotes, icônes) vit dans le
contrôleur embarqué (`controller` du ui.json).

## La DA « Verdure & rivière » en cinq règles

1. **Un seul panneau par écran**, dégradé diagonal sur fond blanc + texture de
   studs + contour noir épais. Deux niveaux de fond maximum : pas de boîtes
   dans des boîtes.
2. **Texte blanc en Luckiest Guy, toujours contouré** (UIStroke contextuel),
   jamais posé sur un fond dédié. Les titres **débordent** du panneau.
3. **RÈGLE_DÉGRADÉ** : tout nœud avec `gradient` a `fill "$white"` — Roblox
   multiplie le dégradé par le fond. La maquette reproduit cette multiplication.
4. **RÈGLE_OMBRE** : pas d'ombre douce ; c'est le contour noir qui détache.
5. **Croix nue** (pictogramme seul à 12 px du coin), scrim invisible qui ferme
   au tap, cartes de récompense avec halo débordant clippé en CanvasGroup.

Les tokens du thème sont des **rôles** (`panel`, `surface`, `well`, `label`) :
la DA a changé trois fois de teinte sans retoucher un seul `ui.json`. Un écran
peut prendre une **identité de couleur** (échange orange, renaissance rose) par
un theme override local (`--theme <écran>/theme-x.json`) qui ne reteinte que
les rôles du panneau — les accents (or, azur, income, danger) restent communs.

**Depuis la salve du 20/08 — on ne rase plus les bords des lettres.** Un contour
de glyphes déborde de 2 à 5 px HORS de la boîte du texte : une boîte aux mesures
de son texte le fait dépasser, un conteneur qui clippe le tranche net. `build.mjs`
mesure maintenant les trois cas et refuse de les laisser passer en silence :
hauteur de boîte ≥ `textSize + 2 × contour + 1`, `contour + 2` px entre un texte
et le bord d'une carte qui clippe, même gouttière en `padding` sur tout conteneur
qui défile. Au passage, la maquette a cessé de mentir : elle posait
`overflow: hidden` dès qu'un nœud portait `textTruncate` et rasait le contour,
alors que Roblox raccourcit la chaîne sans jamais clipper — elle montrait un
défaut qui n'existait pas en jeu.

Et depuis les reviews du 19/08 : scrollbars invisibles (`barThickness: 0`),
icônes de pack ≥ 30 px, vignettes 3D pleine carte (pas de bulle), `clip` interdit
sous un texte contouré, contenus de démo `previewOnly: true` (la maquette les
montre, `build.lua` les saute), et le mobile se traite en `portrait` **et**
`tablet` — un téléphone en paysage (896×414) tombe dans le breakpoint `tablet`.

## Notes

- Les `previewImage` des icônes (`assets/simulator-icon-pack/…`) pointent vers
  un pack d'icônes **non redistribué** ici : dans les maquettes des exemples,
  ces pictogrammes n'apparaissent pas (en jeu ils sont posés par le contrôleur).
  Les textures maison (studs, halo) sont fournies avec leurs générateurs.
- Les polices Luckiest Guy et Fredoka One (licence OFL) sont embarquées en
  base64 dans `viewer.html` : la maquette est fidèle hors-ligne.
