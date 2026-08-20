# Exemples HyperUI — la planche des 18 ecrans

![Les 18 ecrans en desktop](planche-desktop.png)

![Les memes en telephone portrait](planche-phone-portrait.png)

Les deux planches ci-dessus sont l'etat de la DA « Verdure & riviere » au
**20/08/2026**, jour ou les dix-huit ecrans du jeu sont passes dessus (les six
derniers — store, farm, equipe-prep, discord, refus-incubation, tuto — venaient
encore du « temple nautique » en marbre blanc).

**A quoi elles servent.** Avant de dessiner un ecran de plus : y chercher celui
qui ressemble le plus a ce qu'on veut faire, et partir de SON `ui.json`. Apres une
salve qui touche a la base commune (`theme.json`, `templates/viewer.html`, une
regle de `components.md`), les dix-huit changent ENSEMBLE — les relire d'un coup
est le seul moyen de voir la regression qu'on vient d'introduire ailleurs.

Ce qu'on y relit, dans cet ordre : le **contour des textes** (aucun bord rase),
la **croix entierement a l'ecran**, le **titre qui deborde sans etre tranche**,
et l'**absence de vide** en bas de fenetre.

## Quel ecran copier, pour quoi

| ecran | ce dont il est la reference |
| --- | --- |
| `settings` | la plus simple : panneau + pistes audio sans cadre + lignes de reglage a nu |
| `quotidien` | grille de recompenses + carte vedette qui passe en bandeau en portrait |
| `playtime` | grille + barre de progression + cartes qui raccourcissent sur mobile |
| `cadeau-depart` | pop-up a hauteur de contenu CONNUE, posee en offset et pas en scale |
| `refus-incubation` | pop-up qui explique un refus : bandeau rouge + carte de promesse |
| `sac`, `brocante`, `index` | la carte EST le modele — vignette 3D pleine carte, voile sombre, halo teinte par la rarete |
| `store` | ecran de rayons : un bandeau de titre par rayon, jamais de boite autour du groupe |
| `equipe-prep` | deux colonnes nues qui se PILENT en portrait |
| `farm` | deux etats dans un meme panneau (grille d'etages ↔ panneau d'expedition) |
| `echange`, `renaissance` | identite de couleur par `theme-*.json` (orange, rose) + comparatif compact sur mobile |
| `alchimiste` | le plus dense : hauteur en offset calculee section par section |
| `tuto` | le seul HUD : pas de scrim, pas de croix, rien de modal |
| `discord` | les champs de SAISIE (les seuls endroits ou Gotham et un fond blanc sont permis) |
| `cosmetiques` | bandeau de rotation avec sablier et temps restant (regle 14) |
| `vestiaire` | liste de choix a etat unique (une tenue equipee a la fois) |

## Refaire les planches

Elles ne sont qu'un montage des `shot-*.png` de chaque dossier : **refaire les
captures d'abord**, sinon la planche montre l'etat d'hier.

```powershell
# 1. les captures, ecran par ecran (design-system.md § screenshot headless)
# 2. le montage
node hyperui/_outils/planche.mjs desktop
node hyperui/_outils/planche.mjs phone-portrait
Start-Process hyperui\_planche-desktop.html
```

Le HTML produit est au `.gitignore` (il se refait en une commande). Ce qui est
versionne, c'est l'IMAGE de la planche, ici, parce qu'elle date un etat : celle
du 20/08 restera lisible meme quand les captures auront bouge.
