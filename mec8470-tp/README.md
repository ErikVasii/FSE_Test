# MEC8470 – Travaux pratiques

Source du site des travaux pratiques de MEC8470. Le site publié est ce que voient les étudiants ; ce dépôt est réservé à l'équipe enseignante.

## Organisation

```
Le site est dans le dossier mec8470-tp/ ; seul le workflow est à la racine du dépôt
(.github/workflows/, exigé par GitHub).

_quarto.yml            configuration du site (menu, thème, options)
index.qmd              page d'accueil : liste des TP, évaluation, oraux
tp0/index.qmd          énoncé du TP0
tp0/fichiers-etudiants/ fichiers distribués aux étudiants (bouton de téléchargement)
tp0/demo-mystran/      sortie réelle de MYSTRAN (console + .F06) utilisée par la démonstration
tp0/_outils.py         figures, étapes de la démonstration et lecture du .F06
CREDITS.md             auteurs, logiciels et licence
_freeze/               résultats de calcul mis en cache : À VERSIONNER
../.github/workflows/  publication automatique sur GitHub Pages (racine du dépôt)
```

Chaque TP a son dossier (`tp0/`, `tp1/`, …) et sa ou ses pages. Pour ajouter un TP : copier un dossier de TP (sa structure suit le gabarit commun : En bref, Objectifs, Mise en situation, Préparation, Démarche, Vérifier vos résultats, Préparer l'oral, Crédits), modifier `tp1/index.qmd`, puis ajouter ses pages dans la barre latérale (`sidebar`) de `_quarto.yml` et dans le tableau de `index.qmd`. Tout fichier `.dat` placé dans le dossier `fichiers-etudiants/` d'un TP est publié automatiquement. Chaque TP est aussi disponible en PDF (lien « Autres formats » sur la page).

## Modifier le contenu

- **Petite correction** : ouvrir le fichier `.qmd` sur GitHub, cliquer sur le crayon, modifier, puis proposer la modification (pull request).
- **Travail plus important** : cloner le dépôt et éditer dans VS Code avec l'extension Quarto.

Les fichiers `.qmd` sont du Markdown. Les figures des treillis sont tracées par du code Python dans le fichier : pour changer une géométrie, modifier les coordonnées dans la cellule correspondante.

## Prévisualiser en local

Prérequis : [Quarto](https://quarto.org/docs/get-started/), une distribution LaTeX pour les PDF (`quarto install tinytex`) et Python avec `pip install -r requirements.txt`.

```bash
cd mec8470-tp
quarto preview
```

Le site s'ouvre dans le navigateur et se met à jour à chaque sauvegarde.

## Publier

1. La première fois seulement : `quarto publish gh-pages`, puis dans *Settings → Pages* du dépôt, choisir la branche `gh-pages` comme source.
2. Ensuite, chaque `git push` sur `main` recompile et republie le site automatiquement (voir l'onglet *Actions*).

Après une modification de code Python, lancer `quarto render` en local et versionner le dossier `_freeze/` mis à jour.

## Version d'un trimestre

Au début de chaque trimestre, marquer la version distribuée :

```bash
git tag H2027
git push --tags
```

## Vérification des fichiers `.dat`

`tp0/fichiers-etudiants/TP0_fichier_depart.dat` a été exécuté avec MYSTRAN 19.0.0 sans modification. Il donne les résultats attendus (u3x = 0,4, u3y = −0,2). Avant chaque trimestre, relancer les fichiers distribués avec la version de MYSTRAN que les étudiants téléchargeront.

## Le TP1

Le TP1 a une page de présentation (`tp1/index.qmd`) et une page par séance (`tp1/seance-1.qmd` à `seance-4.qmd`).

```
tp1/_tp1.py                 figures du maillage, des CL et du chargement, lues dans le .dat ; anatomie du fichier
tp1/donnees/equipes.csv     valeurs par équipe (E, L1, L2, MC 460, HSS) : tableau en annexe et recherche interactive
tp1/donnees/hss.csv         dimensions des types de HSS
tp1/figures/                illustrations 3D extraites du syllabus PDF (à remplacer au besoin)
tp1/fichiers-etudiants/     fichier de départ, gabarit de case control (Nastran), chiffrier des contraintes
tp1/demo-mystran/           exécution de MYSTRAN sur le fichier de départ (extraits affichés en séance 1)
```

Les figures du maillage, des conditions limites et du chargement sont recalculées à partir de `TP1_fichier_depart.dat` : si le fichier change, les figures suivent. La recherche « Votre variante du design » ne fonctionne que dans la version HTML en ligne ; le PDF contient le tableau complet.

## Démonstration du TP0

La démonstration pas à pas (étape 1 du TP0) est décrite dans `tp0/_outils.py` (liste `ETAPES`). Au rendu, la page vérifie que `TP0_fichier_depart.dat` est identique au fichier construit par ces étapes : si l'un est modifié sans l'autre, le rendu échoue.

Les extraits du `.F06` et la figure des résultats sont lus dans `tp0/demo-mystran/`. Après un changement de version de MYSTRAN, relancer le calcul dans ce dossier :

```bash
cd mec8470-tp/tp0/demo-mystran
cp ../fichiers-etudiants/TP0_fichier_depart.dat .
mystran TP0_fichier_depart.dat > console.txt
rm TP0_fichier_depart.dat *.OP2 *.ERR
```

## Blocs partagés (une seule source)

Les informations utilisées à plusieurs endroits sont écrites **une seule fois**, dans des fichiers dont le nom commence par `_`. Quarto les insère dans les pages avec `{{< include … >}}`. Modifier le fichier partagé met à jour toutes les pages qui l'utilisent.

| Fichier | Contenu | Utilisé dans |
|---|---|---|
| `tp0/_exercice-donnees.qmd` | Données et convention de l'exercice | TP0 : mise en situation et étape 2 |
| `tp1/_ref-equipe.qmd` | Recherche des valeurs d'une équipe (mémorisée d'une page à l'autre) | TP1 : présentation, séances 1 et 2 |
| `tp1/_ref-maillage.qmd` | Maillage numéroté (repliable) | TP1 : séances 1 à 4 |
| `tp1/_ref-cl-chargement.qmd` | Conditions aux limites et chargement (repliable) | TP1 : séance 3 |
| `tp1/_profils-mc.qmd`, `_profils-i.qmd`, `_profils-hss.qmd` | Tableaux de profilés | TP1 : annexes, séances 1, 2 et 3 |
| `tp1/_formules-bogie.qmd`, `_formules-2mc.qmd`, `_formules-hss.qmd` | Formules de propriétés de section | TP1 : annexes, séances 1, 2 et 3 |

> [!WARNING]
> Après une modification d'un fichier partagé (`_*.qmd`, `_outils.py`, `_tp1.py`, ou un `.csv`), supprimez le dossier `_freeze/` du TP concerné avant `quarto render`. Le cache ne détecte que les changements dans la page elle-même, pas dans les fichiers qu'elle insère.

## Navigation

La barre latérale (`sidebar` dans `_quarto.yml`) liste tous les TP et les séances. Les boutons « précédent / suivant » en bas de page suivent son ordre. Pour ajouter une page, ajoutez-la à la barre latérale.

## Questions des oraux

Les questions des oraux ne sont **pas** dans ce dépôt, car le site est public. Les pages ne donnent que des pistes (section « Préparer l'oral »). Gardez les questions dans un document réservé à l'équipe enseignante.
