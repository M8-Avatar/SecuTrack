# Matrice de contrôle d'accès (RBAC) — SecuTrack

**Version :** 2.4

**Sources :** CR-01/Q05, CR-01/Q13, CR-01/Q14, CR-01/Q16, CR-02/Q25, CR-02/Q26, CR-02/Q27, CR-02/Q28, CR-02/Q30, CR-02/Q31, CR-02/Q33, CR-02/Q38, CR-02/Q42, CR-02/Q43, CR-02/Q44, CR-02/Q54, CR-02/Q55, CR-02/Q56, CR-03/Q57, CR-03/Q60, CR-03/Q61, CR-03/Q62, CR-03/Q63, CR-03/Q64, CR-03/Q65, CR-04/Q68, CR-04/Q69, CR-04/Q70, CR-04/Q73, CR-04/Q75

**Règles métier :** R-01, R-02, R-03, R-08, R-09, R-10, R-11, R-12, R-14, R-17, R-19, R-20, R-22, R-23, R-24, R-25

**Rôles V1 :** Administrateur, Contributeur.

Le rôle « consultation seule » est hors périmètre V1 (CR-01/Q16).

## Convention

- ✓ = autorisé, sous réserve d'une authentification valide et des règles métier applicables.
- ✗ = interdit ; le serveur refuse l'opération et ne transmet aucune donnée non autorisée.
- △ = autorisé sous conditions, précisées dans la colonne Restrictions. Pour le contributeur, △ signifie que l'opération est autorisée uniquement sur les actions qui lui sont actuellement assignées et pour lesquelles il dispose d'une autorisation d'accès valide.

La colonne Version distingue les permissions disponibles en V1 (janvier 2027), en V1.1 (avant l'assemblée générale de fin juin 2027) ou dans une version ultérieure. Une permission ✗ reste refusée dans toutes les versions.

Les permissions du tableau supposent un compte actif ayant terminé son parcours d'initialisation du mot de passe.

Les permissions sont déterminées à partir de l'identité authentifiée, du rôle actuel, de l'état actuel du compte et, lorsque nécessaire, de l'assignation actuelle de la ressource et de la validité de l'autorisation d'accès.

La désactivation d'un compte entraîne la perte de tous ses droits d'accès, indépendamment du rôle précédemment détenu.

## Matrice

### Domaine AUTH — Authentification et gestion des comptes

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec | Version |
|---|---|---|---|---|---|
| Se connecter avec un compte actif | ✓ | ✓ | Informations de connexion valides et politique de sécurité respectée | SPEC-AUTH-02, SPEC-AUTH-03 | V1 |
| Se déconnecter | ✓ | ✓ | Session personnelle | SPEC-AUTH-03 | V1 |
| Effectuer un changement obligatoire de mot de passe | ✓ | ✓ | Compte personnel | SPEC-AUTH-04 | V1 |
| Consulter la liste des comptes | ✓ | ✗ | Comptes actifs et désactivés | SPEC-AUTH-05 | V1 |
| Consulter la fiche administrative d'un compte | ✓ | ✗ | Données nécessaires à l'administration | SPEC-AUTH-05 | V1 |
| Créer un compte contributeur | ✓ | ✗ | Adresse e-mail unique et données obligatoires valides | R-01, SPEC-AUTH-01 | V1 |
| Créer un compte administrateur | △ | ✗ | Maximum deux administrateurs actifs | R-02, SPEC-AUTH-01 | V1 |
| Promouvoir un contributeur actif vers ADMIN | △ | ✗ | Maximum deux administrateurs actifs | R-02, SPEC-AUTH-05 | V1 |
| Rétrograder un autre administrateur vers CONTRIBUTOR | △ | ✗ | Décision administrative au cas par cas | R-09, R-11, SPEC-AUTH-05 | V1 |
| Désactiver un autre compte actif | ✓ | ✗ | Conservation des traces historiques | R-08, R-09, R-10, SPEC-AUTH-05 | V1 |
| Se rétrograder soi-même | ✗ | ✗ | Restriction provisoire en attente de la décision sur la reprise de la main | SPEC-AUTH-05 | V1 |
| Se désactiver soi-même | ✗ | ✗ | Restriction provisoire en attente de la décision sur la reprise de la main | SPEC-AUTH-05 | V1 |
| Promouvoir directement un compte désactivé | ✗ | ✗ | Une nouvelle attribution de droits administratifs relève d'une décision distincte | SPEC-AUTH-05 | V1 |
| Réactiver un compte désactivé | ✓ | ✗ | Décision explicite ; rôle CONTRIBUTOR ; nouveau mot de passe provisoire ; anciennes assignations non restaurées | R-22, SPEC-AUTH-05 | V1 |
| Supprimer physiquement un compte dans la gestion ordinaire | ✗ | ✗ | Désactivation privilégiée ; purge réglementaire distincte | SPEC-AUTH-05 | V1 |
| Réinitialiser administrativement le mot de passe d'un compte actif | ✓ | ✗ | Mot de passe provisoire à durée de validité limitée ; révocation des sessions antérieures | SPEC-AUTH-04 | V1 |
| Réinitialiser le mot de passe d'un compte désactivé | ✗ | ✗ | Aucune récupération d'accès sans traitement distinct du compte | SPEC-AUTH-04 | V1 |
| Consulter la date de dernière connexion des utilisateurs | ✓ | ✗ | Consultation administrative | SPEC-AUTH-07 | Ultérieure |
| Consulter l'historique des comptes | ✓ | ✗ | Dans la fiche de compte, y compris les comptes désactivés | SPEC-AUTH-06 | V1 |
| Modifier individuellement un événement de compte | ✗ | ✗ | Journal métier en lecture seule | SPEC-AUTH-06 | V1 |
| Supprimer individuellement un événement de compte | ✗ | ✗ | Journal métier en lecture seule ; purge réglementaire distincte | SPEC-AUTH-06 | V1 |
| Consulter un mot de passe enregistré ou son résultat de hachage | ✗ | ✗ | Informations non exposées par les fonctionnalités de l'application | SPEC-AUTH-02 | V1 |

### Domaine ASSET — Cartographie des actifs

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec | Version |
|---|---|---|---|---|---|
| Cartographier un actif (créer, modifier) | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 | V1 |
| Marquer un actif sensible | ✓ | ✗ | Fonctionnalité administrative | REQ-003 | V1 |
| Consulter la liste globale des actifs | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 | V1 |

### Domaine RISK — Évaluation des risques

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec | Version |
|---|---|---|---|---|---|
| Créer un scénario de risque | ✓ | ✗ | Actif existant et non archivé | REQ-020, SPEC-RISK-04 | V1 |
| Évaluer un risque | ✓ | ✗ | Fonctionnalité administrative | REQ-002 | V1 |
| Consulter la liste globale des risques | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 | V1 |
| Consulter le détail d'un risque | ✓ | ✗ | Fonctionnalité administrative | REQ-102, R-03 | V1 |
| Consulter le tableau de bord global | ✓ | ✗ | Fonctionnalité administrative | SPEC-RISK-02, R-03 | V1 |

### Domaine ACTION — Actions correctives et historique

| Ressource / Action | Administrateur | Contributeur | Restrictions | Règle / Spec | Version |
|---|---|---|---|---|---|
| Créer et assigner une action corrective | ✓ | ✗ | Assigné actif | SPEC-ACTION-01 | V1 |
| Modifier le contenu d'une action | ✓ | ✗ | Fonctionnalité administrative | REQ-005, SPEC-ACTION-01 | V1 |
| Réassigner une action active | ✓ | ✗ | Nouvel assigné actif | REQ-015, SPEC-ACTION-01 | V1 |
| Consulter toutes les actions | ✓ | ✗ | Vue administrative | R-03 | V1 |
| Consulter ses actions assignées | ✓ | △ | Assignation actuelle et autorisation valide pour le contributeur | REQ-005, SPEC-ACTION-01 | V1 |
| Consulter le libellé de l'actif associé à une action | ✓ | △ | Assignation actuelle et autorisation valide pour le contributeur | REQ-005, CR-02/Q43 | V1 |
| Consulter les informations du risque traité par une action | ✓ | ✗ | Fonctionnalité administrative | R-03, CR-02/Q43 | V1 |
| Commencer une action (TODO → IN_PROGRESS) | ✓ | △ | Assignation actuelle et autorisation valide pour le contributeur | R-19, SPEC-ACTION-01 | V1 |
| Interrompre une action (IN_PROGRESS → TODO) | ✓ | △ | Assignation actuelle et autorisation valide pour le contributeur ; commentaire facultatif | R-19, SPEC-ACTION-01 | V1 |
| Terminer une action (TODO ou IN_PROGRESS → DONE) | ✓ | △ | Assignation actuelle et autorisation valide pour le contributeur ; date de clôture enregistrée | R-19, R-23, SPEC-ACTION-01 | V1 |
| Rouvrir une action terminée | ✓ | ✗ | Réservé aux administrateurs ; date de clôture courante effacée | R-19, SPEC-ACTION-01 | V1 |
| Ajouter un commentaire partagé | ✓ | △ | Assignation actuelle et autorisation valide pour le contributeur | REQ-021, SPEC-ACTION-04 | V1 |
| Ajouter un commentaire réservé au bureau | ✓ | ✗ | Case « Réservé au bureau » décochée par défaut | R-20, SPEC-ACTION-04 | V1 |
| Consulter les commentaires partagés | ✓ | △ | Assignation actuelle, y compris les commentaires des précédents assignés | R-20, SPEC-ACTION-04 | V1 |
| Consulter les commentaires réservés au bureau | ✓ | ✗ | Ni contenu, ni identifiant, ni métadonnée transmis au contributeur | R-20, SPEC-ACTION-04 | V1 |
| Demander l'intervention du bureau lors d'un commentaire partagé | ✗ | △ | Action actuellement autorisée ; case explicite ; commentaire non vide ; restriction admin déduite du parcours | R-25, SPEC-ACTION-04 | V1 |
| Consulter les demandes en attente | ✓ | ✗ | Vue administrative commune, non individuelle | R-25, SPEC-ACTION-04 | V1 |
| Marquer une demande comme traitée | ✓ | ✗ | Compte actif, authentification complète, traitement explicite et ensemble de sollicitations valide | R-25, SPEC-ACTION-04 | V1 |
| Consulter le compteur de sollicitations en attente par tâche | ✓ | ✗ | Nombre de sollicitations non traitées uniquement | R-25, REQ-024, SPEC-ACTION-04 | V1.1 (avançable en V1) |
| Consulter les métadonnées de traitement dans le détail administratif (affichage dédié) | ✓ | ✗ | Historique de traitement ; collecte dès V1 | R-25, REQ-024, SPEC-ACTION-04 | V1.1 (avançable en V1) |
| Inclure des données de demande dans une présentation imprimable | ✗ | ✗ | Exclusion du modèle de données imprimable et du rendu | R-24, SPEC-UI-02 | V1 |
| Consulter l'historique administratif d'une action | ✓ | ✗ | Vue administrative | REQ-006, SPEC-ACTION-03 | V1 |
| Consulter l'historique autorisé de ses opérations | ✓ | △ | Assignation actuelle et données autorisées | REQ-018, SPEC-ACTION-03 | Ultérieure pour le contributeur |
| Consulter le bilan des actions terminées par période | ✓ | ✗ | Vue administrative | REQ-022, SPEC-ACTION-05 | V1.1 |
| Modifier individuellement un événement d'historique | ✗ | ✗ | Journal métier en lecture seule | SPEC-ACTION-03 | V1 |
| Supprimer individuellement un événement d'historique | ✗ | ✗ | Journal métier en lecture seule ; purge réglementaire distincte | SPEC-ACTION-03 | V1 |

## Restrictions applicables aux comptes désactivés

| Ressource / Action | Utilisateur désactivé | Règle | Version |
|---|---|---|---|
| Se connecter | ✗ | R-12, SPEC-AUTH-03 | V1 |
| Utiliser une session ouverte avant la désactivation | ✗ | R-09, R-12, SPEC-AUTH-03 | V1 |
| Consulter une action précédemment assignée | ✗ | R-12, SPEC-AUTH-03 | V1 |
| Consulter un historique d'action, y compris celui de ses anciennes actions | ✗ | R-12, CR-02/Q33, SPEC-ACTION-03 | V1 |
| Consulter un historique administratif de compte | ✗ | SPEC-AUTH-06 | V1 |
| Effectuer une opération métier protégée | ✗ | SPEC-AUTH-03 | V1 |

Ces restrictions s'appliquent indépendamment du rôle détenu avant la désactivation.

## Restrictions avant changement obligatoire du mot de passe

| Ressource / Action | Utilisateur soumis au changement obligatoire | Règle | Version |
|---|---|---|---|
| Effectuer le changement obligatoire du mot de passe | ✓ | SPEC-AUTH-04 | V1 |
| Se déconnecter | ✓ | SPEC-AUTH-03 | V1 |
| Consulter les ressources métier protégées | ✗ | SPEC-AUTH-04 | V1 |
| Effectuer une modification métier | ✗ | SPEC-AUTH-04 | V1 |
| Administrer les comptes | ✗ | SPEC-AUTH-04 | V1 |

Les droits métier ordinaires ne deviennent utilisables qu'après réalisation complète du parcours d'initialisation ou de récupération de l'accès.

## Règles transversales

### Égalité des permissions administratives

Les administrateurs actifs disposent des mêmes permissions.

Aucun rôle de super-administrateur distinct n'est introduit dans la V1.

Les restrictions relatives aux opérations réalisées sur son propre compte s'appliquent de la même manière à tous les administrateurs.

**Références :** CR-01/Q14, SPEC-AUTH-01, SPEC-AUTH-05.

### Limite de deux administrateurs

Le nombre d'administrateurs actifs disposant d'un accès total est limité à deux.

Cette limite s'applique à la création des comptes administrateurs et aux promotions de comptes existants.

Elle doit également être respectée lorsque plusieurs opérations sont traitées simultanément.

Les comptes administrateurs désactivés ne disposent plus de droits d'accès et ne sont pas comptabilisés parmi les administrateurs actifs.

**Références :** R-02, REQ-010, SPEC-AUTH-01, SPEC-AUTH-05, CASE-AUTH-03, CASE-AUTH-05.

### Absence d'inscription publique

Les comptes sont créés uniquement par un administrateur.

Aucun mécanisme public d'inscription n'est accessible.

L'autorisation est contrôlée côté serveur, indépendamment des routes et fonctionnalités visibles dans l'interface.

**Références :** R-01, REQ-009, REQ-103, SPEC-AUTH-01, CASE-AUTH-03.

### Étanchéité serveur

Chaque opération protégée est autorisée côté serveur (API), à partir de l'identité authentifiée, du rôle actuel, de l'état du compte et, lorsque nécessaire, de l'assignation actuelle de l'action.

L'identité de l'utilisateur ne doit pas être déterminée à partir d'une valeur librement transmise par le client.

L'état actif du compte est vérifié à chaque requête protégée.

Les permissions correspondent au rôle actuel, et non uniquement au rôle détenu lors de la connexion.

Le contributeur ne peut accéder qu'aux actions qui lui sont actuellement assignées et pour lesquelles il dispose d'une autorisation d'accès valide.

La seule présence de son identité comme assigné ne suffit pas à rétablir un droit d'accès après réactivation.

Cette restriction s'applique à la liste, au détail, aux modifications de statut, aux commentaires et à la consultation ultérieure de l'historique.

Le mécanisme technique permettant de distinguer l'attribution historique du droit courant sera défini lors de la conception du modèle de données (#24).

Les restrictions concernent aussi bien la consultation que les opérations de modification du statut et d'ajout de commentaire.

La restriction ne repose jamais uniquement sur le masquage d'un écran, d'un bouton ou d'un élément de navigation.

Lorsque le serveur ne peut pas vérifier les droits actuels, l'opération protégée est refusée.

**Références :** R-03, R-22, REQ-102, CR-03/Q64, SPEC-AUTH-03, SPEC-AUTH-05, CASE-AUTH-02, SPEC-ACTION-01.

### Sécurité de l'authentification

La définition des mots de passe et les opérations d'authentification respectent SPEC-AUTH-02.

Les tentatives d'authentification sont soumises aux restrictions définies par la politique de sécurité.

Un utilisateur soumis à un changement obligatoire de mot de passe ne peut pas utiliser ses permissions métier avant d'avoir réalisé ce changement.

Les mots de passe et leurs résultats de hachage ne sont pas exposés dans les données retournées aux utilisateurs.

Les paramètres techniques de sécurité seront définis dans ADR-005.

**Références :** SPEC-AUTH-02, SPEC-AUTH-03, SPEC-AUTH-04, CASE-AUTH-01, CASE-AUTH-04.

### Confidentialité du risque traité

L'administrateur peut consulter le risque traité et l'actif auquel ce risque est rattaché.

Le contributeur peut uniquement consulter le libellé de l'actif associé à sa propre tâche.

L'identifiant, le libellé, la description et l'évaluation du risque traité ne doivent pas être transmis au contributeur, notamment dans :

- la liste de ses actions ;
- le détail de ses actions ;
- les événements d'historique ;
- les réponses de l'API.

**Références :** R-03, REQ-005, REQ-102, CR-02/Q43, CR-02/Q56.

### Transitions de statut du contributeur

Le contributeur actif peut commencer, interrompre ou terminer ses propres actions : TODO → IN_PROGRESS, IN_PROGRESS → TODO, TODO → DONE et IN_PROGRESS → DONE.

La réouverture d'une action terminée (DONE → TODO ou DONE → IN_PROGRESS) est réservée aux administrateurs.

Ces règles ont été validées lors du CR-03 (CR-03/Q60) ; QO-ACTION-01-01 est fermée.

**Références :** R-19, SPEC-ACTION-01.

### Consultation restreinte de l'historique des actions

Les administrateurs peuvent consulter l'historique des actions.

La consultation du journal des opérations par le contributeur est prévue dans une version ultérieure (REQ-018). Dans cette version, un contributeur actif peut uniquement consulter les événements autorisés de l'historique des actions qui lui sont actuellement assignées.

Les événements métier autorisés antérieurs à son assignation restent consultables, à condition de ne pas exposer d'information relative aux risques ou aux points faibles du club.

Les documents bruts du journal ne sont pas transmis directement au contributeur. Le serveur construit une représentation limitée aux informations autorisées.

Les événements associés aux commentaires réservés au bureau en sont exclus.

Le contrôle est effectué côté serveur à chaque demande.

**Références :** R-03, REQ-006, REQ-018, CR-02/Q43, CR-02/Q56, SPEC-ACTION-03.

### Visibilité des commentaires

Un commentaire est soit partagé, soit réservé au bureau. L'administrateur choisit la visibilité lors de la rédaction ; la case « Réservé au bureau » est décochée par défaut. Un contributeur ne peut créer que des commentaires partagés.

Les commentaires partagés sont accessibles au contributeur actuellement assigné, y compris ceux rédigés avant son assignation. Les commentaires réservés au bureau ne lui sont jamais transmis, ni leur existence.

Les droits sont évalués côté serveur, après chaque réassignation, désactivation, réactivation ou changement de rôle. Aucun commentaire n'est présent dans les impressions prévues par l'application.

**Références :** R-20, REQ-021, REQ-102, CR-03/Q62, CR-03/Q66, SPEC-ACTION-04.

### Demandes d'intervention du bureau

Tout administrateur actif ayant terminé l'authentification peut consulter et traiter les demandes ; aucune permission n'est liée à la fonction de président ou trésorier. La limite de deux administrateurs actifs est inchangée. Le contributeur ne peut solliciter que sur une tâche actuellement autorisée, lors d'un commentaire partagé ; il n'accède pas aux métadonnées administratives de traitement. Aucune demande ne disparaît à la lecture. Les opérations sont autorisées côté serveur, la réassignation et la réactivation ne rétablissent aucun droit ancien. Les données de demande sont exclues du modèle de données imprimable et du rendu.

**Références :** R-25, REQ-023, REQ-024, CR-04/Q68, CR-04/Q69, CR-04/Q73, CR-04/Q75, SPEC-ACTION-04.

### Consultation des historiques administratifs de compte

Les administrateurs peuvent consulter les événements administratifs des comptes utilisateurs, y compris ceux des comptes désactivés.

Un contributeur ne dispose d'aucun accès à ces historiques administratifs, même lorsqu'il est lui-même le compte concerné.

Les permissions relatives aux historiques d'action et aux historiques de compte sont distinctes.

Le support physique de stockage des événements de compte ne doit pas modifier ces règles d'autorisation.

**Références :** R-08, R-12, REQ-013, SPEC-AUTH-06, CASE-AUTH-06.

### Perte des droits après réassignation

Lorsqu'une action est réassignée à un autre utilisateur, l'ancien assigné ne peut plus consulter son détail, ses commentaires ni son historique, y compris les commentaires qu'il a lui-même rédigés.

Cette restriction s'applique immédiatement, y compris si l'ancien assigné possède une session ouverte avant la réassignation.

Les événements antérieurs restent conservés dans l'historique de l'action.

**Références :** R-03, R-14, REQ-015, CR-02/Q55, SPEC-ACTION-01, SPEC-ACTION-03.

### Perte des droits après changement de rôle

Lorsqu'un administrateur devient contributeur, ses permissions administratives prennent fin immédiatement.

Une session ouverte avant la rétrogradation ne permet pas de conserver les anciennes permissions administratives.

Si le compte reste actif, l'utilisateur ne peut accéder qu'aux ressources autorisées par son nouveau rôle.

Les événements correspondant à ses anciennes responsabilités restent conservés.

**Références :** R-09, R-11, REQ-014, SPEC-AUTH-03, SPEC-AUTH-05, CASE-AUTH-02, CASE-AUTH-05.

### Perte des droits après désactivation

Un utilisateur désactivé ne peut plus accéder à l'application, à ses anciennes actions ni à aucun historique.

Une session ouverte avant la désactivation ne doit pas permettre de conserver des droits d'accès.

L'état actif est contrôlé à chaque nouvelle requête protégée.

Les historiques existants restent consultables par les administrateurs, conformément aux règles de conservation applicables.

**Références :** R-09, R-10, R-12, REQ-014, CR-02/Q33, SPEC-AUTH-03, SPEC-AUTH-05, SPEC-AUTH-06.

### Réactivation d'un compte

La réactivation d'un compte désactivé est réservée aux administrateurs et exige une décision explicite. Elle n'est jamais automatique.

Le compte existant est réutilisé avec le rôle CONTRIBUTOR, quel que soit son ancien rôle, et un nouveau mot de passe provisoire. Les anciennes sessions restent invalides.

La réactivation restaure l'accès au compte, mais pas les droits d'accès aux ressources attribuées lors d'une ancienne période d'activité. Les anciennes assignations ne sont pas restaurées.

**Références :** R-12, R-22, REQ-014, CR-03/Q64, CR-03/Q66, SPEC-AUTH-05, CASE-AUTH-05.

### Réinitialisation du mot de passe

La réinitialisation administrative du mot de passe est réservée aux administrateurs.

Elle ne constitue pas une réactivation du compte et ne modifie pas son rôle. Le mot de passe provisoire a une durée de validité limitée (CR-03/Q63).

Les sessions antérieures du compte concerné ne permettent plus d'accéder aux fonctionnalités protégées.

L'utilisateur doit terminer son changement obligatoire de mot de passe avant de retrouver ses permissions métier.

**Références :** SPEC-AUTH-04, CASE-AUTH-04.

### Traçabilité des actions

Les opérations métier effectives de création, de changement de statut, d'ajout de commentaire, de modification d'échéance et de réassignation génèrent un événement d'historique attribué à leur auteur et horodaté.

Le passage en retard constitue une information calculée et ne génère pas d'événement persisté dédié.

Les utilisateurs ne peuvent pas modifier ou supprimer individuellement les événements du journal.

La purge réglementaire du journal relève d'un traitement distinct des opérations métier ordinaires.

**Référence :** SPEC-ACTION-03.

Les traitements de demande effectifs sont enregistrés dès V1 avec leur auteur, date et sollicitations ; leur restitution nominative dans le détail relève de REQ-024. Les opérations obsolètes, refusées ou sans effet ne produisent aucun événement de réussite.

### Traçabilité des opérations de compte

Les opérations effectives de création de compte, de changement de rôle, de désactivation et de réactivation génèrent des événements administratifs.

Chaque événement identifie le compte concerné, l'auteur, la nature de l'opération et son horodatage.

Les anciennes et nouvelles valeurs nécessaires à la compréhension de l'événement sont conservées.

Les événements administratifs ne contiennent aucun mot de passe, résultat de hachage ni secret de session.

Aucun événement ne doit présenter comme réussie une opération métier refusée ou non aboutie.

Les événements ne sont ni modifiables ni supprimables individuellement par une fonctionnalité métier ordinaire.

**Références :** R-08, REQ-009, REQ-013, REQ-014, SPEC-AUTH-06.

### Continuité administrative

Les opérations ordinaires d'auto-rétrogradation et d'auto-désactivation ne sont pas autorisées à ce stade.

Cette restriction provisoire ne constitue pas une interdiction métier définitive validée par le client.

Les conditions de reprise de la main et le traitement du dernier administrateur actif seront définis dans une décision d'architecture distincte.

Aucun rôle administrateur permanent supplémentaire n'est introduit dans la matrice.

**Références :** CR-02/Q26, CR-02/Q50, CR-02/Q53, SPEC-AUTH-05.

## Correspondance des spécifications et des cas de test AUTH

| Spécification | Cas de test |
|---|---|
| SPEC-AUTH-01 | CASE-AUTH-03 |
| SPEC-AUTH-02 | CASE-AUTH-01 |
| SPEC-AUTH-03 | CASE-AUTH-02 |
| SPEC-AUTH-04 | CASE-AUTH-04 |
| SPEC-AUTH-05 | CASE-AUTH-05 |
| SPEC-AUTH-06 | CASE-AUTH-06 |
| SPEC-AUTH-07 | CASE-AUTH-07 |
