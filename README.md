<p><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/"><img src="visuels/projets.png" width="129" alt="Mes projets"></a> &nbsp; <a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#AN/video"><img src="visuels/lecture.png" width="154" alt="Vidéo Power BI"></a> <a href="09_Note/Synthese.pdf"><img src="visuels/fiche.png" width="147" alt="Synthèse PDF"></a> <a href="#fichiers-et-code"><img src="visuels/sources.png" width="162" alt="Fichiers et code"></a></p>

<img src="visuels/entete.jpg" width="100%" alt="Ateliers Nova · Pourquoi Lyon dépense-t-il plus en produisant moins ?">

<table><tr><td width="43%"><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#AN/video"><img src="visuels/demo.jpg" width="100%" alt="Voir la vidéo Power BI · Ateliers Nova"></a></td><td valign="middle"><strong>En 2026, Lyon fabrique 1 881 pièces de moins que prévu. À ce volume, les coûts dépassent de 137 965 € ce que prévoyait le tarif standard.</strong><br><br>Je commencerais par les lots d’août. Sur 668 rebuts, 283 concernent les dimensions. Même en les supprimant tous, l’atelier dépasserait encore le plafond de 375 pièces.</td></tr></table>

| Pièces produites | Pièces écartées | Écart au budget |
| :--- | :--- | :--- |
| **154 293** | **5 984** | **+104 107 €** |

Aissatou Diallo · Données simulées · [Télécharger la vidéo MP4](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/14_Videos/AN_PowerBI_Aissatou_Diallo.mp4) · [Rapport détaillé](08_Analyse/Analyse.pdf)

## Ma démarche

Pour chaque atelier et chaque mois, je recalcule le budget au volume réellement produit. Je sépare ensuite l’effet du volume de celui du coût unitaire et je rapproche les motifs de rebut des quantités écartées.

**Point de vigilance**

Pour chiffrer les économies possibles, il reste à déterminer quels coûts disparaîtraient réellement avec les défauts.

## Fichiers et code

<a href="https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/archive/refs/heads/main.zip"><img src="visuels/zip.png" width="152" alt="Télécharger le projet complet en ZIP"></a>

Pour consulter les résultats sans logiciel supplémentaire, ouvrez la synthèse ou la vidéo. Pour explorer les mesures dans Power BI Desktop, décompressez le ZIP Power BI dans un dossier court et ouvrez **Aissatou_Diallo_AN.pbip** en conservant les dossiers associés. La vidéo illustre le fonctionnement attendu du rapport. Les contrôles locaux sont détaillés dans la [fiche de validation](17_Tests/Validation.pdf).

| Ressource | Contenu | Accès |
| --- | --- | --- |
| Synthèse | Décision proposée et principaux chiffres | [PDF](09_Note/Synthese.pdf) |
| Analyse détaillée | Hypothèses, résultats et limites | [PDF](08_Analyse/Analyse.pdf) |
| Power BI | Projet PBIP, modèle et fichiers associés | [ZIP](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/01_BI/AN_BI_Aissatou_Diallo.zip) |
| Guide Power BI | Ouverture du rapport et navigation | [PDF](01_BI/Guide/Guide.pdf) |
| Excel | Classeur de pilotage | [XLSX](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/03_Excel/Donnees_Production.xlsx) |
| SQL | Budget.sql | [SQL](04_SQL/Budget.sql) |
| Base SQLite | Données et vues à interroger | [SQLite](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/07_Data/Production.sqlite) |
| Mesures DAX | Définition et calcul des indicateurs | [DAX](01_BI/DAX/Mesures.dax) |
| Python | Préparation et analyse | [PY](05_Python/Analyse.py) |
| Notebook | Étapes de calcul et interprétation | [IPYNB](05_Python/Diagnostic.ipynb) |
| Modélisation | Limites de la modélisation | [MD](06_DL/Limites.md) |
| Données | Production.csv | [CSV](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/07_Data/Production.csv) |
| Présentation | Support de restitution | [PPTX](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/10_Slides/Comite.pptx) |
| Contrôles | Vérifications effectuées et limites | [PDF](17_Tests/Validation.pdf) |
| Vidéo | Aperçu simulé du rapport Power BI | [MP4](https://github.com/AissatouDiallo-Portfolio/Ateliers-Nova/raw/refs/heads/main/14_Videos/AN_PowerBI_Aissatou_Diallo.mp4) |

## Vérifier le résultat

Exécuter Budget.sql sur une copie de Production.sqlite. Pour Lyon, l’effet volume de −33 858 € et l’effet coût de +137 965 € donnent un dépassement de 104 107 €.

[Requêtes SQL](04_SQL) · [Scripts Python](05_Python) · [Données](07_Data) · [Documentation Power BI](01_BI) · [Tests](17_Tests)

---

© Aissatou Diallo · [Conditions de réutilisation](NOTICE.md) · [Mes projets](https://aissatoudiallo-portfolio.github.io/Horizon-Group/)
