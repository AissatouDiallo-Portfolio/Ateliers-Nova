# Recette métier | Ateliers Nova

Aissatou Diallo / Ateliers Nova

## Résultats indépendants avec Python et SQLite

Analyse.py a validé les clés des 36 lignes, le rattachement des mois et les trois motifs par atelier puis exécuté les vues SQL. Les cellules de Diagnostic.ipynb ont été exécutées dans l’ordre. Les 36 lignes du classeur sont identiques à la table source embarquée.

| Site | Produites | Rebuts | Écart en € | Volume en € | Coût en € |
|---|---:|---:|---:|---:|---:|
| Lille | 138 728 | 4 548 | 38 388 | 22 236 | 16 152 |
| Lyon | 154 293 | 5 984 | 104 107 | −33 858 | 137 965 |
| Nantes | 172 303 | 5 626 | 46 418 | 77 406 | −30 988 |
| Ensemble | 465 324 | 16 158 | 188 913 | 65 784 | 123 129 |

Le coût réel de 8 532 536 € se compare à 8 343 623 € de budget initial et 8 409 407 € de budget flexible. Le solde inexpliqué doit être nul. La somme des 108 observations de motifs doit donner 16 158 rejets.

| Cible | Effort groupe | Somme des efforts par atelier |
|---|---:|---:|
| 2 % | 6 852 | 6 853 |
| 2,5 % | 4 525 | 4 526 |
| 3 % | 2 199 | 2 200 |
| 3,5 % | 0 | 584 |
| 4 % | 0 | 0 |

## Résultats des tests techniques

- 69 structures confrontées aux schémas Microsoft, 79 références de champs des visuels rapprochées du modèle, 7 requêtes M analysées. Le passage BIM vers TMDL et retour par TOM conserve 6 tables et 30 mesures.
- Chromium a parcouru les trois vues, vérifié les largeurs de 390 et 1 440 pixels, testé Lyon en août avec deux cibles, exporté la sélection et réinitialisé la page.
- Le diaporama comporte six pages de notes et cinq transitions Morph dans le fichier. La vidéo a été décodée en entier.

## Contrôles manuels à terminer

Dans Desktop, utiliser un seul rôle à la fois parmi Atelier_Lille, Atelier_Lyon et Atelier_Nantes. Les chiffres doivent correspondre à la ligne concernée et les motifs des autres sites doivent disparaître. Tester l’extraction depuis un site. Isoler Lyon en août. Sur 12 522 pièces, 668 ont été rejetées, dont 283 pour dimension, 217 pour surface et 168 pour assemblage. L’effort doit passer de 293 à 355 pièces en ramenant le seuil de 3 à 2,5 %.

Pour chaque exécution, essayer les données intégrées puis la source Excel et comparer les résultats de Verification.dax aux valeurs attendues. Vérifier les interactions, le retour, les infobulles et la réinitialisation.

Ces essais locaux incluent l’analyse lexicale du DAX et le contrôle des dépendances. Le moteur DAX, l’actualisation Power Query dans Desktop, les habilitations en session et l’exécution des applications Microsoft Office restent à vérifier. Le rendu LibreOffice et la présence des transitions dans le XML ne valident pas l’animation sous PowerPoint.
