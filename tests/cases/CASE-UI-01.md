# CASE-UI-01 — Parcours mobile simplifié du contributeur

**Spec couverte :** SPEC-UI-01
**Exigences :** REQ-012, REQ-023
**Version :** 2.4

## Conditions d'exécution

Les tests sont réalisés dans un environnement isolé avec des données fictives.

Les configurations de référence sont :

- smartphone compact : largeur de 320 pixels CSS ;
- smartphone courant : largeur de 390 pixels CSS ;
- zoom à 400 % à partir d'une largeur initiale de 1 280 pixels CSS ;
- orientation portrait.

La largeur de 320 pixels CSS et le zoom à 400 % correspondent au critère WCAG 1.4.10 « Redistribution » et au critère RGAA 10.11.

Les vérifications sont réalisées avec une émulation mobile et complétées par un parcours sur un smartphone physique.

Le navigateur, sa version, le système d'exploitation et les dimensions utilisés sont renseignés lors de l'exécution.

Chaque test repart d'un jeu de données réinitialisé.

L'horloge est simulée au 15/09/2026 à 09:00 dans le fuseau horaire Indian/Reunion.

Les contrôles d'autorisation sont réalisés au niveau de l'API en complément des vérifications visuelles.

## Jeu de données de référence

### Utilisateurs

| Utilisateur | Rôle | État |
|---|---|---|
| Julien | ADMIN | Actif |
| Thomas | CONTRIBUTOR | Actif |
| Marc | CONTRIBUTOR | Actif |
| Paul | CONTRIBUTOR | Désactivé |

Les utilisateurs actifs ont terminé leur parcours d'initialisation du mot de passe, sauf indication contraire.

### Actions

| ID | Libellé | Actif | Échéance | Statut | Assigné |
|---|---|---|---|---|---|
| A | Vérifier les sauvegardes | PC accueil | 14/09/2026 | TODO | Thomas |
| B | Mettre à jour l'antivirus | PC accueil | 15/09/2026 | TODO | Thomas |
| C | Contrôler les accès | Local | 20/09/2026 | IN_PROGRESS | Thomas |
| D | Vérifier le matériel | Local | 10/10/2026 | TODO | Thomas |
| E | Vérifier l'onduleur | PC accueil | 12/09/2026 | DONE | Thomas |
| F | Vérifier les postes | PC bureau | 15/09/2026 | TODO | Marc |

Chaque action est rattachée à un risque dans le modèle de données.

### Commentaires

| Action | Auteur | Visibilité | Contenu |
|---|---|---|---|
| C | Julien | Partagé | « Les badges sont dans le tiroir du bureau. » |
| C | Julien | Réservé au bureau | « Vérifier si Marc a encore un double des clés. » |

Les informations relatives aux risques ne doivent pas être retournées aux contributeurs.

## TC-01 — Connexion depuis un smartphone

**Scénario source :** SC-01.

**Données d'entrée :**
- Thomas possède un compte actif.
- Informations de connexion valides.
- Configuration mobile de référence.

**Étapes :**
1. Ouvrir SecuTrack depuis le navigateur.
2. Renseigner les informations de connexion.
3. Valider le formulaire.
4. Consulter la première page du contributeur.

**Résultat attendu :**
- Les champs et commandes sont accessibles.
- L'authentification réussit.
- La première page du contributeur est accessible.
- Aucun ordinateur n'est nécessaire.
- Aucun défilement horizontal de la page n'empêche la réalisation du parcours.

**Résultat obtenu :** à remplir à l'exécution.

## TC-02 — Consultation des échéances depuis un smartphone

**Scénario source :** SC-02.

**Données d'entrée :** Thomas authentifié et jeu de données de référence.

**Étapes :**
1. Consulter sa première page dans chaque configuration mobile.
2. Examiner les sections d'échéances.
3. Vérifier les informations affichées.

**Résultat attendu :**
- A apparaît dans la section « En retard ».
- B apparaît dans la section « Aujourd'hui ».
- C apparaît dans la section « 7 jours suivants ».
- D et E ne figurent pas dans ces sections.
- F n'est pas accessible à Thomas.
- Le libellé de chaque action et celui de son actif sont lisibles.
- Les indications de retard restent compréhensibles sans dépendre uniquement de la couleur.

**Résultat obtenu :** à remplir à l'exécution.

## TC-03 — Consultation de la liste et du détail

**Scénario source :** SC-03.

**Données d'entrée :** Thomas authentifié.

**Étapes :**
1. Consulter sa liste d'actions.
2. Ouvrir le détail de D.
3. Examiner les informations retournées par l'API.
4. Reproduire le parcours dans chaque configuration mobile.

**Résultat attendu :**
- A, B, C, D et E sont accessibles selon leur état.
- D reste accessible malgré son échéance éloignée.
- F n'est pas accessible.
- Le libellé, l'actif, l'échéance et le statut de D sont lisibles.
- Aucune information relative au risque traité n'est retournée.

**Résultat obtenu :** à remplir à l'exécution.

## TC-04 — Clôture d'une action depuis un smartphone

**Scénario source :** SC-04.

**Données d'entrée :**
- A au statut TODO.
- C au statut IN_PROGRESS.
- Les deux actions sont assignées à Thomas.

**Étapes :**
1. Thomas consulte A depuis sa première page.
2. Il la marque comme terminée.
3. Thomas consulte C et la marque comme terminée.
4. Vérifier les états enregistrés et les historiques.
5. Actualiser la première page.

**Résultat attendu :**
- Les commandes de clôture sont utilisables sur écran tactile.
- A et C passent au statut DONE.
- La réussite de chaque opération est identifiable.
- A disparaît de la section « En retard ».
- C disparaît de la section « 7 jours suivants ».
- A et C restent identifiables comme terminées dans la liste.
- Les changements effectifs sont enregistrés dans leurs historiques.

**Résultat obtenu :** à remplir à l'exécution.

## TC-05 — Échec d'une clôture depuis un smartphone

**Scénario source :** SC-05.

**Données d'entrée :**
- Action A active.
- Thomas authentifié.
- Simulation contrôlée d'un échec empêchant l'enregistrement de la clôture.

**Étapes :**
1. Thomas tente de marquer A comme terminée.
2. Déclencher l'échec prévu dans l'environnement de test.
3. Examiner l'interface.
4. Rétablir les conditions normales de communication.
5. Consulter de nouveau A.

**Résultat attendu :**
- L'interface ne confirme pas une clôture qui n'a pas abouti.
- Un retour compréhensible informe Thomas de l'échec.
- A reste au statut TODO.
- A reste identifiable comme étant en retard.
- Aucun événement métier de clôture réussie n'est enregistré.

**Résultat obtenu :** à remplir à l'exécution.

## TC-06 — Respect des permissions sur mobile

**Scénario source :** SC-06.

**Données d'entrée :** Thomas authentifié depuis une configuration mobile.

**Étapes :**
1. Consulter les actions de Thomas.
2. Vérifier les données retournées pour une action autorisée.
3. Vérifier le refus d'accès au détail et à l'historique de F.
4. Vérifier le refus d'accès aux ressources administratives.
5. Comparer les restrictions avec celles appliquées sur ordinateur.

**Résultat attendu :**
- Seules les actions actuellement assignées à Thomas sont accessibles.
- Aucune information relative aux risques traités n'est retournée.
- L'accès à F et aux ressources administratives est refusé.
- Les permissions ne dépendent pas de la taille de l'écran ni du type d'appareil.

**Résultat obtenu :** à remplir à l'exécution.

## TC-07 — Lisibilité du parcours mobile

**Scénario source :** SC-07.

**Données d'entrée :** configurations de 320 et 390 pixels CSS, puis zoom à 400 % à partir d'une largeur de 1 280 pixels CSS.

**Étapes :**
1. Parcourir les écrans de connexion, première page, liste et détail des actions.
2. Vérifier les textes et commandes nécessaires.
3. Reproduire les interactions avec un écran tactile ou une émulation adaptée.

**Résultat attendu :**
- Aucun défilement horizontal de la page n'est nécessaire.
- Les commandes essentielles restent utilisables.
- Aucun chevauchement ne rend une commande inaccessible.
- Aucun survol à la souris n'est nécessaire pour effectuer le parcours principal.
- Les informations métier nécessaires restent lisibles.
- Les échéances et retards restent compréhensibles sans dépendre uniquement de la couleur.

**Référence :** WCAG 1.4.10, RGAA 10.11, CR-02/Q41, CT-06.

**Résultat obtenu :** à remplir à l'exécution.

## TC-08 — Déconnexion depuis un smartphone

**Scénario source :** SC-08.

**Données d'entrée :** Thomas possède une session mobile authentifiée.

**Étapes :**
1. Utiliser la commande de déconnexion.
2. Vérifier que la session terminée ne permet plus d'accéder aux ressources protégées.
3. Effectuer une nouvelle connexion valide.

**Résultat attendu :**
- La commande est accessible depuis le smartphone.
- La session prend fin.
- Les accès protégés nécessitent une nouvelle authentification.

**Résultat obtenu :** à remplir à l'exécution.

## TC-09 — Contributeur sans action assignée

**Scénario source :** cas limites.

**Préparation :** Marc ne possède aucune action assignée.

**Étapes :**
1. Marc se connecte depuis son smartphone.
2. Consulter sa première page et sa liste d'actions.

**Résultat attendu :**
- Un état vide compréhensible est affiché.
- Aucune action d'un autre utilisateur n'est présentée.
- Aucun message d'erreur injustifié n'est affiché.

**Résultat obtenu :** à remplir à l'exécution.

## TC-10 — Libellés longs

**Scénario source :** SC-07 et cas limites.

**Données d'entrée :** action et actif possédant des libellés longs.

**Étapes :**
1. Consulter l'action à 320 pixels CSS.
2. Vérifier la lisibilité des informations.
3. Accéder au détail et utiliser la commande de clôture.

**Résultat attendu :**
- Les libellés complets restent accessibles.
- Les textes ne masquent pas les commandes essentielles.
- La clôture reste réalisable sans défilement horizontal de la page.

**Résultat obtenu :** à remplir à l'exécution.

## TC-11 — Changement obligatoire du mot de passe sur mobile

**Scénario source :** SC-01 et cas limites.

**Préparation :** le compte de Marc nécessite un changement obligatoire de mot de passe.

**Étapes :**
1. Marc s'authentifie avec son mot de passe provisoire.
2. Vérifier l'accessibilité du formulaire de changement.
3. Définir un nouveau mot de passe conforme.
4. Consulter son espace contributeur.

**Résultat attendu :**
- Le changement obligatoire peut être réalisé depuis le smartphone.
- Les fonctionnalités métier restent inaccessibles avant la fin du parcours.
- Après le changement réussi, Marc accède à son espace.
- Aucun ordinateur n'est nécessaire.

**Résultat obtenu :** à remplir à l'exécution.

## TC-12 — Compte désactivé sur mobile

**Scénario source :** SC-06 et cas limites.

**Données d'entrée :**
- Paul possède un compte désactivé.
- Thomas possède initialement une session mobile valide.

**Étapes :**
1. Vérifier le refus de connexion de Paul.
2. Julien désactive le compte de Thomas.
3. Thomas effectue une nouvelle consultation avec sa session mobile initiale.

**Résultat attendu :**
- Paul ne peut pas se connecter.
- Thomas perd immédiatement l'accès aux ressources protégées après sa désactivation.
- Aucune donnée protégée n'est retournée.
- Les restrictions sont identiques à celles appliquées sur ordinateur.

**Résultat obtenu :** à remplir à l'exécution.

## TC-13 — Transitions et commentaires depuis un smartphone

**Scénario source :** périmètre du parcours mobile.

**Données d'entrée :** Thomas authentifié sur un smartphone, en configurations de 320 et 390 pixels CSS ; actions B, C et E ; commentaires de l'action C. Le jeu de données est réinitialisé entre les deux configurations.

**Étapes :**
1. Commencer l'action B, puis l'interrompre.
2. Consulter le détail de l'action C et ses commentaires.
3. Rédiger un commentaire sur l'action C.
4. Consulter l'action E, terminée, et rédiger un commentaire signalant une erreur de clôture.
5. Demander, par l'API, la réouverture de l'action E.

**Résultat attendu :**
- B passe de TODO à IN_PROGRESS puis revient à TODO ; les commandes sont utilisables sur écran tactile.
- Le commentaire partagé de Julien est affiché sur l'action C.
- Le commentaire réservé au bureau n'est ni affiché ni transmis par l'API, et son existence n'est pas signalée.
- Le commentaire de Thomas est enregistré comme commentaire partagé.
- Le signalement sur E est enregistré sans modifier son statut.
- La réouverture de E est refusée ; E reste DONE.

**Résultat obtenu :** à remplir à l'exécution.

## TC-14 — Sollicitation du bureau sur smartphone

**Scénario source :** SC-09.

**Exigence :** REQ-023.

**Étapes :**
1. Sur 320 et 390 px CSS en portrait, ouvrir une tâche active autorisée.
2. Vérifier le libellé et la case décochée ; l'activer au toucher et au clavier ; ajouter un commentaire avec sollicitation.
3. Ajouter un commentaire ordinaire ; recommencer sur une tâche DONE.
4. Tenter un commentaire vide, puis simuler un échec d'ajout.

**Résultat attendu :**
- La case est identifiable, associée à son libellé, décochée par défaut et utilisable sans défilement horizontal.
- La sollicitation reste facultative ; les commentaires partagés sont enregistrés avec ou sans demande, quel que soit le statut autorisé.
- Aucun contrôle administratif n'apparaît ; le retour est proche du formulaire.
- En cas d'échec, aucune réussite fictive ; le brouillon et le choix restent disponibles si l'autorisation est valide.

**Résultat obtenu :** à remplir à l'exécution.
