# Design system HyperUI — la base commune

Le but de HyperUI : **toutes tes interfaces partagent une meme base** pour avoir
une cohesion visuelle. Cette base est `theme.json` (design tokens) + la
bibliotheque de composants (`components.md`).

## 1. Design tokens (`theme.json`)

Un seul fichier a la racine du skill definit couleurs, polices, radius,
espacements, epaisseurs de stroke et tailles de texte. Chaque `ui.json` les
reference par `$nom`. Change `accent` une fois → **toutes** les UI suivent.

Regle d'or : dans un `ui.json`, **n'ecris jamais une couleur/police/radius en
dur** si un token existe. Une valeur en dur = une exception assumee, a
justifier. Si une couleur manque, l'ajouter au theme plutot que la coder en dur.

Si un ecran a besoin d'une variante locale (ex. l'evenement « Orage » teinte
tout en sombre), preferer un **theme override** : passer `--theme chemin.json`
a `build.mjs` (fusionne par-dessus le theme par defaut) plutot que dupliquer les
valeurs.

C'est aussi comme ca qu'un ecran prend une IDENTITE de couleur voulue par le
proprio : l'echange est ORANGE (`hyperui/echange/theme-orange.json`), la
renaissance ROSE (`hyperui/renaissance/theme-rose.json`). L'override ne
reteinte que les ROLES du panneau (panelTop/panel/panelDeep, surface, well,
btnNeutral, labels doux) — l'or des CTA, l'azur, le vert income et le rouge
danger restent les tokens communs. DEUX pieges : (1) regenerer un de ces ecrans
SANS son flag `--theme` le fait retomber en vert ; (2) les constantes recopiees
dans son controleur (CREUX/MUET/DOUX...) doivent suivre l'override, sinon les
etats repeints en Lua se desaccordent.

## 1 bis. Typographie et composition (le « look » maison)

- **Luckiest Guy** (`$display`, `$black`) est la police signature : titres,
  boutons, valeurs. Elle n'a **pas de minuscules** — ecrire ces textes en
  MAJUSCULES. Tout texte en Luckiest Guy est **blanc + contour** (`stroke
  $panelEdge`, `$regular` a `$chunky` selon la taille) : c'est le contour qui le
  detache du decor.
- **Gotham** (`$bold`, `$medium`, `$regular`) sert au texte courant : hints,
  phrases, labels mixtes majuscules/minuscules. Petit et sans contour.
- **Pas de boites dans des boites** : deux niveaux de fond maximum
  (panneau → element). Un texte n'a jamais de fond a lui ; les sections se
  separent par l'espace ; titre et croix debordent du panneau. Les regles
  completes et les templates sont dans `components.md`.
- **REGLE_DEGRADE** : un noeud avec `gradient` a toujours `fill "$white"`
  (Roblox multiplie le degrade par le fond). **REGLE_OMBRE** : pas de `shadow`
  dans cette DA — le contour noir fait la profondeur. Les deux sont detaillees
  dans `theme.json > _recettes`.

## 2. Mapping Roblox GUI <-> CSS (ce que la preview garantit)

La preview est fidele parce que le modele mental Roblox se traduit presque 1:1
en CSS :

| Roblox                     | CSS (preview)                                   | Parite |
| -------------------------- | ----------------------------------------------- | :----: |
| `UDim2` size/position      | `calc(S% + Opx)`                                | exacte |
| `AnchorPoint`              | `transform: translate(-ax%, -ay%)`              | exacte |
| enfant dans un parent      | `position:absolute` dans un parent `relative`   | exacte |
| `UICorner`                 | `border-radius`                                 | exacte |
| `UIStroke`                 | `box-shadow: 0 0 0 Npx` (suit le radius)        | proche |
| `UIGradient` (rotation R)  | `linear-gradient((R+90)deg, ...)` **multiplie par le fond**, comme Roblox | exacte |
| `UIListLayout`             | flexbox                                         | proche |
| `UIGridLayout`             | CSS grid                                        | proche |
| `UIPadding`                | `padding`                                       | exacte |
| `TextSize`                 | `font-size: Npx`                                | proche |
| `TextScaled`               | ajustement JS par mesure (fit-to-box)           | approx |
| `Font` LuckiestGuy/FredokaOne | woff2 embarquee dans la preview              | exacte |
| `Font` (Gotham…)           | famille web la plus proche                      | approx |
| `UIStroke` sur texte       | anneaux de text-shadow (contour de glyphes)     | proche |
| `Image` (rbxassetid)       | placeholder nomme (l'asset n'existe pas en web) | n/a    |

Ecarts connus (documentes, pas des bugs) :

- **Polices** : Luckiest Guy et Fredoka One sont **embarquees** dans la preview
  (base64, aucun reseau) et rendues a l'identique de Roblox. Les Gotham restent
  approximees par des familles web proches — juger la mise en page, pas le
  crenage exact.
- **Contour de glyphes** : un `stroke` sur un noeud texte sans fond devient un
  UIStroke Contextual en jeu ; la preview l'approxime par des anneaux de
  text-shadow au meme rayon. Fidele a ±1 px pres, suffisant pour juger.
- **Images** : un `rbxassetid://` ne s'affiche pas en HTML. La preview montre un
  placeholder avec le nom du noeud et le `scaleType`. Juger position/taille/
  cadrage, pas le contenu du visuel.
- **TextScaled** : approxime par mesure dans la preview ; en jeu Roblox fait son
  propre calcul. Rester a quelques pixels pres.

## 3. Responsive — tester avant de livrer

Piege projet recurrent (memoire) : **panneaux a taille fixe = joueur coince sur
mobile** (croix/bouton hors ecran). La preview embarque un **selecteur
d'appareil** :

- Desktop 1280x720
- Tablette 1024x768
- Phone paysage 896x414
- Phone portrait 414x896

**ATTENTION AU BREAKPOINT DU TELEPHONE EN PAYSAGE** : 896×414 a une largeur
≥ 760, il tombe donc dans `tablet`, PAS dans `phone`. Une adaptation mobile qui
ne cible que `portrait` laisse le telephone couche avec la mise en page desktop
dans 414 px de haut — c'est la que ca casse. Les surcharges mobiles se posent
donc en `portrait` **et** `tablet`.

Pour chaque nouvel ecran, verifier dans les 4 (surtout Phone portrait ET Phone
paysage) que :

1. la croix / le bouton de fermeture reste **entierement a l'ecran** ;
2. le contenu ne deborde pas et reste lisible ;
3. les zones tactiles font au moins ~44 px de cote sur Phone ;
4. **aucune information vitale ne part sous le pli** en paysage (la jauge
   d'argent de la renaissance etait hors ecran : refuse en review) ;
5. **pas de vide** : une fenetre plus haute que son contenu se voit
   immediatement (« ca prend de la place pour rien »). Si le contenu est
   compact, la hauteur passe en OFFSET fixe, pas en scale.

Recettes pour un panneau robuste sur mobile :

- Ancrer au centre : `anchor [0.5,0.5]`, `position [0.5,0,0.5,0]`.
- Taille en **scale** plafonnee par un offset max, ou scale + `aspectRatio`.
- Croix de fermeture ancree **dans** le panneau (`anchor [1,0]`, position en haut
  a droite) — jamais en offset absolu depuis le coin de l'ecran.
- Voile plein ecran INVISIBLE derriere le panneau (`fill "none"`) qui ferme au
  tap — pattern « tap-to-close ». Il ne teinte plus l'ecran dans cette DA.
- `maxSize`/`minSize` sur le panneau : la taille suit l'ecran en scale mais
  reste bornee en pixels (sept cartes ne tiennent pas dans une hauteur fixe).
- **Un comparatif ou une paire de grandes cartes ne passe PAS tel quel sur
  mobile** : prevoir une variante compacte — un bandeau d'UNE ligne par carte
  (« R0 ×1 ⭐0 🏠1/4 » → fleche → « R1 ×1,5 … »), pose dans le meme parent,
  `visible: false` par defaut et `visible: true` en `portrait` + `tablet`
  pendant que les grandes cartes font l'inverse. Le controleur remplit les
  deux jeux de labels. Reference : `hyperui/renaissance` > CompareMini.
- **Gagner la hauteur avant d'accepter un scroll** : une barre de boutons
  empilee passe sur une seule rangee hors portrait (reference :
  `hyperui/echange` > ViewSession), les paddings se resserrent par variants.

## 4. Screenshot headless (auto-verification)

Comme HyperBlox, on peut screenshoter la preview sans navigateur pour
s'auto-critiquer avant de montrer :

```powershell
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --headless=new --disable-gpu `
  --no-first-run --disable-background-networking --disable-sync --disable-extensions `
  "--user-data-dir=$env:TEMP\hyperui-chrome" --window-size=1400,900 `
  --virtual-time-budget=4000 --hide-scrollbars `
  "--screenshot=<chemin-absolu>\shot.png" "file:///<chemin-absolu>/preview.html?device=phone-portrait"
```

Parametres d'URL de la preview : `?device=desktop|tablet|phone|phone-portrait`
et `?inset=1` (afficher la GUI inset topbar). Utiles pour screenshoter un
appareil precis.
