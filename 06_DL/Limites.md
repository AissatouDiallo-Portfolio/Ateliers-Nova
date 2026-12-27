# À quelles conditions prédire les défauts ?

Aissatou Diallo / Ateliers Nova

Les 36 totaux atelier-mois ne permettent pas de tester sérieusement un réseau de neurones. Le mois d’août n’est observé qu’une fois par site. Les trois motifs sont connus après le contrôle et leur somme redonne exactement la cible. Les utiliser en entrée produirait une fuite d’information.

## Protocole avant tout investissement

1. Enregistrer un identifiant de lot, la ligne, la référence, les réglages horodatés et la mesure de contrôle. Conserver la mesure sous forme de cible séparée.
2. Geler les variables disponibles avant le contrôle. Comparer le taux historique par référence à une régression logistique. Tester un réseau sur les séries de capteurs seulement si le volume et la variété des incidents le permettent.
3. Séparer les périodes, garder les lots entiers et réserver un site au test de transfert. Vérifier le rappel sous une contrainte de contrôles par heure.
4. Faire suivre les alertes par l’équipe qualité et comparer les coûts des faux positifs au coût évitable documenté. Mesurer l’effet réel pendant un pilote avant déploiement.

Le résultat exploitable aujourd’hui est la décomposition des écarts par atelier et par mois. Aucun score prévisionnel n’est revendiqué.
