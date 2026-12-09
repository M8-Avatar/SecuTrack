# CASE-UI-02 — Impression lisible des écrans principaux

**Spec couverte :** SPEC-UI-02
**Exigences :** REQ-019, REQ-023
**Version :** 2.4

## Conditions d'exécution

Les tests utilisent des comptes et des données fictifs dans un environnement isolé.

Le format de papier de référence est A4.

L'orientation portrait ou paysage est renseignée pour chaque écran testé.

Les vérifications utilisent la fonction d'impression du navigateur.

Le rendu est contrôlé à partir de l'aperçu avant impression et d'une impression papier ou d'un document obtenu avec la fonction d'impression du navigateur.

Le navigateur, sa version et les paramètres d'impression sont renseignés lors de l'exécution.

Chaque test repart d'un jeu de données réinitialisé.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle | État |
|---|---|---|
| Julien | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |

### Actifs

| ID | Libellé | Données sensibles |
|---|---|---|
| AST-01 | PC accueil | Oui |
| AST-02 | Local | Non |
| AST-03 | PC bureau | Oui |

### Risques

Le tableau de bord contient des risques permettant de représenter les différents niveaux de criticité prévus par le modèle métier.

### Actions

| ID | Libellé | Actif | Échéance | Statut | Assigné |
|---|---|---|---|---|---|
| A | Vérifier les sauvegardes | PC accueil | 14/09/2026 | TODO | Thomas |
| B | Contrôler les accès | Local | 15/09/2026 | IN_PROGRESS | Thomas |
| C | Vérifier le matériel | PC bureau | 20/09/2026 | TODO | Julien |
| D | Vérifier l'onduleur | PC accueil | 12/09/2026 | DONE | Thomas |

Date de référence : 15/09/2026, fuseau Indian/Reunion.

L'action A est donc en retard.

### Commentaires

| Action | Auteur | Visibilité | Contenu |
|---|---|---|---|
| A | Julien | Partagé | « Sauvegarde du mois d'août à contrôler en priorité. » |
| A | Julien | Réservé au bureau | « Relancer le prestataire sur la facture impayée. » |

### Liste volumineuse

Pour TC-05 et TC-09, la liste des actions est complétée par des actions fictives, de sorte que la vue filtrée « actions de Thomas » produise plusieurs pages A4 à l'impression et, si la liste comporte une pagination à l'écran, plusieurs pages à l'écran.

## TC-01 — Impression du tableau de bord

**Scénario source :** SC-01.

**Données d'entrée :** Julien authentifié et tableau de bord alimenté par le jeu de données.

**Étapes :**
1. Consulter le tableau de bord.
2. Ouvrir l'aperçu avant impression.
3. Obtenir le rendu imprimé.
4. Comparer les informations métier avec celles de l'écran consulté.

**Résultat attendu :**
- Le feu tricolore présente les catégories Critique, Majeur et Acceptable avec leurs effectifs.
- Le compteur des actions en retard est présent.
- Le résumé synthétique tient sur une page A4.
- Aucune description détaillée des risques n'est présente.
- Le rendu est lisible sur le format de papier retenu.

**Sous-cas CR-04/Q73 :** préparer une demande en attente et un traitement antérieur par des commentaires distincts. Vérifier les trois vues imprimables, dont le bilan par période lorsqu'il est livré : aucune section, aucun état, contenu, compteur, auteur/date ou autre métadonnée de demande dans les données imprimables ni le rendu, même masqué. Les effectifs de criticité et le compteur des retards restent inchangés. Le statut métier de l'action demeure un champ distinct.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Impression de la cartographie des actifs

**Scénario source :** SC-02.

**Données d'entrée :** Julien authentifié et cartographie contenant AST-01 à AST-03.

**Étapes :**
1. Consulter la cartographie.
2. Ouvrir l'aperçu avant impression.
3. Examiner le rendu obtenu.

**Résultat attendu :**
- Les actifs de la vue consultée sont identifiables.
- Leurs libellés sont lisibles.
- Les indications relatives aux données sensibles restent compréhensibles lorsqu'elles sont affichées dans la vue.
- Aucune information métier essentielle n'est masquée ou tronquée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Impression de la liste des actions

**Scénario source :** SC-03.

**Données d'entrée :** liste contenant A, B, C et D.

**Étapes :**
1. Julien consulte la liste des actions.
2. Ouvrir l'aperçu avant impression.
3. Examiner les informations imprimables.

**Résultat attendu :**
- Les actions de la vue consultée restent identifiables.
- Les libellés, échéances, statuts et assignés affichés restent lisibles.
- A est identifiable comme étant en retard.
- Toutes les actions correspondant aux filtres sont présentes, indépendamment de la pagination de l'écran.
- Aucun commentaire n'est présent.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Adaptation de la présentation au papier

**Scénario source :** SC-04.

**Données d'entrée :** tableau de bord, cartographie et liste des actions.

**Étapes :**
1. Ouvrir successivement les trois écrans.
2. Consulter leur aperçu avant impression.
3. Examiner les éléments présents dans le rendu.

**Résultat attendu :**
- Le titre de chaque écran permet d'identifier son contenu.
- Les menus et commandes interactives non nécessaires sont masqués.
- Les informations métier essentielles restent présentes.
- Aucun élément d'interface ne recouvre les données imprimées.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Impression de contenus sur plusieurs pages

**Scénario source :** SC-05.

**Préparation :** liste volumineuse, filtrée sur les actions de Thomas, nécessitant plusieurs pages A4.

Si la liste comporte une pagination à l'écran, consulter une page intermédiaire avant de déclencher l'impression.

En l'absence de pagination à l'écran, utiliser une liste filtrée suffisamment volumineuse pour produire plusieurs pages physiques lors de l'impression.

**Étapes :**
1. Afficher la liste filtrée à l'écran.
2. Ouvrir l'aperçu avant impression.
3. Consulter l'ensemble des pages produites.
4. Comparer les lignes imprimées avec l'ensemble des lignes filtrées.

**Résultat attendu :**
- Le contenu se répartit sur plusieurs pages papier.
- Chaque action correspondant aux filtres apparaît exactement une fois.
- Aucune action correspondant aux filtres n'est omise.
- Les informations restent identifiables après les changements de page.
- Aucune donnée essentielle n'est rendue illisible par la pagination.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Impression en niveaux de gris

**Scénario source :** SC-06.

**Données d'entrée :**
- Tableau de bord contenant plusieurs niveaux de criticité.
- Actifs avec et sans données sensibles.
- Liste comprenant une action en retard.

**Étapes :**
1. Ouvrir l'impression de chaque écran concerné.
2. Sélectionner une restitution en noir et blanc ou en niveaux de gris.
3. Examiner les indicateurs métier.

**Résultat attendu :**
- Les niveaux de criticité restent identifiables.
- Les indications de sensibilité restent compréhensibles.
- Le retard de A reste identifiable.
- Les catégories du feu tricolore sont distinguées par des libellés et des symboles.
- La compréhension ne dépend pas uniquement des différences de couleur.

**Référence :** CR-03/Q65.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Respect des droits d'accès lors de l'impression

**Scénario source :** SC-07.

**Données d'entrée :** Thomas authentifié comme contributeur, puis Julien authentifié comme administrateur.

**Étapes :**
1. Thomas consulte une page contenant ses propres actions.
2. Il utilise la fonction d'impression du navigateur.
3. Examiner les données chargées et le contenu imprimable.
4. Vérifier que les écrans administratifs restent inaccessibles pour Thomas.
5. Julien imprime la liste des actions.

**Résultat attendu :**
- Seules les informations autorisées pour Thomas sont présentes.
- Les informations relatives aux risques traités ne sont pas transmises.
- Les données administratives globales ne sont pas chargées.
- L'impression ne modifie pas les permissions.
- Aucune impression, pour Thomas comme pour Julien, ne contient de commentaire ni de détail des risques.
- L'absence de présentation d'impression spécifique au contributeur ne constitue pas un échec de ce test.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Impression sans export dédié

**Scénario source :** SC-08.

**Données d'entrée :** Julien authentifié.

**Étapes :**
1. Utiliser la fonction d'impression du navigateur sur les écrans principaux.
2. Vérifier qu'aucun mécanisme dédié d'export n'est nécessaire à l'obtention du rendu.

**Résultat attendu :**
- Une impression lisible peut être obtenue.
- Aucun générateur de rapports propre à SecuTrack n'est requis.
- Aucun mécanisme dédié d'export CSV ou PDF n'est nécessaire.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Impression d'une vue filtrée ou paginée

**Scénario source :** SC-03 et cas limites.

**Préparation :** liste volumineuse, permettant un filtrage des actions.

Si la liste comporte une pagination à l'écran, consulter une page intermédiaire avant de déclencher l'impression.

En l'absence de pagination à l'écran, utiliser une liste filtrée suffisamment volumineuse pour produire plusieurs pages physiques lors de l'impression.

**Étapes :**
1. Appliquer le filtre « actions de Thomas ».
2. Si la liste est paginée à l'écran, consulter une page intermédiaire.
3. Ouvrir l'aperçu avant impression.
4. Comparer les actions imprimées avec l'ensemble des actions filtrées.

**Résultat attendu :**
- Les filtres appliqués sont respectés.
- Les actions exclues par le filtre ne sont pas ajoutées.
- Toutes les actions filtrées sont présentes, y compris celles des éventuelles pages d'écran non consultées.
- Chaque action correspondant aux filtres apparaît exactement une fois.
- Aucune action correspondant aux filtres n'est omise.
- L'impression ne devient pas un export exhaustif de la liste non filtrée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Écran sans donnée

**Scénario source :** cas limites.

**Préparation :** écran imprimable ne contenant aucune donnée métier.

**Étapes :**
1. Ouvrir l'écran.
2. Consulter l'aperçu avant impression.

**Résultat attendu :**
- Le titre de l'écran reste identifiable.
- L'absence de donnée est indiquée de manière compréhensible.
- Aucune donnée fictive n'est générée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Libellés longs

**Scénario source :** cas limites.

**Données d'entrée :** actifs et actions possédant des libellés longs.

**Étapes :**
1. Consulter les écrans concernés.
2. Examiner leur aperçu avant impression.
3. Vérifier les informations effectivement restituées.

**Résultat attendu :**
- Les libellés restent lisibles.
- Les informations essentielles ne sont pas perdues.
- Le contenu ne déborde pas de manière à rendre une information inaccessible.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Annulation et retour après impression

**Scénario source :** cas limites.

**Données d'entrée :** Julien consulte une liste d'actions.

**Étapes :**
1. Ouvrir l'impression puis l'annuler.
2. Vérifier l'état de la page.
3. Ouvrir de nouveau l'impression et terminer le parcours.
4. Revenir à l'écran interactif.
5. Comparer les données métier avant et après.

**Résultat attendu :**
- L'annulation ne modifie aucune donnée métier.
- L'impression ne modifie aucune donnée métier.
- Les commandes et fonctionnalités interactives restent utilisables après le retour à l'écran.

**Résultat obtenu :** à remplir à l'exécution.

## TC-13 — Exclusion des informations confidentielles

**Scénario source :** SC-09.

**Données d'entrée :** Julien authentifié ; action A avec un commentaire partagé et un commentaire réservé au bureau.

**Étapes :**
1. Julien consulte le détail de A et vérifie que les deux commentaires sont affichés à l'écran.
2. Il ouvre la présentation imprimable de la liste des actions, puis celle du tableau de bord.
3. Examiner le contenu imprimable et les données reçues pour la construire.

**Résultat attendu :**
- Aucun des deux commentaires n'est présent dans le contenu imprimable.
- Le commentaire réservé au bureau est totalement absent du contenu imprimable, y compris des éléments masqués.
- Aucune description détaillée de risque ou de point faible n'est présente.
- Les indicateurs agrégés du feu tricolore restent visibles.

**Sous-cas CR-04/Q73 :** préparer une demande en attente et un traitement antérieur par des commentaires distincts. Vérifier les trois vues imprimables, dont le bilan par période lorsqu'il est livré : aucune section, aucun état, contenu, compteur, auteur/date ou autre métadonnée de demande dans les données imprimables ni le rendu, même masqué. Les effectifs de criticité et le compteur des retards restent inchangés. Le statut métier de l'action demeure un champ distinct.

**Résultat obtenu :** à remplir à l'exécution.
