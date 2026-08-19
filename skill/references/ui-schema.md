# Schéma `ui.json` — arbre GUI Roblox

`ui.json` est la **source de vérité** d'un écran. `build.mjs` le valide, résout les
tokens de `theme.json`, puis génère `preview.html` (maquette HTML/CSS) et
`build.lua` (construction dans `StarterGui`) — les deux depuis les mêmes données,
donc **ce que la préview montre est ce que Studio construit**.

Ne jamais éditer `preview.html`/`build.lua` à la main : modifier `ui.json` et
regénérer.

## Racine

```json
{
  "name": "ShopGui",              // nom de la ScreenGui (requis)
  "ignoreGuiInset": true,          // ScreenGui.IgnoreGuiInset (defaut false)
  "resetOnSpawn": false,           // ScreenGui.ResetOnSpawn (defaut false)
  "displayOrder": 5,               // ScreenGui.DisplayOrder (defaut 0)
  "enabled": true,                 // ScreenGui.Enabled (defaut true)
  "controller": "ShopController.client.lua",  // optionnel : fichier Lua du dossier de l'ecran,
                                   //   embarque dans la ScreenGui par build.lua (LocalScript)
  "controllerName": "ShopController",         // nom de l'instance script (defaut IndexController)
  "controllerServer": false,       // true -> Script au lieu de LocalScript
  "root": { ...noeud... }          // UN noeud racine (requis), en general un Frame plein ecran
}
```

Le controller ne doit pas contenir `]==]` (delimiteur d'embarquement). C'est lui
qui porte tout le **cablage** (clics, remotes, icones via `Icones.poser`) : le
JSON ne decrit que la presentation.

Le noeud `root` occupe par convention tout l'ecran : `"size": [1,0,1,0]`.

## Noeud

Tout noeud a `type` et `name`. Le reste est optionnel ; les valeurs par defaut
copient celles de Roblox.

```json
{
  "type": "Frame",
  "name": "Panel",

  // --- geometrie (UDim2 = [scaleX, offsetX, scaleY, offsetY]) ---
  "size":     [0.4, 0, 0.6, 0],    // UDim2.new(0.4,0, 0.6,0)
  "position": [0.5, 0, 0.5, 0],    // UDim2
  "anchor":   [0.5, 0.5],          // AnchorPoint (defaut [0,0])
  "rotation": 0,                    // degres (defaut 0)

  // --- fond ---
  "fill": "$panel",                 // token couleur | [r,g,b] | "#1e212b" | "none" (transparent)
  "transparency": 0,                // BackgroundTransparency 0..1
  "visible": true,
  "clip": false,                    // ClipsDescendants
  "zindex": 1,
  "active": true,                   // Active (bloque le clic-a-travers d'un panneau)
  "autoSize": "y",                  // AutomaticSize : x | y | xy
  "order": 1,                       // LayoutOrder (sous un layout)
  "autoButtonColor": false,         // TextButton/ImageButton : desactive l'assombrissement auto

  // --- modificateurs (generes comme instances enfants) ---
  "corner": "$md",                  // UICorner : token radius | offset px | [scale, offset]
  "stroke": { "color": "$panelEdge", "thickness": "$thin", "transparency": 0 },
  "gradient": { "colors": ["$panelTop", "$panelDeep"], "rotation": 45, "transparency": [0, 0.3] },
  "padding": [8, 8, 8, 8],          // UIPadding [haut, droite, bas, gauche] | token | nombre unique
  "aspectRatio": 1.0,               // UIAspectRatioConstraint (largeur/hauteur)
  "maxSize": [880, 620],            // UISizeConstraint.MaxSize (px)
  "minSize": [420, 320],            // UISizeConstraint.MinSize (px)
  "layout": { ... },                // voir "Layouts" plus bas
  "variants": { ... },              // surcharges responsives par breakpoint (voir plus bas)
  "shadow": { "color": "$black", "y": 6, "size": 26, "transparency": 0.55 },
                                    // ImageLabel 9-slice place derriere le noeud — ATTENTION :
                                    // la DA actuelle l'INTERDIT (REGLE_OMBRE de theme.json)

  "children": [ ... ]
}
```

**REGLE_DEGRADE (theme.json)** : tout noeud portant un `gradient` doit avoir
`fill: "$white"`. Roblox **multiplie** le UIGradient par le BackgroundColor3
(rendu = fond × arret / 255) : un fond colore sous un degrade sort sombre et
sature. La preview reproduit cette multiplication — un fond non blanc se voit
immediatement.

### Types de noeuds

| `type`          | ClassName Roblox   | champs texte | champs image |
| --------------- | ------------------ | :----------: | :----------: |
| `Frame`         | Frame              |              |              |
| `CanvasGroup`   | CanvasGroup        |              |              | (a `groupTransparency`)
| `TextLabel`     | TextLabel          |      oui     |              |
| `TextButton`    | TextButton         |      oui     |              |
| `TextBox`       | TextBox            |      oui     |              | (`placeholder`)
| `ImageLabel`    | ImageLabel         |              |     oui      |
| `ImageButton`   | ImageButton        |      oui*    |     oui      |
| `ScrollingFrame`| ScrollingFrame     |              |              | (a `scroll`)

\* un ImageButton accepte les champs texte seulement si tu ajoutes du texte dessus.

### Champs texte

```json
"text": "JOUER",
"font": "$bold",                 // token police | "GothamBold" (Enum.Font)
"textColor": "$textOnAccent",
"textSize": "$title",            // token text | nombre px
"textScaled": false,             // remplit le noeud (ignore textSize) ; la preview ajuste par mesure
"textTruncate": true,            // TextTruncate.AtEnd (coupe avec …)
"textWrapped": true,
"textAlign": "center",           // left | center | right  -> TextXAlignment
"textVAlign": "center",          // top | center | bottom   -> TextYAlignment
"richText": false,
"textTransparency": 0,
"textStroke": { "color": "$black", "transparency": 0.5 }  // TextStrokeColor3/Transparency
```

### Champs image

```json
"image": "rbxassetid://1234567",
"scaleType": "fit",              // fit(Fit) | stretch(Stretch) | slice | tile
"imageColor": "$white",          // ImageColor3 (teinte)
"imageTransparency": 0,
"slice": [12, 12, 12, 12],       // 9-slice : ImageRectOffset/center (haut,droite,bas,gauche) si scaleType=slice
"tileSize": [0, 56, 0, 56],      // TileSize (UDim2) si scaleType=tile
"previewImage": "../../assets/ui/tuile-studs.png",
                                 // DOUBLURE LOCALE pour la maquette : seul le viewer la lit
                                 // (un rbxassetid ne s'affiche pas en HTML). Chemin relatif au
                                 // dossier de l'ecran. build.lua l'ignore totalement.
"previewOnly": true              // le noeud (et ses enfants) n'existe QUE dans la maquette :
                                 // build.lua le saute. Pour les CONTENUS DE DEMO — cartes d'une
                                 // grille que le controleur peuple en jeu, rangees d'exemple —
                                 // sans quoi la maquette d'un inventaire est un panneau vide.
                                 // Imiter fidelement ce que le controleur produit (couleurs
                                 // calculees comprises : exception assumee aux tokens).
```

Dans la preview, une image sans URL affichable **et sans `previewImage`** est
rendue comme un placeholder (cadre pointille avec le nom).

### ScrollingFrame

```json
"scroll": {
  "direction": "y",              // x | y | xy
  "canvas": [0, 0, 0, 600],      // CanvasSize UDim2 (souvent auto : voir ci-dessous)
  "auto": "y",                   // AutomaticCanvasSize : none | x | y | xy
  "barThickness": 0              // 0 = PAS de barre (le scroll molette/doigt reste actif)
}
```

**`barThickness: 0` est le defaut de la DA** : la barre grise sur un panneau
colore a ete refusee en review (19/08). N'afficher une barre fine (5-6) que si
la longueur de la liste est une information utile.

## Layouts (UIListLayout / UIGridLayout)

Un layout se met sur le noeud **parent** ; ses enfants sont ranges
automatiquement (leur `position` est alors ignoree, comme dans Roblox).

```json
// Liste (UIListLayout)
"layout": {
  "type": "list",
  "direction": "vertical",       // vertical(Y) | horizontal(X)
  "padding": "$sm",              // espace entre items (token spacing | px)
  "align": "center",             // alignement transversal : left|center|right (H) ou top|center|bottom
  "vAlign": "top",               // pour vertical : top|center|bottom ; horizontal : left|center|right
  "wraps": false,                // Wraps (UIListLayout, autorise le retour a la ligne)
  "sort": "layout"               // layout (LayoutOrder) | name
}

// Grille (UIGridLayout)
"layout": {
  "type": "grid",
  "cell": [0, 120, 0, 120],      // CellSize UDim2
  "gap": [0, 8, 0, 8],           // CellPadding UDim2
  "align": "center",
  "fillDir": "horizontal"        // StartCorner/FillDirection
}
```

Pour ordonner des enfants sous un layout, donne-leur `"order": N` (LayoutOrder).

## Variants (responsive par breakpoint)

`variants` pose des **surcharges par breakpoint** sur un noeud. Breakpoints (du
viewport, pas de l'appareil) : `portrait` (h > l), `phone` (l < 760),
`tablet` (l < 1120), `desktop`.

```json
"variants": {
  "portrait": {
    "size": [1, -44, 0.88, 0],       // sous-ensemble reflowable : size, position,
    "position": [0.5, 0, 0.5, 0],    // anchor, visible, transparency, fill,
    "layout": { "direction": "vertical", "padding": 4 }   // aspectRatio, layout partiel
  }
}
```

- **Preview** : le selecteur d'appareil applique la surcharge en direct.
- **build.lua** : des qu'un noeud a des `variants`, le script embarque un
  LocalScript `HResController` qui lit l'attribut `HResV` de chaque noeud et
  applique/retire les surcharges quand le viewport change. Ne pas renommer ni
  supprimer cet enfant.
- Usage type (voir hyperui/playtime) : en `portrait`, la grille de cartes passe
  pleine largeur et la carte vedette bascule en bandeau dessous.

## Resolution des tokens `$`

Un `"$nom"` est resolu selon la propriete :

| propriete                          | section de `theme.json` |
| ---------------------------------- | ----------------------- |
| `fill`, `*Color`, `stroke.color`, `gradient.colors[]`, `imageColor` | `colors` |
| `font`                             | `fonts`                 |
| `corner`                           | `radius`                |
| `textSize`                         | `text`                  |
| `padding`, `layout.padding`        | `spacing`               |
| `stroke.thickness`                 | `stroke`                |

Une valeur non-`$` est prise telle quelle (`[r,g,b]`, `"#hex"`, nombre, nom
d'Enum.Font Roblox). Un token introuvable = erreur de validation.

## Couleurs

- Token : `"$accent"`
- RGB : `[88, 140, 255]`
- Hex : `"#588cff"`
- `"none"` : fond transparent (met `BackgroundTransparency = 1`).

## UDim2 — rappel scale + offset

`[scale, offset]` par axe : la taille finale = `scale * taille_du_parent + offset px`.
Bonnes pratiques (memoire projet : panneaux a taille fixe = joueur coince sur
mobile) :

- Conteneurs **plein ecran** : `size [1,0,1,0]`, `position [0,0,0,0]`.
- Panneaux : privilegier un **scale** (`[0.4,0,0.6,0]`) plutot qu'un offset fixe,
  ou combiner un scale plafonne + `aspectRatio`, pour que la croix de fermeture
  reste a l'ecran sur mobile. Tester chaque ecran avec le selecteur d'appareil de
  la preview (Phone portrait/paysage) — cf. `design-system.md`.
