# Spécifications Fonctionnelles — Domaine AUTH (Authentification & Autorisation)

**Domaine :** Authentification, gestion des comptes, contrôle des accès et traçabilité des opérations de compte.

**Version :** 2.3

**Exigences couvertes :** REQ-009, REQ-010, REQ-013, REQ-014, REQ-017, REQ-102, REQ-103, REQ-104, REQ-105

## SPEC-AUTH-01 — Création centralisée des comptes

**Version :** 2.3

**Exigences couvertes :**
- REQ-009
- REQ-010
- REQ-103

**Règles métier :** R-01, R-02, R-08
**Contraintes :** CT-03
**Sources :** CR-01/Q13, CR-01/Q14, CR-01/Q15, CR-02/Q25, CR-02/Q26, CR-02/Q28

### Contexte

SecuTrack ne propose aucun mécanisme d'inscription publique.

Les comptes sont créés exclusivement par les administrateurs, qui déterminent les droits attribués à chaque utilisateur selon les besoins de l'association.

Le président et le trésorier disposent des mêmes permissions. Aucun des deux ne possède un niveau de privilèges supérieur à celui de l'autre.

Le nombre d'administrateurs actifs disposant d'un accès total est limité à deux.

Les bénévoles chargés des inscriptions ne disposent pas automatiquement d'un compte SecuTrack. Seules les personnes ayant un besoin identifié d'accès à l'application reçoivent un compte.

### Définitions

- **Administrateur (ADMIN) :** utilisateur disposant des droits de gestion de l'application, conformément à la matrice RBAC.
- **Contributeur (CONTRIBUTOR) :** utilisateur disposant d'un accès limité aux actions qui lui sont assignées.
- **Compte actif :** compte autorisé à accéder à l'application, sous réserve d'une authentification valide.
- **Compte désactivé :** compte ne disposant plus d'aucun droit d'accès.
- **Création de compte :** opération administrative permettant d'enregistrer un nouvel utilisateur et de lui attribuer un rôle.

Les rôles disponibles correspondent à l'énumération Role du modèle de données.

Le rôle de consultation seule est hors périmètre de la V1.

### Scénarios

#### SC-01 — Création d'un compte contributeur

**Given** un administrateur actif et authentifié
**When** il renseigne le prénom, le nom, l'adresse e-mail, le rôle CONTRIBUTOR et les informations nécessaires à l'initialisation du mot de passe
**Then** le compte est créé avec le rôle CONTRIBUTOR
**And** le compte est actif
**And** le mot de passe provisoire est géré conformément à SPEC-AUTH-04
**And** un événement de création de compte est enregistré conformément à SPEC-AUTH-06
**And** aucun e-mail n'est envoyé automatiquement.

**Source :** CR-01/Q13, CR-01/Q15.
**Décision déduite :** tracer la création du compte conformément au cahier des charges.

#### SC-02 — Création d'un compte administrateur

**Given** un administrateur actif et authentifié
**And** un seul administrateur actif existe dans l'application
**When** il crée un compte avec le rôle ADMIN
**Then** le compte est créé avec le rôle ADMIN
**And** le nombre d'administrateurs actifs devient égal à deux
**And** les deux administrateurs disposent des mêmes permissions
**And** la création est enregistrée dans l'historique du compte.

**Source :** CR-01/Q14, CR-02/Q25, CR-02/Q26.

#### SC-03 — Refus de création d'un troisième administrateur

**Given** deux administrateurs actifs existent déjà
**When** l'un d'eux tente de créer un troisième compte administrateur actif
**Then** la création est refusée côté serveur (API)
**And** aucun troisième administrateur actif n'est créé
**And** un message compréhensible explique la limite de deux administrateurs
**And** aucun événement de création réussie n'est enregistré.

La restriction s'applique indépendamment des contrôles présents dans l'interface.

**Source :** CR-01/Q14, CR-02/Q25, R-02.

#### SC-04 — Refus de création par un contributeur

**Given** un contributeur actif et authentifié
**When** il tente de créer un compte utilisateur, y compris par une requête directe à l'API
**Then** l'opération est refusée
**And** aucun compte n'est créé
**And** aucune donnée administrative non autorisée n'est retournée.

**Source :** CR-01/Q13, CR-01/Q14, R-01.

#### SC-05 — Absence d'inscription publique

**Given** un visiteur non authentifié
**When** il consulte l'application ou tente d'accéder à une fonctionnalité d'inscription
**Then** aucun formulaire public d'inscription ne lui est proposé
**And** aucune opération publique de création de compte n'est disponible
**And** toute tentative de création de compte sans autorisation administrative échoue.

La présence ou l'absence d'une route particulière ne constitue pas à elle seule une garantie de sécurité.

**Source :** CR-01/Q13, CT-03.

#### SC-06 — Créations administratives concurrentes

**Given** un seul administrateur actif existe dans l'application
**And** deux demandes de création de comptes administrateurs sont traitées simultanément
**When** le serveur traite ces demandes
**Then** au maximum une création supplémentaire réussit
**And** le nombre d'administrateurs actifs ne dépasse jamais deux
**And** seuls les événements correspondant aux créations effectivement réalisées sont présentés comme réussis dans l'historique.

**Source :** déduit — CR-01/Q14, CR-02/Q25.
**Justification :** la limite métier doit rester applicable même lorsque plusieurs opérations sont exécutées simultanément.

### Cas limites

- **Adresse e-mail déjà utilisée :** la création est refusée, y compris si le compte existant est désactivé. Cette règle découle de l'utilisation de l'adresse e-mail comme identifiant de connexion et de la contrainte d'unicité du modèle de données. Elle s'applique également lorsqu'un ancien bénévole revient dans l'association : l'administrateur est alors orienté vers la réactivation du compte existant (SPEC-AUTH-05, SC-10).
- **Données obligatoires manquantes :** la création est refusée.
- **Rôle inconnu :** la création est refusée.
- **Compte administrateur désactivé :** il ne compte pas parmi les administrateurs actifs disposant d'un accès total.
- **Deux administrateurs actifs existants :** la création d'un compte contributeur reste possible.

### Ce que la spec ne couvre pas

- La politique de mots de passe.
- Le cycle de vie du mot de passe provisoire.
- Les changements de rôle des comptes existants.
- La désactivation et la réactivation des comptes.
- Le mécanisme exceptionnel de reprise de la main, qui fera l'objet d'une décision d'architecture à l'étape 5.
- Les modalités techniques d'initialisation du premier administrateur lors du déploiement.

### Specs liées

- SPEC-AUTH-02 — Politique de mots de passe et minimisation.
- SPEC-AUTH-04 — Cycle de vie du mot de passe.
- SPEC-AUTH-05 — Gestion des comptes et des départs.
- SPEC-AUTH-06 — Historique des événements de compte.


## SPEC-AUTH-02 — Politique de mots de passe et minimisation des données

**Version :** 2.2

**Exigences couvertes :**
- REQ-104
- REQ-105

**Règles métier :** R-17
**Sources :** CR-01/Q06, CR-01/Q13, CR-02/Q42
**Référence externe :** délibération CNIL n° 2022-100 du 21 juillet 2022 relative aux mots de passe et autres secrets partagés.

### Contexte

La politique de mots de passe doit protéger l'accès à SecuTrack tout en restant adaptée aux utilisateurs non spécialistes.

Le client souhaite imposer une longueur minimale, sans imposer systématiquement la présence de majuscules, de chiffres ou de caractères spéciaux.

Les données personnelles collectées sont limitées aux informations nécessaires à l'authentification, à l'administration des comptes et au suivi des opérations.

### Politique de mots de passe

La longueur minimale d'un mot de passe est fixée à 14 caractères.

Aucune combinaison obligatoire de majuscules, de minuscules, de chiffres ou de caractères spéciaux n'est imposée.

Cette décision respecte le besoin de simplicité exprimé par le client dans CR-01/Q13.

La politique s'appuie sur la délibération CNIL n° 2022-100 du 21 juillet 2022.

Cette recommandation distingue notamment :

- une entropie minimale de référence de 80 bits pour une authentification par mot de passe seul ;
- une entropie minimale de référence de 50 bits lorsque des mesures complémentaires adaptées restreignent les tentatives d'authentification.

Une longueur minimale de 14 caractères sans composition imposée ne garantit pas à elle seule une entropie suffisante.

SecuTrack impose donc une limitation des tentatives d'authentification côté serveur.

Les mots de passe courants ou manifestement prévisibles doivent également être refusés.

Ces mesures complémentaires constituent des moyens de satisfaire l'objectif de sécurité de REQ-104 tout en conservant une politique de composition simple.

Les paramètres de limitation, les modalités de reprise des tentatives et les critères de rejet des mots de passe prévisibles seront définis et justifiés dans ADR-005, consacré à la sécurité de l'authentification.

La conformité effective de cette politique devra être évaluée après définition de ces paramètres et vérification de leur implémentation.

La politique s'applique à la création des mots de passe provisoires, au changement de mot de passe et à leur réinitialisation.

**Source :** déduit — CR-01/Q13.
**Justification externe :** délibération CNIL n° 2022-100 du 21 juillet 2022.

### Données nécessaires

Les données personnelles et informations de compte nécessaires au fonctionnement sont les suivantes :

| Donnée | Finalité |
|---|---|
| Prénom | Identification de l'utilisateur et traçabilité. |
| Nom | Identification de l'utilisateur et traçabilité. |
| Adresse e-mail | Identification lors de la connexion. |
| Rôle | Détermination des permissions. |
| État du compte | Autorisation ou refus d'accès. |
| Date de dernière connexion | Suivi de l'utilisation du compte. |

Le modèle peut également contenir les identifiants techniques, les informations nécessaires à la sécurité de l'authentification et les dates techniques nécessaires à la gestion du compte.

Le mot de passe n'est jamais conservé en clair. Seul un résultat de hachage adapté au stockage des mots de passe est conservé.

Aucune adresse IP, adresse postale, date de naissance ou numéro de téléphone n'est collecté comme donnée de compte ou comme donnée de suivi utilisateur.

### Scénarios

#### SC-01 — Refus d'un mot de passe trop court

**Given** un utilisateur ou un administrateur définit un mot de passe
**When** le mot de passe contient moins de 14 caractères
**Then** il est refusé côté serveur
**And** un message indique la longueur minimale requise
**And** le mot de passe existant, lorsqu'il existe, reste inchangé.

**Source :** CR-01/Q13.
**Justification :** décision de conception fondée sur la recommandation CNIL n° 2022-100, associée à des mesures complémentaires de protection.

#### SC-02 — Acceptation sans composition imposée

**Given** un utilisateur définit un mot de passe
**When** celui-ci contient au moins 14 caractères
**And** il respecte les autres critères de sécurité définis par la politique de mots de passe
**Then** il n'est pas refusé pour le seul motif qu'il ne contient pas de chiffre, de majuscule ou de caractère spécial.

**Source :** CR-01/Q13.
**Justification :** concilier la simplicité d'utilisation et les exigences de sécurité.

#### SC-03 — Protection du mot de passe enregistré

**Given** une création de compte ou une modification de mot de passe réussie
**When** les données du compte sont enregistrées
**Then** le mot de passe n'est pas conservé en clair
**And** les informations de hachage ne sont pas retournées dans les données de compte accessibles aux utilisateurs
**And** aucun mot de passe ni résultat de hachage n'est enregistré dans les événements de traçabilité métier.

**Source :** déduit — CR-01/Q06, CR-01/Q13.
**Justification :** protéger les informations d'authentification et limiter les données exposées.

#### SC-04 — Minimisation des données lors de la création

**Given** un administrateur crée un compte
**When** il consulte et complète le formulaire de création
**Then** seules les données nécessaires à l'identification, à l'attribution du rôle et à l'initialisation du mot de passe sont demandées
**And** aucune adresse postale, date de naissance ni numéro de téléphone n'est demandé
**And** aucune adresse IP n'est enregistrée comme donnée de compte.

**Source :** CR-02/Q42, R-17.

#### SC-05 — Minimisation des données dans les historiques

**Given** une opération d'authentification ou de gestion de compte
**When** cette opération produit des données de suivi ou de traçabilité
**Then** seules les informations nécessaires à la finalité du suivi sont conservées
**And** aucun mot de passe, résultat de hachage ni secret de session n'est enregistré dans le journal métier
**And** aucune adresse IP n'est enregistrée dans ce journal.

**Source :** CR-02/Q42, R-17.
**Décision déduite :** exclure les secrets d'authentification des données de traçabilité.

#### SC-06 — Limitation des tentatives d'authentification

**Given** plusieurs tentatives d'authentification échouent pour un même compte
**When** les conditions de restriction définies dans ADR-005 sont atteintes
**Then** le serveur applique la restriction prévue
**And** les nouvelles tentatives sont soumises à cette restriction
**And** le contrôle s'applique également aux requêtes adressées directement à l'API
**And** aucune donnée protégée n'est retournée à la suite d'une authentification refusée.

Les modalités de limitation doivent tenir compte du risque de blocage abusif d'un compte.

La restriction ne dépend pas uniquement de l'interface utilisateur.

**Source :** déduit — CR-01/Q13.
**Justification :** délibération CNIL n° 2022-100 ; mesure complémentaire de satisfaction de REQ-104.

#### SC-07 — Refus d'un mot de passe prévisible

**Given** un utilisateur définit un mot de passe
**When** celui-ci respecte la longueur minimale mais appartient aux mots de passe interdits par la politique de sécurité
**Then** le serveur refuse le mot de passe
**And** l'utilisateur est invité à en choisir un autre
**And** le mot de passe existant, lorsqu'il existe, reste inchangé.

**Source :** déduit — CR-01/Q13.
**Justification :** délibération CNIL n° 2022-100 ; mesure complémentaire de satisfaction de REQ-104.

### Cas limites

- **Mot de passe de 13 caractères :** refusé.
- **Mot de passe de 14 caractères :** satisfait la condition minimale de longueur.
- **Mot de passe long composé uniquement de lettres :** ne doit pas être refusé uniquement pour absence de caractères spéciaux, de chiffres ou de majuscules.
- **Mot de passe suffisamment long mais prévisible :** refusé s'il appartient aux mots de passe interdits par la politique de sécurité.
- **Tentatives répétées de connexion :** soumises aux restrictions définies dans ADR-005.
- **Tentative de transmission de données personnelles non prévues :** ces données ne sont pas enregistrées dans le profil utilisateur.

### Ce que la spec ne couvre pas

- Le choix de l'algorithme de hachage.
- Les paramètres et mécanismes techniques de limitation des tentatives de connexion, définis dans ADR-005.
- Les modalités techniques de détection des mots de passe prévisibles, définies dans ADR-005.
- Les paramètres techniques des sessions.
- La durée de conservation des données personnelles et des journaux.
- La configuration des journaux techniques de l'infrastructure d'hébergement.
- La double authentification, hors périmètre de la V1 selon CR-02/Q45.

### Références externes

- CNIL — Délibération n° 2022-100 du 21 juillet 2022 relative aux mots de passe et autres secrets partagés.
- CNIL — Mots de passe : une nouvelle recommandation pour maîtriser sa sécurité :
  https://www.cnil.fr/fr/mots-de-passe-une-nouvelle-recommandation-pour-maitriser-sa-securite

### Specs liées

- SPEC-AUTH-01 — Création centralisée des comptes.
- SPEC-AUTH-03 — Authentification et contrôle des accès.
- SPEC-AUTH-04 — Cycle de vie du mot de passe.
- SPEC-AUTH-06 — Historique des événements de compte.
- SPEC-AUTH-07 — Date de dernière connexion.


## SPEC-AUTH-03 — Authentification et contrôle des accès

**Version :** 2.2

**Exigences couvertes :**
- REQ-102
- REQ-014

**Règles métier :** R-03, R-07, R-09, R-10, R-11, R-12
**Contraintes :** CT-02
**Sources :** CR-01/Q05, CR-01/Q13, CR-01/Q14, CR-02/Q17, CR-02/Q23, CR-02/Q27, CR-02/Q30, CR-02/Q33, CR-02/Q43, CR-02/Q54, CR-02/Q56

### Contexte

L'accès à SecuTrack nécessite une authentification préalable.

L'authentification permet d'identifier l'utilisateur. L'autorisation permet de déterminer les opérations auxquelles cet utilisateur peut accéder.

La possession d'une session authentifiée ne garantit pas à elle seule que l'utilisateur dispose toujours des droits nécessaires.

Les contrôles d'autorisation sont effectués côté serveur (API).

L'identité de l'utilisateur, son rôle actuel, l'état de son compte et les éventuelles restrictions liées aux ressources consultées sont vérifiés avant toute opération protégée.

L'état actif du compte, représenté par isActive dans le modèle de données, doit être vérifié à chaque requête protégée.

Les permissions utilisées sont celles du rôle actuellement détenu par l'utilisateur, et non uniquement celles qui lui avaient été attribuées lors de sa connexion.

### Définitions

- **Authentification :** vérification de l'identité de l'utilisateur à partir de ses informations de connexion.
- **Session :** état permettant d'identifier un utilisateur ayant réalisé une authentification.
- **Autorisation :** décision d'accepter ou de refuser une opération selon les permissions actuelles de l'utilisateur.
- **Requête protégée :** demande de consultation ou de modification d'une ressource nécessitant une authentification et une autorisation.
- **Cloisonnement :** restriction des données et opérations accessibles selon le rôle et l'assignation actuelle de l'utilisateur.

### Scénarios

#### SC-01 — Connexion réussie d'un administrateur

**Given** un administrateur possède un compte actif
**When** il fournit des informations de connexion valides
**And** aucun changement obligatoire de mot de passe n'est nécessaire
**Then** il est authentifié
**And** il accède à son espace administrateur
**And** ses permissions correspondent à la matrice RBAC
**And** sa date de dernière connexion est mise à jour conformément à SPEC-AUTH-07.

**Source :** CR-01/Q13, CR-01/Q14.
**Décision déduite :** authentifier les comptes créés par les administrateurs avant de permettre leur accès aux ressources protégées.

#### SC-02 — Connexion réussie d'un contributeur

**Given** un contributeur possède un compte actif
**When** il fournit des informations de connexion valides
**And** aucun changement obligatoire de mot de passe n'est nécessaire
**Then** il est authentifié
**And** il accède à sa première page contributeur
**And** ses tâches et échéances sont présentées conformément aux spécifications du domaine ACTION
**And** ses permissions restent limitées aux opérations autorisées
**And** sa date de dernière connexion est mise à jour conformément à SPEC-AUTH-07.

**Source :** CR-01/Q05, CR-01/Q13, CR-02/Q17, CR-02/Q23.

#### SC-03 — Échec d'authentification

**Given** une personne tente de se connecter
**When** l'adresse e-mail ou le mot de passe fourni est incorrect
**Then** l'authentification échoue
**And** aucune session authentifiée ne lui permet d'accéder aux ressources protégées
**And** le message affiché ne révèle pas si l'adresse e-mail correspond à un compte existant
**And** aucune donnée métier n'est retournée.

Les tentatives sont soumises aux mesures de sécurité définies dans SPEC-AUTH-02 et précisées dans ADR-005.

**Source :** déduit — CR-01/Q06, CR-01/Q13.
**Justification :** empêcher l'accès non autorisé et limiter la divulgation d'informations sur les comptes existants.

#### SC-04 — Accès à une ressource sans authentification

**Given** un utilisateur ne dispose pas d'une session valide
**When** il tente d'accéder à une ressource protégée
**Then** le serveur refuse l'accès
**And** aucune donnée protégée n'est retournée
**And** l'interface l'invite à se connecter lorsque cela est approprié.

**Source :** déduit — CR-01/Q05, CR-01/Q13.

#### SC-05 — Cloisonnement des ressources administratives

**Given** un contributeur actif et authentifié
**When** il tente de consulter une ressource réservée aux administrateurs, depuis l'interface ou directement auprès de l'API
**Then** le serveur refuse l'accès
**And** aucune donnée administrative non autorisée n'est retournée.

Les ressources concernées comprennent notamment la cartographie globale des actifs, les risques, le tableau de bord global et la gestion des comptes.

**Source :** CR-01/Q05, CR-02/Q43, R-03, CT-02.

#### SC-06 — Cloisonnement des actions et de leurs historiques

**Given** un contributeur actif et authentifié
**When** il consulte ou modifie une action
**Then** le serveur vérifie que l'action lui est actuellement assignée et qu'il dispose d'une autorisation d'accès valide
**And** seules les opérations autorisées par les spécifications du domaine ACTION sont accessibles
**And** les informations relatives au risque traité ne lui sont pas transmises.

Une session valide ne permet pas d'accéder à une action appartenant à un autre contributeur.

Le contributeur ne peut accéder qu'aux actions qui lui sont actuellement assignées et pour lesquelles il dispose d'une autorisation d'accès valide.

La seule présence de son identité comme assigné ne suffit pas à rétablir un droit d'accès après réactivation.

Cette restriction s'applique à la liste, au détail, aux modifications de statut, aux commentaires et à la consultation ultérieure de l'historique.

Le mécanisme technique permettant de distinguer l'attribution historique du droit courant sera défini lors de la conception du modèle de données (#24).

**Source :** CR-01/Q05, CR-02/Q43, CR-02/Q56, CR-03/Q64, R-03.

#### SC-07 — Refus de connexion d'un compte désactivé

**Given** un utilisateur possède un compte désactivé
**When** il fournit ses anciennes informations de connexion, même si elles sont correctes
**Then** l'authentification est refusée
**And** aucune session permettant d'accéder aux ressources protégées n'est créée
**And** aucune donnée protégée n'est retournée.

**Source :** CR-02/Q30, CR-02/Q33, R-10, R-12.

#### SC-08 — Perte d'accès après désactivation avec une session ouverte

**Given** un utilisateur possède un compte actif et une session authentifiée
**And** un administrateur désactive son compte
**When** cet utilisateur effectue une nouvelle requête protégée avec sa session précédemment ouverte
**Then** le serveur vérifie l'état actuel du compte
**And** l'accès est refusé
**And** aucune donnée protégée n'est retournée
**And** aucune opération métier non autorisée n'est effectuée.

Cette règle s'applique à toutes les ressources protégées, y compris les actions et leurs historiques.

La perte d'accès intervient dès la prise d'effet de la désactivation, sans attendre une déconnexion manuelle ni l'expiration naturelle de la session.

**Source :** CR-02/Q27, CR-02/Q30, CR-02/Q33, R-09, R-10, R-12.

#### SC-09 — Prise en compte d'un changement de rôle

**Given** un administrateur possède une session authentifiée
**And** un autre administrateur modifie son rôle vers CONTRIBUTOR
**When** l'ancien administrateur effectue une nouvelle requête protégée avec sa session existante
**Then** le serveur utilise les permissions correspondant à son rôle actuel
**And** les opérations réservées aux administrateurs lui sont refusées
**And** aucune donnée globale non autorisée n'est retournée.

S'il conserve un compte actif, ses éventuels accès contributeur restent limités aux actions qui lui sont actuellement assignées.

**Source :** CR-02/Q27, CR-02/Q54, R-09, R-11.

#### SC-10 — Déconnexion

**Given** un utilisateur possède une session authentifiée
**When** il se déconnecte
**Then** la session utilisée pour cette connexion ne permet plus d'accéder aux ressources protégées
**And** une nouvelle authentification est nécessaire pour rétablir cet accès.

**Source :** déduit — CR-01/Q06, CR-01/Q13.
**Justification :** permettre à l'utilisateur de mettre fin à son accès authentifié.

### Règles transversales

- L'identité utilisée pour autoriser une opération provient de l'authentification vérifiée côté serveur.
- Le serveur ne fait pas confiance à un identifiant utilisateur ou à un rôle simplement fourni par le client.
- L'état actif du compte est vérifié à chaque requête protégée.
- Les permissions correspondent au rôle actuel.
- L'assignation actuelle et la validité de l'autorisation d'accès sont vérifiées pour les ressources soumises au cloisonnement des contributeurs.
- Les restrictions s'appliquent aux lectures comme aux modifications.
- Les contrôles réalisés dans l'interface ne remplacent jamais les contrôles côté serveur.
- En cas d'impossibilité de vérifier les droits actuels de l'utilisateur, l'opération protégée est refusée.
- Un utilisateur soumis à un changement obligatoire de mot de passe ne peut pas accéder aux fonctionnalités métier avant la réalisation de ce changement.

### Cas limites

- **Session expirée :** l'accès aux ressources protégées est refusé.
- **Session invalide :** l'accès est refusé.
- **Compte désactivé pendant une session :** toute nouvelle requête protégée est refusée.
- **Changement de rôle pendant une session :** les droits précédents ne peuvent plus être utilisés.
- **Action réassignée pendant une session contributeur :** l'ancien assigné perd l'accès à cette action et à son historique.
- **Mot de passe provisoire :** les restrictions de SPEC-AUTH-04 s'appliquent avant l'accès aux fonctionnalités métier.

### Ce que la spec ne couvre pas

- Le choix du mécanisme technique d'authentification.
- Le format et le stockage des sessions.
- Les durées de validité des sessions.
- Les paramètres de limitation des tentatives de connexion.
- Les modalités techniques de révocation des sessions.
- Le mécanisme exceptionnel de reprise de la main.

Les décisions relatives à la sécurité de l'authentification seront définies dans ADR-005.

Le mécanisme exceptionnel de reprise de la main fera l'objet d'une décision d'architecture distincte.

### Specs liées

- SPEC-AUTH-01 — Création centralisée des comptes.
- SPEC-AUTH-02 — Politique de mots de passe et minimisation.
- SPEC-AUTH-04 — Cycle de vie du mot de passe.
- SPEC-AUTH-05 — Gestion des comptes et des départs.
- SPEC-AUTH-07 — Date de dernière connexion.
- SPEC-ACTION-01 — Création, assignation et gestion des actions.
- SPEC-ACTION-02 — Marquage et affichage des actions en retard.
- SPEC-ACTION-03 — Historique in-situ des actions.


## SPEC-AUTH-04 — Cycle de vie du mot de passe

**Version :** 2.3

**Exigences couvertes :**
- REQ-104

**Règles métier :** R-01
**Contraintes :** CT-03, CT-10
**Sources :** CR-01/Q13, CR-02/Q37, CR-03/Q63

### Contexte

Les comptes SecuTrack sont créés par les administrateurs.

La version précédente de cette spécification prévoit l'utilisation d'un mot de passe provisoire, un changement obligatoire à la première connexion et une réinitialisation administrée en cas d'oubli.

Ces mécanismes sont conservés comme décisions de conception déduites du fonctionnement centralisé des comptes et de l'absence d'e-mails transactionnels.

Lors du CR-03, le client a validé la remise et la réinitialisation des accès par les administrateurs, de manière autonome, ainsi que la durée de validité limitée du mot de passe provisoire (CR-03/Q63). Les mesures techniques de génération, de transmission et de vérification d'identité sont définies dans ADR-005.

### Définitions

- **Mot de passe provisoire :** mot de passe destiné à permettre l'initialisation ou la récupération de l'accès à un compte.
- **Changement obligatoire :** obligation de définir un nouveau mot de passe avant d'accéder aux fonctionnalités métier.
- **Réinitialisation administrée :** opération réalisée par un administrateur permettant de renouveler l'accès d'un utilisateur ayant oublié son mot de passe.

### Scénarios

#### SC-01 — Initialisation du mot de passe provisoire

**Given** un administrateur crée un compte utilisateur
**When** il initialise son mot de passe provisoire
**Then** celui-ci respecte la politique de mots de passe définie dans SPEC-AUTH-02
**And** le compte est identifié comme nécessitant un changement obligatoire de mot de passe
**And** aucun mot de passe n'est conservé en clair
**And** aucun e-mail automatique n'est envoyé.

Les modalités techniques de génération et de transmission du mot de passe provisoire sont définies dans ADR-005.

**Source :** déduit — CR-01/Q13, CR-02/Q37.

#### SC-02 — Changement obligatoire avant accès aux fonctionnalités métier

**Given** un utilisateur possède un compte actif nécessitant un changement obligatoire de mot de passe
**When** il s'authentifie avec son mot de passe provisoire
**Then** il est invité à définir un nouveau mot de passe
**And** il ne peut pas accéder aux fonctionnalités métier avant d'avoir réalisé ce changement
**And** cette restriction est également appliquée côté serveur.

**When** il définit un nouveau mot de passe distinct du mot de passe provisoire et conforme à la politique de mots de passe
**Then** le nouveau mot de passe remplace le mot de passe provisoire
**And** l'obligation de changement est levée
**And** l'ancien mot de passe ne permet plus de se connecter
**And** la date de dernière connexion est enregistrée conformément à SPEC-AUTH-07 lorsque le parcours d'authentification est terminé.

**Source :** déduit — CR-01/Q13.
**Justification :** éviter l'utilisation durable d'un mot de passe initial connu d'un tiers.

#### SC-03 — Réinitialisation par un administrateur

**Given** un utilisateur actif a oublié son mot de passe
**When** un administrateur autorisé réinitialise son accès
**Then** un nouveau mot de passe provisoire est défini
**And** l'ancien mot de passe ne permet plus de s'authentifier
**And** le compte nécessite de nouveau un changement obligatoire de mot de passe
**And** les sessions antérieures du compte ne permettent plus d'accéder aux fonctionnalités protégées
**And** aucun e-mail automatique n'est envoyé.

**Source :** déduit — CR-01/Q13, CR-02/Q37.
**Justification :** permettre la récupération d'un compte sans conserver un accès fondé sur les anciennes informations d'authentification.

#### SC-04 — Absence de réinitialisation publique autonome

**Given** un utilisateur ne dispose plus de son mot de passe
**When** il consulte les possibilités de récupération de son accès
**Then** l'application l'invite à contacter un administrateur
**And** aucun mécanisme public ne permet de réinitialiser directement le mot de passe sans autorisation administrative.

**Source :** déduit — CR-01/Q13, CR-02/Q37.

#### SC-05 — Refus de réinitialisation par un contributeur

**Given** un contributeur actif et authentifié
**When** il tente de réinitialiser administrativement le mot de passe d'un autre utilisateur, directement ou depuis l'interface
**Then** l'opération est refusée côté serveur
**And** les informations d'authentification du compte concerné restent inchangées.

**Source :** déduit — CR-01/Q13, CR-01/Q14.

#### SC-06 — Réinitialisation d'un compte désactivé

**Given** un compte utilisateur est désactivé
**When** une réinitialisation administrative de son mot de passe est demandée
**Then** l'opération est refusée
**And** le compte reste désactivé
**And** aucune nouvelle possibilité d'accès n'est créée.

**Source :** déduit — CR-02/Q30, CR-02/Q33.
**Justification :** ne pas confondre récupération du mot de passe et autorisation d'accès à l'application.

#### SC-07 — Expiration du mot de passe provisoire

**Given** un utilisateur possède un mot de passe provisoire
**When** sa durée de validité est dépassée
**Then** ce mot de passe ne permet plus d'obtenir un accès
aux fonctionnalités protégées
**And** l'utilisateur doit demander un nouvel accès provisoire
à un administrateur.

La durée de validité est contrôlée côté serveur, y compris
pendant le parcours de changement obligatoire.

Le renouvellement invalide immédiatement l'ancien
mot de passe provisoire et les sessions antérieures.

La durée exacte et le mécanisme de sécurité sont définis
dans ADR-005.

**Source :** CR-03/Q63, CR-03/Q66.

### Cas limites

- **Nouveau mot de passe non conforme :** le changement est refusé et l'obligation de changement demeure.
- **Nouveau mot de passe identique au mot de passe provisoire :** le changement est refusé et l'obligation de changement demeure.
- **Accès direct à une fonctionnalité métier avant changement obligatoire :** l'accès est refusé côté serveur.
- **Ancien mot de passe provisoire après changement :** il ne permet plus de s'authentifier.
- **Session ouverte avant réinitialisation :** elle ne permet plus d'utiliser les fonctionnalités protégées après la réinitialisation.
- **Mot de passe oublié par un administrateur :** l'autre administrateur peut procéder à la réinitialisation selon les mêmes règles.

### Ce que la spec ne couvre pas

- La génération technique des mots de passe provisoires.
- La durée exacte de leur validité, définie dans ADR-005.
- Leur modalité définitive de transmission.
- Le changement volontaire de mot de passe en dehors du parcours obligatoire.
- La récupération exceptionnelle de l'accès lorsqu'aucun administrateur ne peut intervenir.

Les mécanismes techniques d'initialisation, de réinitialisation et de révocation des sessions seront définis dans ADR-005.

### Questions arbitrées

- **QO-AUTH-04-01 — Fermée sur le plan fonctionnel (CR-03/Q63).** Les administrateurs remettent et réinitialisent les accès de manière autonome, en présence du bénévole ou à distance. Le mot de passe provisoire a une durée de validité limitée et doit être changé à la première connexion. Les mesures techniques de sécurité restent à définir dans ADR-005.

### Specs liées

- SPEC-AUTH-01 — Création centralisée des comptes.
- SPEC-AUTH-02 — Politique de mots de passe et minimisation.
- SPEC-AUTH-03 — Authentification et contrôle des accès.
- SPEC-AUTH-05 — Gestion des comptes et des départs.


## SPEC-AUTH-05 — Gestion des comptes et des départs

**Version :** 2.3

**Exigences couvertes :**
- REQ-009
- REQ-010
- REQ-014

**Règles métier :** R-01, R-02, R-08, R-09, R-10, R-11, R-12, R-14
**Sources :** CR-01/Q13, CR-01/Q14, CR-02/Q25, CR-02/Q26, CR-02/Q27, CR-02/Q28, CR-02/Q30, CR-02/Q31, CR-02/Q33, CR-02/Q54, CR-02/Q55, CR-03/Q64, CR-03/Q66

### Contexte

Les administrateurs assurent la gestion des comptes utilisateurs et adaptent les droits d'accès aux responsabilités réellement exercées dans l'association.

Lorsqu'un administrateur quitte le bureau, il perd immédiatement ses droits administratifs.

S'il reste bénévole et doit continuer à réaliser des actions dans SecuTrack, son compte peut devenir un compte contributeur.

Dans le cas contraire, son compte est désactivé.

Lorsqu'un bénévole quitte l'association, son compte est désactivé. Ses actions actives sont réassignées conformément aux spécifications du domaine ACTION.

La désactivation ne constitue pas une suppression physique du compte. Les informations nécessaires à la traçabilité sont conservées conformément à la politique de conservation applicable.

### Évolution du besoin entre CR-01 et CR-02

Dans CR-01/Q14, le client évoquait la possibilité pour les administrateurs de supprimer des données.

Les réponses ultérieures CR-02/Q27, CR-02/Q30 et CR-02/Q31 précisent le traitement des comptes lors d'un départ : retrait immédiat des droits, désactivation et conservation des traces nominatives.

Pour les comptes utilisateurs, ces précisions prévalent sur la formulation générale de CR-01/Q14.

La suppression physique d'un compte ne constitue donc pas une opération ordinaire de gestion des départs.

La suppression définitive des données à l'expiration de leur durée de conservation relève d'un traitement distinct, conformément à R-13 et à l'exigence de conservation du journal.

### Définitions

- **Promotion :** changement de rôle de CONTRIBUTOR vers ADMIN.
- **Rétrogradation :** changement de rôle de ADMIN vers CONTRIBUTOR.
- **Désactivation :** retrait des droits d'accès au compte.
- **Administrateur sortant :** utilisateur ne devant plus disposer de droits administratifs.
- **Bénévole sortant :** utilisateur quittant l'association et ne devant plus accéder à SecuTrack.

### Scénarios

#### SC-01 — Consultation des comptes par un administrateur

**Given** un administrateur actif et authentifié
**When** il consulte la gestion des comptes
**Then** il peut identifier les utilisateurs enregistrés, leur rôle et l'état de leur compte
**And** il peut accéder aux opérations administratives autorisées
**And** les comptes désactivés restent identifiables pour les besoins de suivi.

**Source :** déduit — CR-01/Q13, CR-02/Q25, CR-02/Q30, CR-02/Q42.

#### SC-02 — Promotion d'un contributeur vers administrateur

**Given** un contributeur possède un compte actif
**And** un seul administrateur actif existe
**When** cet administrateur promeut le contributeur vers le rôle ADMIN
**Then** le rôle du compte devient ADMIN
**And** le nombre d'administrateurs actifs devient égal à deux
**And** les permissions du nouvel administrateur correspondent à son nouveau rôle
**And** le changement de rôle est enregistré conformément à SPEC-AUTH-06.

**Source :** CR-02/Q25, CR-02/Q26, CR-02/Q28, R-02, R-08.

#### SC-03 — Refus de promotion au-delà de deux administrateurs

**Given** deux administrateurs actifs existent déjà
**When** un administrateur tente de promouvoir un contributeur actif vers le rôle ADMIN
**Then** l'opération est refusée côté serveur
**And** le rôle du compte concerné reste inchangé
**And** le nombre d'administrateurs actifs reste égal à deux
**And** aucun événement métier de changement de rôle réussi n'est enregistré.

**Source :** CR-01/Q14, CR-02/Q25, R-02.

#### SC-04 — Rétrogradation d'un administrateur sortant

**Given** deux administrateurs actifs existent
**And** l'un d'eux quitte le bureau mais reste bénévole
**When** l'administrateur restant décide de lui attribuer un rôle contributeur
**Then** le rôle de l'administrateur sortant devient CONTRIBUTOR
**And** son compte reste actif
**And** ses droits administratifs prennent fin immédiatement
**And** ses accès sont limités à ses propres actions
**And** le changement de rôle est enregistré avec son auteur et sa date
**And** les événements historiques antérieurs ne sont pas supprimés.

**Source :** CR-02/Q27, CR-02/Q28, CR-02/Q54, R-08, R-09, R-11.

#### SC-05 — Désactivation d'un administrateur sortant

**Given** deux administrateurs actifs existent
**And** l'un d'eux quitte le bureau et ne doit plus utiliser SecuTrack
**When** l'administrateur restant désactive son compte
**Then** le compte devient désactivé
**And** ses droits d'accès prennent fin immédiatement
**And** ses sessions précédemment ouvertes ne permettent plus d'accéder aux ressources protégées
**And** la désactivation est enregistrée conformément à SPEC-AUTH-06
**And** les événements historiques antérieurs restent conservés.

**Source :** CR-02/Q27, CR-02/Q28, CR-02/Q54, R-08, R-09, R-11.

#### SC-06 — Désactivation d'un bénévole sortant

**Given** un contributeur quitte l'association
**When** un administrateur désactive son compte
**Then** le compte ne permet plus d'accéder à l'application
**And** les sessions précédemment ouvertes ne permettent plus d'accéder aux ressources protégées
**And** la désactivation est enregistrée dans l'historique du compte
**And** le nom du bénévole reste associé aux opérations qu'il a effectivement réalisées
**And** ses actions déjà terminées et leurs historiques sont conservés conformément aux règles du domaine ACTION.

**Source :** CR-02/Q28, CR-02/Q30, CR-02/Q31, CR-02/Q33, R-08, R-10, R-12.

#### SC-07 — Traitement des actions actives d'un utilisateur sortant

**Given** un utilisateur sortant devant perdre tout accès possède des actions actives
**When** un administrateur organise son départ
**Then** les actions actives concernées sont réassignées conformément à SPEC-ACTION-01
**And** leur historique conserve la trace de l'ancien assigné
**And** aucune action active concernée n'est supprimée du fait du départ.

La perte des droits d'accès de l'utilisateur sortant ne doit pas être retardée dans le seul but de terminer la réassignation de ses actions.

**Source :** CR-02/Q27, CR-02/Q30, CR-02/Q55, R-09, R-10, R-14.
**Décision déduite :** la gestion des actions restantes ne doit pas maintenir un accès devenu illégitime.

#### SC-08 — Refus d'administration des comptes par un contributeur

**Given** un contributeur actif et authentifié
**When** il tente de modifier le rôle ou l'état d'un compte utilisateur, y compris son propre compte
**Then** le serveur refuse l'opération
**And** le rôle et l'état du compte concerné restent inchangés
**And** aucun événement métier de modification réussie n'est enregistré.

**Source :** CR-01/Q13, CR-01/Q14, R-01.

#### SC-09 — Respect de la limite lors d'opérations concurrentes

**Given** un seul administrateur actif existe
**When** plusieurs opérations concurrentes tentent d'attribuer de nouveaux droits administratifs
**Then** le nombre d'administrateurs actifs ne dépasse jamais deux
**And** les opérations incompatibles avec cette limite sont refusées
**And** seules les opérations effectivement réalisées sont présentées comme réussies dans l'historique.

Ce contrôle s'applique aux créations de comptes et aux changements de rôle.

**Source :** déduit — CR-01/Q14, CR-02/Q25.
**Justification :** préserver la règle métier indépendamment de l'ordre ou de la concurrence des opérations.

#### SC-10 — Réactivation explicite d'un compte désactivé

**Given** un administrateur actif consulte un compte désactivé
dont le titulaire revient dans l'association
**When** il confirme explicitement sa réactivation
**Then** le compte existant est réutilisé avec le même
identifiant utilisateur
**And** son adresse e-mail n'est pas dupliquée
**And** son état devient actif
**And** son rôle devient CONTRIBUTOR, quel que soit
son ancien rôle
**And** un nouveau mot de passe provisoire est généré
**And** les anciens accès et sessions sont invalidés
**And** un changement obligatoire du mot de passe est exigé
**And** les anciennes assignations ne sont pas automatiquement
restaurées
**And** les traces historiques restent conservées
**And** un événement de réactivation est enregistré.

La réactivation ne constitue ni une promotion administrative
ni une nouvelle création de compte.

Un compte déjà actif ne peut pas être réactivé une seconde fois.

Un contributeur ne peut pas réactiver un compte.

**Source :** CR-03/Q64, CR-03/Q66.

**Règle de contrôle d'accès :** la réactivation restaure l'accès au compte, mais pas les droits d'accès aux ressources attribuées lors d'une ancienne période d'activité. Les actions terminées qui lui étaient assignées avant son départ ne redeviennent pas accessibles au contributeur réactivé ; les administrateurs conservent l'historique complet, sans modification de l'attribution des travaux précédents. Les éventuelles actions actives encore assignées au compte désactivé doivent être identifiées et traitées avant sa réactivation, afin qu'aucune tâche ne reste silencieusement inaccessible. Le mécanisme distinguant l'assignation historique du droit courant de consultation sera défini lors de la conception du modèle de données.

**Décision déduite :** CR-03/Q64.

### Cas limites

- **Promotion d'un compte désactivé :** refusée ; la réactivation (SC-10) attribue toujours le rôle contributeur, et une nouvelle attribution de droits administratifs relève d'une décision distincte.
- **Changement vers le rôle déjà détenu :** aucun changement métier n'est effectué et aucun événement de changement de rôle n'est généré.
- **Désactivation d'un compte déjà désactivé :** aucun nouvel événement de désactivation effective n'est généré.
- **Administrateur rétrogradé en contributeur :** il perd ses accès globaux, mais peut conserver les accès correspondant à ses actions assignées.
- **Compte désactivé possédant encore des actions actives :** l'accès reste interdit ; les administrateurs doivent pouvoir identifier et réassigner ces actions.
- **Auto-rétrogradation d'un administrateur :** aucune opération ordinaire d'auto-rétrogradation n'est autorisée à ce stade. Les conditions définitives seront définies dans la décision d'architecture sur la reprise de la main.
- **Auto-désactivation d'un administrateur :** aucune opération ordinaire d'auto-désactivation n'est autorisée à ce stade. Les conditions définitives seront définies dans la décision d'architecture sur la reprise de la main.
- **Dernier administrateur actif :** une auto-rétrogradation ou une auto-désactivation pourrait entraîner la perte de tout accès administratif ordinaire. Ces opérations restent suspendues dans l'attente de la décision d'architecture sur la reprise de la main.
- **Départ simultané des administrateurs :** le mécanisme de reprise de la main sera défini dans une décision d'architecture à l'étape 5.
- **Suppression physique d'un compte lors d'un départ :** aucune opération administrative ordinaire de suppression physique n'est disponible. Le compte est désactivé.

Les restrictions provisoires relatives à l'auto-rétrogradation et à l'auto-désactivation constituent des décisions de précaution déduites de CR-02/Q26 et CR-02/Q50. Elles ne constituent pas une interdiction métier définitive validée par le client.

### Questions arbitrées

- **QO-AUTH-05-01 — Fermée (CR-03/Q64, CR-03/Q66).** Le retour d'un bénévole se traite par la réactivation explicite de son compte existant par un administrateur (SC-10), avec le rôle contributeur, un nouveau mot de passe provisoire et sans restauration automatique des anciennes assignations. La réactivation n'est jamais automatique.

### Ce que la spec ne couvre pas

- Les modalités techniques de réassignation des actions.
- La consultation détaillée des événements de compte.
- La suppression définitive des données à l'expiration des durées de conservation.
- Les conditions définitives d'auto-rétrogradation et d'auto-désactivation.
- La gestion du dernier administrateur actif et les modalités exceptionnelles de reprise de la main, qui seront traitées dans une décision d'architecture à l'étape 5.

### Specs liées

- SPEC-AUTH-01 — Création centralisée des comptes.
- SPEC-AUTH-03 — Authentification et contrôle des accès.
- SPEC-AUTH-06 — Historique des événements de compte.
- SPEC-AUTH-07 — Date de dernière connexion.
- SPEC-ACTION-01 — Création, assignation et gestion des actions.
- SPEC-ACTION-03 — Historique in-situ des actions.


## SPEC-AUTH-06 — Historique des événements de compte

**Version :** 2.3

**Exigences couvertes :**
- REQ-009
- REQ-013
- REQ-014

**Règles métier :** R-08, R-09, R-10, R-12
**Sources :** CR-01/Q13, CR-02/Q18, CR-02/Q27, CR-02/Q28, CR-02/Q30, CR-02/Q31, CR-02/Q33, CR-03/Q57, CR-03/Q58, CR-03/Q64

### Contexte

Les opérations administratives réalisées sur les comptes utilisateurs doivent être traçables.

L'historique permet de savoir qui a créé un compte, qui a modifié son rôle, qui l'a désactivé et à quelle date ces opérations ont été réalisées.

Ces événements concernent les comptes utilisateurs et non les actions correctives.

Ils constituent donc un périmètre fonctionnel distinct du journal des actions décrit dans SPEC-ACTION-03.

L'historique des événements de compte est accessible uniquement aux administrateurs.

Il est consultable dans la fiche du compte utilisateur concerné dès la V1 (CR-03/Q57, CR-03/Q58).

Aucun écran d'audit global séparé n'est imposé.

### Définitions

- **Événement de compte :** entrée d'historique représentant une opération administrative effective sur un compte utilisateur.
- **Auteur :** administrateur ayant réalisé l'opération.
- **Compte concerné :** utilisateur sur lequel l'opération a été effectuée.
- **Horodatage :** date et heure de réalisation de l'opération.

L'auteur et le compte concerné sont deux informations distinctes.

Un événement peut concerner un utilisateur dont le compte est actuellement désactivé.

### Événements et données nécessaires

Chaque événement conserve au minimum :

- l'identité du compte concerné ;
- l'identité de l'auteur de l'opération ;
- le type d'événement ;
- son horodatage ;
- les données métier nécessaires à sa compréhension.

| Type d'événement | Données métier nécessaires |
|---|---|
| Création de compte | Identifiant du compte, auteur, date, rôle initial, état initial. |
| Changement de rôle | Ancien rôle, nouveau rôle, auteur et date. |
| Désactivation de compte | Ancien état, nouvel état, auteur et date. |
| Réactivation de compte | Ancien état, nouvel état, ancien rôle, nouveau rôle, auteur et date. |

Les événements de compte ne contiennent aucun mot de passe, résultat de hachage ou secret d'authentification.

Le choix du support de persistance reste à définir lors de la conception technique.

Le modèle actuel du journal des actions ne permet pas directement de représenter les événements de compte, qui ne sont rattachés à aucune action corrective.

### Scénarios

#### SC-01 — Traçabilité de la création d'un compte

**Given** un administrateur crée un compte utilisateur
**When** l'opération réussit
**Then** un événement de création de compte est enregistré
**And** il identifie le compte créé, l'administrateur auteur et la date de création
**And** il contient le rôle initial et l'état initial du compte.

**Source :** déduit — CR-01/Q13, CR-02/Q28.
**Justification :** permettre la traçabilité des opérations de création prévue par le cahier des charges.

#### SC-02 — Traçabilité d'un changement de rôle

**Given** un administrateur modifie le rôle d'un utilisateur
**When** le changement de rôle réussit
**Then** un événement de changement de rôle est enregistré
**And** il identifie le compte concerné
**And** il identifie l'administrateur auteur de l'opération
**And** il contient l'ancien rôle, le nouveau rôle et la date de l'opération.

**Source :** CR-02/Q28, R-08.

#### SC-03 — Traçabilité d'une désactivation

**Given** un administrateur désactive un compte utilisateur actif
**When** la désactivation réussit
**Then** un événement de désactivation est enregistré
**And** il identifie le compte concerné, l'administrateur auteur et la date
**And** il contient l'ancien état et le nouvel état du compte.

**Source :** CR-02/Q28, CR-02/Q30, R-08, R-10.

#### SC-04 — Consultation de l'historique d'un compte

**Given** un administrateur actif et authentifié
**And** un compte utilisateur possède des événements d'historique
**When** l'administrateur ouvre la fiche du compte concerné
**Then** il peut consulter les événements de ce compte
**And** chaque événement indique qui a réalisé l'opération, sa nature et sa date
**And** les changements de rôle présentent les anciennes et nouvelles valeurs
**And** les événements sont affichés dans l'ordre chronologique
**And** les événements d'autres comptes ne sont pas mélangés à cet historique.

La présentation dans la fiche de compte a été confirmée par le client (CR-03/Q58).

**Source :** CR-02/Q18, CR-02/Q28.
**Décision déduite :** présenter les événements dans le contexte du compte concerné, sans imposer un écran d'audit global.

#### SC-05 — Conservation de l'historique après désactivation

**Given** un utilisateur possède des événements de compte et des événements liés aux actions
**When** son compte est désactivé
**Then** ses événements antérieurs restent conservés conformément à la politique de conservation applicable
**And** son identité reste disponible pour la compréhension des opérations historiques
**And** les administrateurs peuvent toujours consulter les historiques autorisés
**And** les événements antérieurs ne sont pas réécrits du fait de la désactivation.

**Source :** CR-02/Q27, CR-02/Q30, CR-02/Q31, R-09, R-10.

#### SC-06 — Refus d'accès aux historiques de compte

**Given** un contributeur actif et authentifié
**When** il tente de consulter l'historique administratif d'un compte, y compris le sien
**Then** le serveur refuse l'accès
**And** aucune donnée administrative non autorisée n'est retournée.

**Given** un utilisateur possède un compte désactivé
**When** il tente de consulter un historique de compte avec une ancienne session
**Then** l'accès est refusé côté serveur
**And** aucun contenu de l'historique n'est retourné.

**Source :** CR-01/Q05, CR-02/Q33, CR-02/Q43.
**Décision déduite :** réserver les historiques administratifs aux administrateurs.

#### SC-07 — Opération administrative refusée ou non aboutie

**Given** une demande de création, de changement de rôle ou de désactivation de compte
**When** cette opération est refusée ou n'aboutit pas
**Then** aucun événement ne présente cette opération comme une modification métier réussie.

Les éventuelles traces techniques ou traces de tentatives non abouties sont distinctes des événements représentant des opérations effectivement réalisées.

**Source :** déduit — CR-02/Q28.
**Justification :** préserver la fiabilité de l'historique administratif.

#### SC-08 — Historique en lecture seule

**Given** un compte possède des événements d'historique
**When** un administrateur consulte ces événements
**Then** aucun mécanisme métier ne lui permet de modifier ou de supprimer individuellement un événement
**And** une demande directe de modification ou de suppression individuelle est refusée ou ne correspond à aucune opération disponible
**And** les événements existants restent inchangés.

**Source :** déduit — CR-02/Q27, CR-02/Q28, CR-02/Q31.
**Justification de conception :** appliquer aux événements de compte le principe d'immuabilité fonctionnelle retenu pour les événements d'action.

#### SC-09 — Traçabilité d'une réactivation

**Given** un administrateur réactive effectivement
un compte désactivé
**When** un administrateur consulte la fiche de ce compte
**Then** la réactivation apparaît dans son historique
**And** l'événement indique son auteur et sa date
**And** les états et rôles avant et après l'opération
sont identifiables
**And** les événements précédents restent inchangés
**And** aucun mot de passe, résultat de hachage ou secret
de session n'apparaît dans l'événement.

Une réactivation refusée ou non aboutie ne génère pas
d'événement de réactivation réussie.

**Source :** CR-03/Q57, CR-03/Q58, CR-03/Q64.

### Cas limites

- **Compte nouvellement créé :** son historique contient au minimum l'événement de création.
- **Plusieurs changements de rôle :** chaque changement effectif constitue un événement distinct.
- **Désactivation après un changement de rôle :** les deux opérations restent identifiables séparément.
- **Opération sans changement effectif :** aucun événement métier de modification n'est généré.
- **Auteur ultérieurement désactivé :** les événements antérieurs restent compréhensibles et attribués à leur auteur.
- **Horodatages identiques :** l'ordre de restitution doit rester déterministe et cohérent avec l'ordre des opérations effectivement réalisées.

### Ce que la spec ne couvre pas

- La réalisation des opérations administratives elles-mêmes.
- Le choix du support de persistance des événements de compte.
- La structure physique des données du journal.
- Les mécanismes garantissant la cohérence entre la modification du compte et son événement d'historique.
- Les journaux techniques d'authentification.
- Les événements de réinitialisation de mot de passe, dont la nécessité de traçabilité spécifique reste à étudier.
- La durée de conservation et la purge réglementaire des journaux.
- Un écran global de recherche et d'audit.

Le choix de persistance et les garanties de cohérence des écritures seront étudiés lors de la révision d'ADR-003.

### Questions arbitrées

QO-05 du cahier des charges est fermée (CR-03/Q58) : les événements de compte sont présentés dans la fiche du compte utilisateur concerné, sans écran d'audit global.

### Specs liées

- SPEC-AUTH-01 — Création centralisée des comptes.
- SPEC-AUTH-02 — Politique de mots de passe et minimisation.
- SPEC-AUTH-03 — Authentification et contrôle des accès.
- SPEC-AUTH-05 — Gestion des comptes et des départs.
- SPEC-ACTION-03 — Historique in-situ des actions.


## SPEC-AUTH-07 — Date de dernière connexion

**Version :** 2.3
**Version cible :** V1 pour la collecte ; ultérieure pour l'affichage.

**Exigences couvertes :**
- REQ-017

**Sources :** CR-02/Q42, CR-03/Q57

### Contexte

Le client souhaite identifier les bénévoles qui utilisent rarement ou jamais SecuTrack.

La date de dernière connexion permet aux administrateurs de disposer d'un indicateur simple d'utilisation du compte.

Cette donnée ne constitue pas un historique exhaustif des connexions ni un suivi détaillé de l'activité de l'utilisateur.

Lors du CR-03, le client a autorisé le report de l'affichage sans échéance (CR-03/Q57).

La date de dernière connexion est enregistrée dès la V1, à l'issue de chaque authentification complète réussie.

Seule sa restitution dans les interfaces administratives est reportée à une version ultérieure.

La collecte anticipée constitue une décision de conception déduite de CR-02/Q42 et CR-03/Q57.

Elle permet de disposer d'informations exploitables lors de la livraison ultérieure de l'affichage.

L'exigence associée est de priorité Must pour la collecte et Should pour l'affichage dans le cahier des charges ; QO-04 est fermée (CR-03/Q57).

### Définitions

- **Dernière connexion :** date et heure de la dernière authentification ayant permis à l'utilisateur d'accéder normalement à son espace.
- **Compte jamais connecté :** compte pour lequel aucune connexion complète n'a encore été enregistrée.

La dernière connexion est une donnée distincte de la date de création du compte et de sa date de dernière modification.

### Scénarios

#### SC-01 — Compte jamais connecté

**Given** un administrateur crée un compte utilisateur
**And** l'utilisateur ne s'est encore jamais connecté
**When** l'administrateur consulte la gestion des comptes
**Then** aucune date de dernière connexion fictive n'est affichée
**And** le compte est identifiable comme « Jamais connecté ».

**Source :** déduit — CR-02/Q42.
**Justification :** permettre de distinguer les utilisateurs n'ayant jamais utilisé l'application.
**Version cible :** V1 pour l'absence de date enregistrée ; ultérieure pour l'affichage.

#### SC-02 — Enregistrement d'une connexion réussie

**Given** un utilisateur possède un compte actif
**When** il termine avec succès son parcours d'authentification et peut accéder à son espace
**Then** sa date de dernière connexion est enregistrée
**And** elle correspond à la connexion réalisée.

**Source :** CR-02/Q42.
**Décision déduite :** retenir une connexion complète comme événement déclencheur de la mise à jour.

#### SC-03 — Remplacement de la dernière connexion

**Given** un utilisateur possède une date de dernière connexion
**When** il effectue une nouvelle connexion réussie à une date ultérieure
**Then** la date précédente est remplacée par la date de cette nouvelle connexion
**And** l'application ne présente pas un historique exhaustif des connexions.

**Source :** déduit — CR-02/Q42.
**Justification :** répondre au besoin avec la quantité minimale de données nécessaires.

#### SC-04 — Échec d'authentification

**Given** un utilisateur possède une date de dernière connexion
**When** une tentative de connexion échoue
**Then** sa date de dernière connexion reste inchangée.

**Source :** déduit — CR-02/Q42.
**Justification :** une tentative échouée ne démontre pas une utilisation effective du compte.

#### SC-05 — Consultation par un administrateur

**Given** un administrateur actif et authentifié
**When** il consulte la gestion des comptes
**Then** il peut consulter la dernière connexion de chaque utilisateur
**And** les comptes jamais connectés sont distingués des comptes possédant une date de dernière connexion
**And** les dates sont présentées dans le fuseau horaire local de l'association.

**Source :** CR-02/Q42.
**Version cible :** ultérieure.

#### SC-06 — Connexion d'un utilisateur désactivé

**Given** un utilisateur possède un compte désactivé
**When** il tente de se connecter
**Then** son accès est refusé conformément à SPEC-AUTH-03
**And** sa date de dernière connexion reste inchangée.

**Source :** déduit — CR-02/Q30, CR-02/Q42.

#### SC-07 — Navigation pendant une session existante

**Given** un utilisateur possède une session authentifiée
**When** il consulte une nouvelle page ou effectue une opération métier sans réaliser une nouvelle authentification
**Then** sa date de dernière connexion reste inchangée.

**Source :** déduit — CR-02/Q42.
**Justification :** distinguer la date de dernière connexion de la date de dernière activité.

### Cas limites

- **Compte créé mais jamais utilisé :** aucune date de dernière connexion n'est renseignée.
- **Authentification nécessitant un changement obligatoire de mot de passe :** la date n'est renseignée qu'à l'issue du parcours permettant l'accès normal à l'application.
- **Actualisation d'une page pendant une session :** la date reste inchangée.
- **Renouvellement technique d'une session :** la date reste inchangée en l'absence de nouvelle authentification complète.
- **Désactivation du compte :** la dernière date enregistrée n'est pas remplacée par la date de désactivation.
- **Connexions concurrentes :** la date conservée ne doit pas revenir à une connexion antérieure.

### Ce que la spec ne couvre pas

- L'historique exhaustif des connexions.
- Le nombre total de connexions.
- La durée des sessions.
- Le suivi de la dernière activité.
- La détection automatique des comptes inactifs.
- L'envoi de rappels aux utilisateurs ne se connectant pas.
- La collecte d'adresses IP ou d'informations relatives aux appareils utilisés.

### Specs liées

- SPEC-AUTH-01 — Création centralisée des comptes.
- SPEC-AUTH-02 — Politique de mots de passe et minimisation.
- SPEC-AUTH-03 — Authentification et contrôle des accès.
- SPEC-AUTH-04 — Cycle de vie du mot de passe.
- SPEC-AUTH-05 — Gestion des comptes et des départs.
