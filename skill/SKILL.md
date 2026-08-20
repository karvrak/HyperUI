---
name: hyperui
description: >
  Interface (UX) Roblox -> maquette HTML -> ScreenGui. Comme HyperBlox pour le 3D
  mais pour l'UI : un ui.json (arbre d'instances GUI) est la source de verite, un
  preview.html autonome sert de maquette a valider avec l'utilisateur (viewport
  Roblox simule + selecteur d'appareil mobile/tablette/desktop + inspecteur), puis
  un build.lua genere depuis le meme JSON construit la ScreenGui dans StarterGui
  (barre de commande ou MCP run_code). Un theme.json de design tokens partages est
  la BASE COMMUNE de toutes les interfaces, et une bibliotheque de composants sert
  de templates reutilisables. Utiliser pour : creer/refaire une interface Roblox
  (menu, boutique, HUD, popup, inventaire) depuis une description, une image ou un
  ecran existant ; batir un design system commun ; iterer sur une UI HyperUI ;
  regenerer preview/build.
user-invocable: true
---

# HyperUI — interface -> maquette HTML -> ScreenGui Roblox

Pipeline en trois artefacts, plus une base commune partagee :

```
hyperui/
  theme.json           ← BASE COMMUNE : design tokens (couleurs, polices, radius, spacing, stroke)
  _base/               ← MODELE DE BASE : la planche des composants, jouable (voir components.md)
  _outils/serve-ui.mjs ← sert hyperui/ en HTTP, pour installer un ecran dans Studio en deux lignes
  <slug>/
    ui.json            ← SOURCE DE VERITE : arbre d'instances GUI d'un ecran
    preview.html       ← genere : maquette autonome (viewport Roblox + selecteur d'appareil + inspecteur)
    build.lua          ← genere : construit la ScreenGui dans StarterGui, idempotent
```

**Ne jamais editer `preview.html` ou `build.lua` a la main** — toujours modifier
`ui.json` (ou `theme.json`) puis regenerer. La preview et le Lua sont generes
depuis les memes donnees resolues : **ce que la preview montre est ce que Studio
construit** (mapping UDim2/AnchorPoint/UICorner… -> CSS quasi 1:1).

## Lectures obligatoires avant d'ecrire un ui.json

- `references/ui-schema.md` — schema JSON complet : types de noeuds, UDim2,
  modificateurs (corner/stroke/gradient/padding/layout), resolution des tokens.
- `references/design-system.md` — role de `theme.json`, mapping Roblox<->CSS et
  ses ecarts connus, **regles responsive** (tester mobile), screenshot headless.
- `references/components.md` — bibliotheque de **templates reutilisables**
  (panneau, croix nue, carte de recompense, piste audio, boutons, onglets,
  barre de progression…) et les regles du style : point de depart de toute UI.
- `examples/README.md` — **LA PLANCHE DES 18 ECRANS**, en desktop et en
  telephone portrait, avec l'index de ce dont chacun est la reference. A ouvrir
  AVANT d'en dessiner un de plus : on part du plus proche, on ne repart pas de
  zero. Leurs `_note` documentent les contrats controleur et les pieges
  rencontres.

## Workflow

### 1. Cadrer

Entrees : un **nom d'ecran** et une source (description texte, image/capture d'un
mockup, ou un ScreenGui existant a reproduire/moderniser).

**Questions a poser d'emblee** (une seule salve, sauter celles deja repondues) :

1. **Ecran** : de quel type d'interface s'agit-il (menu, boutique, HUD, popup
   modale, inventaire…) et que doit-elle contenir ?
2. **Livrable** : iterer sur la preview HTML seule d'abord, ou construire dans
   Studio des la premiere validation ? (build.lua est genere dans tous les cas.)
3. **Base commune** : reutiliser le `theme.json` existant tel quel, ou faut-il
   l'etendre (nouvelle couleur/police) pour cet ecran ? Ne jamais coder une
   couleur en dur si un token existe ou peut etre ajoute.
4. **Cibles** : desktop seul, ou aussi mobile/tablette ? (impacte les choix
   scale vs offset — cf. design-system § responsive.)

### 2. Composer le ui.json

Partir des composants (`components.md`, et la planche vivante
`hyperui/_base/ui.json` qui les montre tous assembles) : copier les blocs
pertinents dans `hyperui/<slug>/ui.json`, renommer, referencer les tokens
(`$panel`, `$md`…). Respecter les regles du style (components.md § regles) :
un seul panneau, texte blanc contourne sans fond, pas de boites imbriquees,
padding sur tout ScrollingFrame dont les enfants ont un contour.
Un ecran = un dossier = une ScreenGui. Puis generer :

```powershell
node .claude/skills/hyperui/scripts/build.mjs hyperui/<slug>
```

Pour une variante de theme (ex. event sombre) : `--theme chemin/override.json`.
Corriger toute erreur de validation et traiter les avertissements.

**Les avertissements de GOUTTIERE ne se commentent pas, ils se corrigent.** Le
generateur mesure ce que l'oeil ne voit pas dans le JSON : la hauteur d'une boite
face au corps du texte ET a son contour, la marge d'un texte contoure dans une
carte qui clippe, la gouttiere d'un conteneur qui defile. Chacun de ces trois
avertissements veut dire « un bord de lettre va etre rase » (`components.md`
regle 11). L'etat a maintenir : ZERO avertissement sur les 18 ecrans.

### 3. Auto-verifier avant de montrer

Screenshot headless de la preview sur **desktop, Phone portrait ET Phone
paysage** (896×414 tombe dans le breakpoint `tablet`, pas `phone` — voir
design-system § responsive), a comparer avec la source. Commande et parametres
d'URL (`?device=…&inset=1`) dans `design-system.md` § screenshot. Lire le
screenshot et s'auto-critiquer : hierarchie visuelle, alignements, contrastes,
**croix/boutons hors ecran sur mobile**, debordements, **contours de texte
tranches par un clip**, **bordure du PREMIER element de chaque zone scrollee
rasee par le clip du ScrollingFrame** (REGLE_SCROLL_PADDING, components.md
regle 7 — zoomer dessus, c'est arrive trois fois), **vide inutile en bas de
fenetre**, **info vitale sous le pli en paysage**. Ajuster le JSON et
regenerer — 2 a 3 passes avant de montrer.

Apres une salve qui touche a la BASE COMMUNE (theme.json, viewer.html, une regle
de style), refaire les captures des dix-huit ecrans et les relire d'un coup :

```powershell
node hyperui/_outils/planche.mjs desktop
Start-Process hyperui\_planche-desktop.html
```

Les gabarits `visible: false` (cartes, lignes de liste) rendent la preview nue :
pour juger, poser des **contenus de demo `previewOnly: true`** directement dans
le ui.json (voir ui-schema § champs image) — ils s'affichent dans la maquette,
et `build.lua` les saute entierement, rien ne part dans Studio. Imiter
fidelement ce que le controleur produira (couleurs calculees comprises).

### 4. Valider avec l'utilisateur

Ouvrir la preview dans son navigateur (`Start-Process <chemin>\preview.html`)
et/ou montrer le screenshot. La preview est interactive : **selecteur d'appareil**
(desktop/tablette/phone/phone portrait), toggle GUI inset, et **clic sur un
element pour l'inspecter** (type, taille, position, couleur — l'utilisateur donne
ses retours en nommant les elements). Iterer sur `ui.json` jusqu'au OK.

### 5. Construire dans Roblox — DEUX LIGNES, PAS DE COPIER-COLLER

Un `build.lua` d'ecran pese 30 a 60 Ko : le passer inline dans `execute_luau`
marche mais coute cher et se prete mal a l'iteration. On le transporte donc par
HTTP, comme HyperBlox transporte ses `model.json`.

**Lancer le serveur une fois** (il sert tout `hyperui/` sur le port 8766 ; le
8765 est deja pris par `hyperblox/_outils/serve.mjs`, les deux peuvent tourner
ensemble) :

```powershell
node hyperui/_outils/serve-ui.mjs
```

**Installer dans StarterGui** (barre de commande Studio, ou MCP `execute_luau`
en datamodel `Edit`) :

```lua
loadstring(game:GetService("HttpService"):GetAsync("http://127.0.0.1:8766/settings/build.lua"))()
```

**Voir l'ecran sur le joueur en cours de partie** — en Play, une modif de
StarterGui ne redescend pas sur un client deja connecte, il faut viser son
`PlayerGui` (datamodel `Client`) :

```lua
local H = game:GetService("HttpService")
local src = H:GetAsync("http://127.0.0.1:8766/settings/build.lua")
src = src:gsub('game:GetService%("StarterGui"%)', 'game:GetService("Players").LocalPlayer.PlayerGui', 1)
loadstring(src)()
game:GetService("Players").LocalPlayer.PlayerGui.SettingsGUI.Enabled = true
```

Prerequis, a verifier une fois par lieu : `loadstring` disponible et
`HttpService.HttpEnabled = true`.

```lua
return ("loadstring=%s http=%s"):format(tostring(loadstring), tostring(game:GetService("HttpService").HttpEnabled))
```

A defaut seulement : coller le `build.lua` a la main dans la barre de commande.

**Verifier en jeu, pas seulement dans la preview.** Trois choses ne se voient
qu'en Play, et la session du 19/08 s'est fait prendre par les trois :

1. **Attendre ~1,5 s avant de capturer.** Polices et images Roblox chargent en
   differe : une capture immediate montre un titre absent, du Gotham a la place
   de LuckiestGuy et des boutons sans pictogramme — alors que les instances sont
   correctes. Verifier par les proprietes (`Font`, `Icone.IsLoaded`) avant de
   conclure a un bug de mise en page.
2. **Les images du pack ne s'affichent pas dans la preview HTML** : un
   pictogramme pose par le controleur (`Icones.poser`) ne se juge qu'en jeu.
3. **Comparer `AbsoluteSize` a ce que la maquette annonce.** C'est comme ca
   qu'on a trouve l'ombre qui ignorait `maxSize` (fenetre 520x340, ombre
   826x548 : un bloc gris autour du cadre). Corrige dans `build.mjs`, mais le
   reflexe reste bon.

Le script est idempotent (remplace la ScreenGui du meme nom dans le parent).
Il ne genere que la **presentation** (l'arbre GUI + styles) : le **cablage**
(clics, remotes, data) reste au code de jeu — nommer les boutons de facon
stable (`CloseBtn`, `PlayBtn`, `Item`…) pour que les scripts les retrouvent via
`:FindFirstChild(..., true)`.

### 6. Iterer apres coup

Toute retouche (« bouton plus grand », « accent plus clair ») = editer `ui.json`
(ou `theme.json` pour un changement global) -> regenerer -> re-screenshot ->
re-valider si significatif -> reexecuter `build.lua`.

## Rappels

- Repondre en francais ; noms d'instances stables et lisibles (le code de jeu
  s'y accroche).
- La preview est autonome (CSS pur, aucun reseau) : les `rbxassetid://` sont des
  placeholders nommes — juger la mise en page, pas le visuel de l'image.
- HyperUI fait la **presentation** (ScreenGui + styles), pas la logique de jeu ni
  l'animation runtime. Pour les tweens/transitions in-game, cabler cote code de
  jeu apres le build.
- Le `theme.json` est la base commune : l'etendre plutot que coder en dur, pour
  que toutes les interfaces restent coherentes.
