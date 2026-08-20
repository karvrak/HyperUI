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
renaissance ROSE (`hyperui/renaissance/theme-rose.json`), la brocante VIOLETTE
(`hyperui/brocante/theme-violet.json` — la couleur du kiosque du brocanteur dans
la base : la fenetre et l'endroit ou on l'ouvre se raccordent). L'override ne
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
- **`textTruncate` ne CLIPPE PAS le texte en jeu** (ecart corrige le 20/08) :
  Roblox raccourcit la chaine et pose une ellipse, le contour des glyphes n'est
  jamais rase. La maquette posait `overflow: hidden` sur le noeud et tranchait
  donc le contour a plat sur les quatre bords — trois ecrans ont ete rapportes
  comme « textes coupes » alors qu'ils etaient corrects en jeu. Le clip vit
  desormais sur le `span`, ecarte d'une gouttiere egale au rayon du contour.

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
6. **rien de tranche sur un bord** : `build.mjs` le CONTROLE desormais tout seul
   (gouttiere de contour, hauteur de boite, texte colle au bord d'une carte qui
   clippe — `components.md` regle 11). Un avertissement au build = un bord rase :
   il se corrige, il ne se commente pas. Reste a l'oeil le CIEL du titre
   debordant (regle 12), que le generateur ne sait pas mesurer.
7. **refaire les 4 captures avec `?inset=1`** : avec la barre Roblox, l'ecran
   utile d'un 720 tombe a 684 et d'un telephone couche a 378. Un ecran juge
   seulement sans inset passe la review et casse en jeu.

Recettes pour un panneau robuste sur mobile :

- **`minSize` NE DEPASSE JAMAIS 320 EN LARGEUR.** Un telephone portrait fait
  414 px : un `minSize` de 420 pousse la fenetre HORS de l'ecran — croix
  inaccessible, zero marge, contenu decale. C'est ce qui a fait refuser la
  brocante et les cosmetiques en review le 20/08, et ca ne se voit PAS sur les
  trois autres appareils. 320x300 est le plancher raisonnable.
- **`align` n'est pas une propriete reflowable** (`build.mjs > resolvePartial` ne
  reprend que `direction`, `cell`, `gap`, `padding`) : une grille « centree » par
  variant reste calee a gauche et laisse un vide a droite. On DIMENSIONNE donc
  les cellules pour qu'elles remplissent exactement la largeur utile de chaque
  breakpoint (largeur_grille - padding = n x cellule + (n-1) x gap).
- **Une carte de grille doit etre batie pour RACCOURCIR.** Le telephone couche
  n'a que 378 px utiles : une carte de 286 en sort tronquee, boutons compris.
  Tout ce qui compte (nom, boutons, prix) s'ancre au BAS, et le visuel prend sa
  hauteur en SCALE (`size [1,-16, 1,-134]`) — alors la hauteur de cellule peut
  varier par breakpoint sans que rien ne se chevauche. Avec des enfants ancres en
  offset depuis le HAUT, ce meme raccourci ecrase la carte.
- Ancrer au centre : `anchor [0.5,0.5]`, `position [0.5,0,0.5,0]`.
- Taille en **scale** plafonnee par un offset max, ou scale + `aspectRatio`.
- Croix de fermeture ancree **dans** le panneau (`anchor [1,0]`, position en haut
  a droite) — jamais en offset absolu depuis le coin de l'ecran.
- Voile plein ecran INVISIBLE derriere le panneau (`fill "none"`) qui ferme au
  tap — pattern « tap-to-close ». Il ne teinte plus l'ecran dans cette DA.
- `maxSize`/`minSize` sur le panneau : la taille suit l'ecran en scale mais
  reste bornee en pixels (sept cartes ne tiennent pas dans une hauteur fixe).
- **`minSize.X` doit rester SOUS 414** : une UISizeConstraint plus large que le
  telephone ECRASE la marge du variant `portrait` (le panneau reprend toute la
  largeur) et la croix nue, centree sur le coin, ressort de l'ecran. Un variant
  ne peut rien contre une contrainte. Constate sur le labo le 19/08 avec un
  minSize de 430 ; `hyperui/sac` porte encore un 420 a corriger.
- **Marge mobile de 44 px, pas 24** : la croix nue depasse de 27 px du panneau.
- **Un ecran a hauteur de contenu CONNUE se pose en OFFSET, pas en scale.** Une
  pile de sections (UIListLayout) a une hauteur exacte : `size [0.76,0,0,682]`.
  En scale + `maxSize`, le meme ecran laissait 80 px de vide en bas d'un 1080p
  ET tronquait sa derniere section des que maxSize plafonnait — les deux fautes
  a la fois. Reference : `hyperui/alchimiste`.
- **Le telephone COUCHE (896x414) tombe dans `tablet`** (largeur >= 760) : c'est
  la l'orientation par defaut de Roblox mobile, et 414 px de haut ne tiennent
  pas trois sections. Y prevoir des CARTES COMPACTES (`variants.tablet` sur la
  taille des cartes et la position de leur contenu) plutot que de laisser un CTA
  sous le pli. Et laisser ~70 px de hauteur en moins : le titre debordant, pose
  au-dessus du bord haut, sort de l'ecran si la fenetre prend toute la hauteur.
- **Un contrôleur qui anime une taille doit ecrire en SCALE dans une boite
  porteuse du variant** : en offsets, son battement (Heartbeat) ecrase la
  surcharge posee par `HResController` a chaque image. Reference : le foyer du
  labo (`Scene > Foyer > Feu`).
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

**Relire TOUS les ecrans d'un coup** — apres une salve qui touche a la base
commune (theme, viewer, une regle de style), les dix-huit ecrans changent
ensemble et les ouvrir un par un fait rater les regressions :

```powershell
node hyperui/_outils/planche.mjs desktop          # puis phone-portrait
Start-Process hyperui\_planche-desktop.html
```

La planche assemble les `shot-<appareil>.png` de chaque dossier en une page.
Refaire les captures AVANT, sinon elle montre l'etat d'hier.

## 5. Migrer un ecran de l'ancienne DA (releve du 20/08)

Les 18 ecrans sont passes en « Verdure & riviere » ce jour-la ; les six derniers
(`store`, `farm`, `equipe-prep`, `discord`, `refus-incubation`, `tuto`) ont ete
refaits d'un coup. Ce que la salve a coute, dans l'ordre ou ca a mordu :

1. **La boite du groupe saute, pas seulement les couleurs.** Un ecran migre a
   souvent un cadre `$paperSoft` cercle autour d'une grille ou d'une colonne :
   la regle 1 l'interdit (deux niveaux de fond maximum). Le rayon devient un
   titre de section + ses cartes, separe du suivant par l'espace.
2. **Un controleur qui ecrit `bouton.Text` empeche le contour de glyphes.** Sur
   un noeud REMPLI, `stroke` est un Border. Migrer le libelle dans un enfant
   `Txt` (fill:none) ET changer le controleur, ou a defaut poser un `textStroke`
   (TextStrokeColor3), qui reste la seule option pour un TextBox.
3. **L'alerte par la COULEUR DU TEXTE se remplace par un echange de
   PICTOGRAMME.** Partout ou l'ancien code faisait
   `lbl.TextColor3 = ROUGE / VERT`, on garde le blanc et on echange l'icone a
   cote (`StatusIco`, `InfoRow > Ico`). References : `discord` > StatusRow,
   `farm` > StateLine, `store` > Status, `equipe-prep` > InfoRow.
4. **REGLE_DEGRADE cote Lua.** Un controleur qui posait
   `bouton.BackgroundColor3 = couleur` sur un bouton a degrade sortait sombre et
   sature. Le fond reste BLANC et c'est le `UIGradient` qu'on repeint. Et on ne
   DETRUIT pas le degrade pour laisser passer la couleur (ce que faisait
   `ZonesController`) : on le repeint.
5. **Jamais un DEUXIEME UIGradient sur un noeud qui en a deja un** : Roblox n'en
   applique qu'un, et lequel n'est pas garanti. `StoreController.makeHero`
   ajoutait un voile blanc→accent par-dessus le degrade du gabarit.
6. **`Icones.poser(cadre, asset)` cree un enfant nomme `Icone`** et le REUTILISE
   s'il existe deja. Nommer `Icone` l'emplacement d'image du gabarit suffit donc
   a ce que le repli de la maquette et l'icone posee au runtime soient le meme
   noeud — sinon les deux se superposent.
7. **`previewOnly` sur les contenus de demo divise le poids du build.lua.** La
   boutique est passee de 154 Ko a 86 Ko en marquant ses cinq sections de
   maquette : ca compte face au plafond des 200 000 caracteres (CLAUDE.md).

### Deux pieges de FIDELITE de la maquette (pas des bugs, des ecarts)

- **`padding` ne decale PAS les enfants absolus en CSS, alors que l'UIPadding de
  Roblox SI.** Un pictogramme pose a `x = -26` dans un label qui porte 26 px de
  marge gauche tombe au bon endroit en jeu et 26 px trop a gauche dans la
  maquette. Poser l'icone de la MAQUETTE a `x = 0` : les deux tombent alors au
  meme pixel, et `Icones.prefixe` la repositionnera au runtime.
- **Un variant qui ne repose pas `anchor` recentre le noeud.** Surcharger la
  seule `position` d'un label ancre `[0.5, 0]` le laisse centre sur la nouvelle
  abscisse — il part hors du panneau. Le variant doit reposer `anchor` avec
  (constate sur `farm` > Sub en breakpoint `tablet`).
