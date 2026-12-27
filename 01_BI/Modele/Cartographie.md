# Performance industrielle | Chemins de filtre

Aissatou Diallo / Ateliers Nova

Les flèches suivent la propagation depuis les tables de référence vers le détail. Une flèche pointillée indique une relation inactive. Les paramètres de scénario peuvent rester sans relation physique.

```mermaid
flowchart LR
  T2["Sites"] --> T0["Production"]
  T3["Calendrier"] --> T0["Production"]
  T2["Sites"] --> T4["Rejets"]
  T3["Calendrier"] --> T4["Rejets"]
  T1["Causes"] --> T4["Rejets"]
```

## Lecture du modèle

Les 36 observations couvrent douze mois et trois sites. Le volume est insuffisant pour tirer une conclusion prédictive solide.

Sur 8 343 623 € budgétés, le coût atteint 8 532 536 €. Les effets de volume (+65 784 €) et de coût (+123 129 €) expliquent 188 913 € de dépassement.

Cette première étude porte sur les volumes, les rebuts et le budget. SteelWorks étudie des lots et décompose les coûts de fabrication.

## Habilitations

Les rôles restreignent des périmètres de lecture. Pour tester, ouvrir Modélisation, choisir Afficher comme et activer un seul rôle. Vérifier les totaux, le détail, les exclusions et le comportement après effacement. Les comptes et groupes se gèrent dans le service Power BI si le rapport est publié. Les droits de modification du modèle et les appartenances multiples demandent une vérification distincte.

Le fichier transmis peut être inspecté ou modifié par son destinataire. Les données intégrées à cet exercice sont simulées. Un rôle ne protège pas les copies locales des sources.

## Traçabilité

[Indicateurs et formules](Indicateurs.csv) · [Champs](Champs.csv) · [Relations et clés](Relations.csv) · [Permissions de lecture](Habilitations.csv)

La source de référence est le modèle sémantique du projet PBIP. Les exports Power Query et DAX séparés sont des copies pour lecture. Toute mise à jour impose de versionner les entrées, de rapprocher les agrégats et de rejouer la recette.
