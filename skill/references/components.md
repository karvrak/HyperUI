# Bibliotheque de composants HyperUI — DA « Verdure & riviere »

Ces snippets sont les **templates reutilisables** du style maison, releves sur
les trois ecrans de reference : `hyperui/settings` (parametres),
`hyperui/quotidien` (bonus quotidien) et `hyperui/playtime` (temps de jeu).
Copie un bloc dans le `children` d'un `ui.json`, renomme, ajuste. Tous
referencent `theme.json` (`$…`) : ne code pas de couleur en dur — si une nuance
manque, ajoute-la au theme. Les noms de tokens sont des **roles** (panel,
surface, well, label), pas des couleurs : reteinter la DA ne retouche aucun
ui.json.

## Les regles du style (a lire avant de composer)

1. **Un seul panneau par ecran.** Le contenu se pose directement sur le degrade
   du panneau. **Deux niveaux de fond maximum** entre l'ecran et un element
   (panneau → carte/rangee, c'est tout). Une liste d'objets a droit a ses cartes
   — ce qui est interdit, c'est le cadre autour du groupe de cartes.
2. **REGLE_TEXTE — tout texte est BLANC et contoure, jamais de fond a lui.**
   Police `$display` (Luckiest Guy), `textColor $white`, et un `stroke` de la
   **teinte foncee de ce qu'il recouvre** : `$panelEdge` (noir) pour les titres
   qui portent l'ecran, `$surfaceEdge` (vert fonce) pour valeurs et titres de
   section poses sur le panneau, `$goldStroke` sur or, `$btnNeutralStroke` sur
   vert neutre, `$dangerStroke` sur rouge, `$discordStroke` sur bleu. Epaisseur :
   `$thin` en petit, `$regular` en courant, `$chunky` en titre. Plus jamais
   d'encre sombre (`$goldInk`) ni de Gotham fin sans contour : illisible sur le
   degrade. Sur un noeud REMPLI (bouton, onglet), `stroke` devient un Border —
   le contour du texte passe par un TextLabel enfant `Txt` en `fill: none`.
   **Luckiest Guy n'a pas de minuscules** : ecrire ces textes en MAJUSCULES —
   y compris ceux que le CONTROLEUR ecrit au runtime. Toute etiquette courte
   (legende de carte, chiffre de pastille « +1 » / « 2/4 », onglet, bandeau)
   est en Luckiest Guy : Gotham sur un de ces elements a ete refuse deux fois
   en review (19/08). L'alerte non plus ne passe pas par la couleur : un texte
   rouge nu est interdit — blanc + contour, et une icone ALERTE du pack
   (`Misc/Exclaim`) de chaque cote du texte si l'avertissement doit peser.
   Les teintes de rarete/mutation posees en texte sur une carte s'ECLAIRCISSENT
   vers le blanc (jamais assombries : c'etait la regle de l'ancienne DA papier).
   Les sous-textes d'explication (hints de reglage) sont **retires** de la base
   pour l'instant — on trouvera une autre forme si le besoin revient.
3. **REGLE_DEGRADE** — tout noeud qui porte un `gradient` a `fill: "$white"`.
   Roblox multiplie le UIGradient par le fond ; un fond colore sort sombre et
   sature. (Detail dans `theme.json > _recettes.REGLE_DEGRADE`.)
4. **REGLE_OMBRE** — pas d'ombre douce (`shadow`). Ce qui detache un element,
   c'est le **contour noir** (`$panelEdge`) et le degrade. Une ombre 9-slice lit
   comme un bloc gris en jeu.
5. **La hierarchie vient de la couleur et du contour, pas de l'imbrication.**
   Les sections se separent par l'espace ; titre et croix **debordent** du
   panneau ; le scrim est invisible (il ne sert qu'au tap-to-close).
6. **Textures officielles** (`theme.json > _textures`) : studs
   `rbxassetid://6927295847` (matiere du panneau) et halo « UIKitBurst »
   `rbxassetid://125970712929671` (rayons derriere une recompense). Chacune a
   une doublure locale passee par `previewImage` pour que la maquette la montre.
7. **Un libelle compose reste sur UNE ligne** (« PASSER  [robux]  199 ») : un
   list horizontal centre dans le bouton, jamais un empilement — l'empile a ete
   refuse en review.
8. **`clip: true` UNIQUEMENT si un visuel doit deborder et etre coupe** (halo
   Burst, vignette pleine carte). Jamais sur une carte dont un texte contourne
   touche le bord : le clip TRANCHE le contour Luckiest Guy (qui depasse de
   3-4 px de sa boite) — legendes decapitees constatees en review. Donner a
   tout texte contourne au moins 14-16 px de marge avec le haut de sa carte.
9. **Scrollbars invisibles** : `barThickness: 0` par defaut — molette, drag et
   doigt continuent de scroller. La barre grise sur un panneau colore a ete
   refusee en review ; n'afficher une barre fine (5-6) que si la longueur de la
   liste est une information (inventaires tres longs).
10. **Icones genereuses** : une icone du pack dans une pastille, un chip ou un
   bouton fait AU MOINS 30 px (24 px illisible en jeu, refuse en review) ; le
   logo Robux d'un bouton d'achat ~38 px. L'icone d'une JAUGE se pose HORS de
   la barre (a gauche, ~48 px) et la barre commence apres elle.
11. **La vignette 3D remplit sa carte.** Pas de bulle ronde cerclee autour d'un
   modele (« boite vide », refuse en review) : le cadre `Bubble`/`View` est
   invisible et PLEINE CARTE, le modele se pose sur le degrade de la carte, et
   un voile sombre en fondu (noir, transparence 1 → 0.45) assoit les textes du
   bas. References : `hyperui/sac`, `hyperui/echange`.

---

## Voile plein ecran (tap-to-close, invisible)

Premier enfant du root. Il ne teinte plus l'ecran : il ne porte que la
fermeture au clic dehors.

```json
{ "type": "TextButton", "name": "Scrim", "size": [1,0,1,0], "text": "",
  "fill": "none", "zindex": 1, "autoButtonColor": false }
```

## Panneau (fenetre maison : degrade diagonal + studs + titre debordant + croix nue)

Le squelette de toute fenetre. `Window` ne doit **jamais** avoir `clip: true`
(le titre, pose en coordonnees negatives, disparaitrait). Ni `Rim`, ni `shadow` :
le contour noir suffit. Le `Header` est un cadre **transparent** qui n'existe
que pour porter les noms que le controleur attend (Close + un chip d'etat).

```json
{ "type": "Frame", "name": "Window", "size": [0.72,0,0.88,0],
  "maxSize": [880,460], "minSize": [420,320],
  "position": [0.5,0,0.54,0], "anchor": [0.5,0.5], "zindex": 2, "active": true,
  "fill": "$white", "corner": "$xl",
  "gradient": { "colors": ["$panelTop", "$panelDeep"], "rotation": 45 },
  "stroke": { "color": "$panelEdge", "thickness": "$heavy", "transparency": 0 },
  "variants": { "portrait": { "size": [1,-44,0.86,0], "position": [0.5,0,0.5,0] } },
  "children": [

    { "type": "ImageLabel", "name": "Studs", "size": [1,0,1,0], "fill": "none",
      "corner": "$xl", "zindex": 0, "image": "rbxassetid://6927295847",
      "scaleType": "tile", "tileSize": [0,56,0,56], "imageTransparency": 0.86,
      "previewImage": "../../assets/ui/tuile-studs.png" },

    { "type": "TextLabel", "name": "Titre", "size": [1,-190,0,44], "position": [0,24,0,14],
      "anchor": [0,1], "fill": "none", "text": "TITRE", "font": "$display",
      "textColor": "$white", "textScaled": true, "textAlign": "left", "textVAlign": "center",
      "zindex": 6, "stroke": { "color": "$panelEdge", "thickness": "$chunky", "transparency": 0 },
      "variants": { "portrait": { "size": [1,-120,0,38] } } },

    { "type": "Frame", "name": "Header", "size": [1,0,0,46], "fill": "none",
      "children": [
        { "type": "ImageButton", "name": "Close", "size": [0,54,0,54],
          "position": [1,-12,0,6], "anchor": [0.5,0.5], "fill": "none", "image": "",
          "zindex": 6,
          "children": [
            { "type": "ImageLabel", "name": "Ico", "size": [1,0,1,0],
              "position": [0.5,0,0.5,0], "anchor": [0.5,0.5], "fill": "none",
              "image": "rbxassetid://17368208554", "scaleType": "fit", "zindex": 2,
              "previewImage": "../../assets/simulator-icon-pack/Misc/Deny.png" }
          ] }
      ] }
  ] }
```

Details qui comptent :

- **Titre** : `textScaled: true`, jamais de taille fixe — a 42 px en dur le mot
  mord sur la croix en telephone portrait.
- **Croix NUE** : pas de carre rouge — le pictogramme Deny seul, centre a 12 px
  dans le coin. Le bouton garde 54x54 : c'est la zone tactile, pas le dessin.
- **Studs** : `zindex 0`, strictement derriere le contenu ; transparence 0.86 ;
  la texture grave, elle ne colore pas.
- Degrade a **deux** arrets en diagonale (45°) : trois arrets concentrent tout
  le passage clair→fonce dans la moitie gauche d'un panneau large.

## Carte de recompense (grille de paliers / jours / lots)

LE composant des ecrans quotidien et playtime. Chaque carte est un TextButton
cliquable, `clip: true` obligatoire (le halo doit deborder et etre coupe net).
Le halo vit dans un **CanvasGroup** au meme rayon que la carte :
`ClipsDescendants` clippe au rectangle, pas a l'arrondi — sans le CanvasGroup
le halo ressort aux quatre coins.

```json
{ "type": "TextButton", "name": "Day1", "size": [0.3333,-4,1,0], "text": "",
  "fill": "$white", "corner": "$md", "clip": true, "autoButtonColor": false,
  "gradient": { "colors": ["$panelTop", "$panel"], "rotation": 45 },
  "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 },
  "order": 1,
  "children": [
    { "type": "CanvasGroup", "name": "Fond", "size": [1,0,1,0], "fill": "none",
      "corner": "$md", "zindex": 1,
      "children": [
        { "type": "ImageLabel", "name": "Burst", "size": [1.4,0,1.4,0],
          "position": [0.5,0,0.55,0], "anchor": [0.5,0.5], "fill": "none",
          "image": "rbxassetid://125970712929671", "scaleType": "fit",
          "imageTransparency": 0.46, "previewImage": "../../assets/ui/burst-rayons.png" }
      ] },
    { "type": "Frame", "name": "Gloss", "size": [1,0,0.5,0], "fill": "$white",
      "corner": "$md", "zindex": 1,
      "gradient": { "colors": ["$white", "$white"], "rotation": 90, "transparency": [0.86, 1] } },
    { "type": "TextLabel", "name": "DayLabel", "size": [1,-12,0,18], "position": [0.5,0,0,10],
      "anchor": [0.5,0], "fill": "none", "text": "JOUR 1", "font": "$display",
      "textColor": "$white", "textSize": 13, "textScaled": true, "zindex": 3,
      "textAlign": "center", "textVAlign": "center",
      "stroke": { "color": "$panelEdge", "thickness": "$thin", "transparency": 0 } },
    { "type": "Frame", "name": "Icon", "size": [0.84,0,0.6,0], "position": [0.5,0,0.53,0],
      "anchor": [0.5,0.5], "fill": "none", "zindex": 2,
      "children": [
        { "type": "TextLabel", "name": "Emoji", "size": [1,0,1,0], "fill": "none",
          "text": "", "font": "$bold", "textColor": "$labelSoft", "textScaled": true,
          "textAlign": "center", "textVAlign": "center" }
      ] },
    { "type": "TextLabel", "name": "BlockLabel", "size": [1,-8,0,18], "position": [0.5,0,1,-7],
      "anchor": [0.5,1], "fill": "none", "text": "COMMUN", "font": "$bold",
      "textColor": "$labelSoft", "textSize": 12, "textScaled": true, "zindex": 3,
      "textAlign": "center", "textVAlign": "center",
      "stroke": { "color": "$panelEdge", "thickness": "$thin", "transparency": 0 } },
    { "type": "Frame", "name": "Lock", "size": [1,0,1,0], "fill": "$black",
      "transparency": 0.5, "corner": "$md", "zindex": 7,
      "children": [
        { "type": "ImageLabel", "name": "Padlock", "size": [0.34,0,0.34,0],
          "position": [0.5,0,0.5,0], "anchor": [0.5,0.5], "fill": "none",
          "image": "rbxassetid://17368080973", "scaleType": "fit", "zindex": 8,
          "previewImage": "../../assets/simulator-icon-pack/Misc/LockClosed.png" }
      ] }
  ] }
```

- Le conteneur `Icon` (ou `Well` cote playtime) est un cadre **neutre, sans fond
  ni bordure** : c'est le contenu (vignette 3D, icone, emoji de repli) qui porte
  le decor, pose par le controleur.
- Le controleur repeint le **stroke** pour dire l'etat (or 4 px = a reclamer,
  vert = pris, noir = a venir) et clone le rayon du UICorner pour poser un voile
  `Done` : **ne jamais retirer le UICorner** d'une carte.
- Carte vedette (jour 7, palier 120 min) : meme structure, 2 rangs de haut a
  droite de la grille (`Burst` a 1.75), et en `portrait` elle passe en bandeau
  sous la grille (voir `variants` de hyperui/quotidien > Day7Wrap).

## Grille de cartes + carte vedette

Pas de UIGridLayout ici : deux rangees en `list horizontal` + un wrap ancre a
droite, pour que la vedette puisse s'etendre sur les deux rangs.

```json
{ "type": "Frame", "name": "Board", "size": [1,-40,1,-100], "position": [0.5,0,0,52],
  "anchor": [0.5,0], "fill": "none",
  "children": [
    { "type": "Frame", "name": "Days1to6", "size": [0.68,-10,1,0], "fill": "none",
      "variants": { "portrait": { "size": [1,0,0.68,-8] } },
      "children": [
        { "type": "Frame", "name": "Row1", "size": [1,0,0.5,-5], "fill": "none",
          "layout": { "type": "list", "direction": "horizontal", "padding": "$xs", "align": "left", "vAlign": "center" },
          "children": [ "…cartes order 1..3…" ] },
        { "type": "Frame", "name": "Row2", "size": [1,0,0.5,-5], "position": [0,0,0.5,5], "fill": "none",
          "layout": { "type": "list", "direction": "horizontal", "padding": "$xs", "align": "left", "vAlign": "center" },
          "children": [ "…cartes order 1..3…" ] }
      ] },
    { "type": "Frame", "name": "Day7Wrap", "size": [0.32,0,1,0], "position": [1,0,0,0],
      "anchor": [1,0], "fill": "none",
      "variants": { "portrait": { "size": [1,0,0.32,-8], "position": [0.5,0,1,0], "anchor": [0.5,1] } },
      "children": [ "…carte vedette…" ] }
  ] }
```

## Piste audio sans cadre (le composant des Parametres)

Pas de fond de rangee : titre + pourcentage sur une ligne, puis bouton mute et
piste, poses directement sur le panneau. AZUR = musique, BRAISE = effets.
Contrat controleur : bloc > `Track` > `Fill`,`Knob` ; bloc > `Valeur` ;
bloc > `MuteBtn`.

```json
{ "type": "Frame", "name": "MusiqueBloc", "size": [1,0,0,86], "fill": "none",
  "children": [
    { "type": "TextLabel", "name": "Titre", "size": [1,-110,0,26], "position": [0,2,0,0],
      "fill": "none", "text": "MUSIQUE", "font": "$display", "textColor": "$white",
      "textSize": 21, "textAlign": "left", "textVAlign": "center",
      "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 } },
    { "type": "TextLabel", "name": "Valeur", "size": [0,100,0,26], "position": [1,0,0,0],
      "anchor": [1,0], "fill": "none", "text": "100 %", "font": "$display",
      "textColor": "$azure", "textSize": 21, "textAlign": "right", "textVAlign": "center",
      "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 } },
    { "type": "ImageButton", "name": "MuteBtn", "size": [0,52,0,52], "position": [0,0,0,34],
      "fill": "$white", "corner": "$md", "image": "",
      "gradient": { "colors": ["$azure", "$azureDeep"], "rotation": 90 },
      "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 } },
    { "type": "Frame", "name": "Track", "size": [1,-66,0,18], "position": [0,66,0,60],
      "anchor": [0,0.5], "fill": "$well", "corner": "$pill",
      "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 },
      "children": [
        { "type": "Frame", "name": "Fill", "size": [0.7,0,1,0], "position": [0,0,0.5,0],
          "anchor": [0,0.5], "fill": "$white", "corner": "$pill",
          "gradient": { "colors": ["$azure", "$azureDeep"], "rotation": 90 } },
        { "type": "Frame", "name": "Knob", "size": [0,28,0,28], "position": [0.7,0,0.5,0],
          "anchor": [0.5,0.5], "fill": "$white", "corner": "$pill",
          "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 } }
      ] }
  ] }
```

## Barre de progression (avec gloss)

```json
{ "type": "Frame", "name": "Track", "size": [1,-40,0,20], "fill": "$well", "corner": "$pill",
  "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 },
  "children": [
    { "type": "Frame", "name": "Fill", "size": [0.35,0,1,0], "fill": "$white", "corner": "$pill",
      "gradient": { "colors": ["$goldBright", "$goldDeep"], "rotation": 90 },
      "children": [
        { "type": "Frame", "name": "Gloss", "size": [1,-8,0,6], "position": [0.5,0,0,3],
          "anchor": [0.5,0], "fill": "$white", "corner": "$pill",
          "gradient": { "colors": ["$white", "$white"], "rotation": 90, "transparency": [0.55, 1] } }
      ] }
  ] }
```

## Bouton

Fond blanc + degrade de couleur (REGLE_DEGRADE) + contour de **SA teinte
foncee** (jamais `$panelEdge` : le noir est reserve au panneau). Le texte vit
dans un TextLabel enfant `Txt` (REGLE_TEXTE : un `stroke` sur le bouton
lui-meme serait un Border, pas un contour de glyphes) : `$display` 16, blanc,
contour assorti au bouton. Variantes : or (primaire), `$btnNeutral`
(secondaire), `$danger` (destructif), `$discord`.

```json
{ "type": "TextButton", "name": "PrimaryBtn", "size": [0,170,0,44],
  "fill": "$white", "corner": "$md", "text": "",
  "gradient": { "colors": ["$goldBright", "$goldDeep"], "rotation": 90 },
  "stroke": { "color": "$goldStroke", "thickness": "$regular", "transparency": 0 },
  "children": [
    { "type": "TextLabel", "name": "Txt", "size": [1,-8,1,0], "position": [0.5,0,0.5,0],
      "anchor": [0.5,0.5], "fill": "none", "text": "VALIDER", "font": "$display",
      "textColor": "$white", "textSize": 16, "textAlign": "center", "textVAlign": "center",
      "zindex": 2, "stroke": { "color": "$goldStroke", "thickness": "$regular", "transparency": 0 } }
  ] }
```

(secondaire : gradient `[$btnNeutral,$btnNeutralDeep]`, strokes bouton ET texte
`$btnNeutralStroke` ; danger : gradient `[$danger,$dangerDeep]`, strokes
`$dangerStroke` ; discord : gradient `[$discord,$discordDeep]`, strokes
`$discordStroke`.)

## Onglets

Meme mecanique que les boutons : texte blanc contoure dans un `Txt` enfant,
contour de l'onglet dans sa teinte ; l'inactif se distingue par son fond en
creux (`$well`), pas par un texte grise.

```json
{ "type": "Frame", "name": "Tabs", "size": [1,-32,0,40], "fill": "none",
  "layout": { "type": "list", "direction": "horizontal", "padding": "$xs", "align": "left", "vAlign": "center" },
  "children": [
    { "type": "TextButton", "name": "TabOn", "size": [0,150,1,0], "order": 1,
      "fill": "$white", "corner": "$pill", "text": "",
      "gradient": { "colors": ["$goldBright", "$goldDeep"], "rotation": 90 },
      "stroke": { "color": "$goldStroke", "thickness": "$thin", "transparency": 0 },
      "children": [
        { "type": "TextLabel", "name": "Txt", "size": [1,-8,1,0], "position": [0.5,0,0.5,0],
          "anchor": [0.5,0.5], "fill": "none", "text": "ONGLET ACTIF", "font": "$display",
          "textColor": "$white", "textSize": 15, "textAlign": "center", "textVAlign": "center",
          "zindex": 2, "stroke": { "color": "$goldStroke", "thickness": "$thin", "transparency": 0 } }
      ] },
    { "type": "TextButton", "name": "TabOff", "size": [0,150,1,0], "order": 2,
      "fill": "$well", "corner": "$pill", "text": "",
      "stroke": { "color": "$surfaceEdge", "thickness": "$thin", "transparency": 0 },
      "children": [
        { "type": "TextLabel", "name": "Txt", "size": [1,-8,1,0], "position": [0.5,0,0.5,0],
          "anchor": [0.5,0.5], "fill": "none", "text": "ONGLET INACTIF", "font": "$display",
          "textColor": "$white", "textSize": 15, "textAlign": "center", "textVAlign": "center",
          "zindex": 2, "stroke": { "color": "$surfaceEdge", "thickness": "$thin", "transparency": 0 } }
      ] }
  ] }
```

## Ligne de reglage (label + interrupteur, SANS cadre)

Les rangees a fond `$surface` sont **abandonnees** (19/08) : un reglage se pose
a nu sur le panneau, label dans le meme style que MUSIQUE, controle ancre au
bord droit. Pas de sous-texte d'explication. Le contour du switch ON est
`$tealStroke` (sa teinte foncee, pas du noir).

```json
{ "type": "Frame", "name": "LigneParticules", "size": [1,0,0,34], "fill": "none",
  "children": [
    { "type": "TextLabel", "name": "Label", "size": [1,-80,1,0], "fill": "none",
      "text": "PARTICULES", "font": "$display", "textColor": "$white", "textSize": 21,
      "textAlign": "left", "textVAlign": "center",
      "stroke": { "color": "$panelEdge", "thickness": "$regular", "transparency": 0 } },
    { "type": "TextButton", "name": "Switch", "size": [0,56,0,28], "position": [1,0,0.5,0],
      "anchor": [1,0.5], "fill": "$white", "corner": "$pill", "text": "",
      "gradient": { "colors": ["$tealBright", "$tealDeep"], "rotation": 90 },
      "stroke": { "color": "$tealStroke", "thickness": "$thin", "transparency": 0 },
      "children": [
        { "type": "Frame", "name": "Knob", "size": [0,22,0,22], "position": [1,-14,0.5,0],
          "anchor": [0.5,0.5], "fill": "$white", "corner": "$pill" }
      ] }
  ] }
```

(OFF : `fill "$well"` **sans gradient** + stroke `$surfaceEdge` sur Switch,
Knob `$labelMuted` en `position [0,14,0.5,0]`.)

## Ligne d'etat / texte d'aide (bas de fenetre)

```json
{ "type": "TextLabel", "name": "Hint", "size": [1,-40,0,30], "position": [0.5,0,1,-12],
  "anchor": [0.5,1], "fill": "none", "text": "Réclame ta récompense du jour !",
  "font": "$bold", "textColor": "$labelSoft", "textSize": 14,
  "textAlign": "center", "textVAlign": "center" }
```

Un Hint que le controleur attend (`WaitForChild`) se met en `visible: false`,
**jamais supprime** — un WaitForChild sans timeout gele tout le cablage.

---

## Recettes de composition

- **Popup modale** = Scrim invisible + Panneau (studs + titre debordant + croix
  nue) + contenu direct + Hint en bas.
- **Parametres** = Panneau + pistes audio sans cadre + lignes de reglage sans
  cadre pour le reste. (Reference : `hyperui/settings`, encore sur l'ancienne
  version a rangees — la base `hyperui/_base` fait foi.)
- **Recompenses en grille** (quotidien, temps de jeu, passe) = Panneau + Board
  (2 rangees de cartes + carte vedette) + barre de progression si palier
  temporel + Hint. (References : `hyperui/quotidien`, `hyperui/playtime`.)
- **Boutique** = Panneau + Onglets + ScrollingFrame(grid) de cartes + badge de
  monnaie.
- **HUD** = root plein ecran `fill "none"`, boutons ancres aux coins — jamais de
  panneau opaque plein ecran ; chaque element HUD porte quand meme contour noir
  + degrade sur fond blanc (coherence avec les fenetres).
