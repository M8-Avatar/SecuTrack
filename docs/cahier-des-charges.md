# Cahier des charges — SecuTrack

**Auteur :** Arnaud Bidel
**Version :** v2.4 — 9 décembre 2026
**Sources :** CR-01, CR-02, CR-03, CR-04, analyses d'impact des CR-03 et CR-04

> Ce document formalise le problème compris, pas la solution. Aucun nom de technologie, aucun nom de framework, aucune structure de base de données ici.

## 1. Contexte

L'association « Réunion Nautique Jeunesse », présidée par M. Julien Payet, gère des informations sensibles : dossiers d'adhérents mineurs, données bancaires, codes d'accès aux locaux. Le club ne dispose d'aucune méthode formalisée de sécurité de l'information.

La gestion des risques s'effectue aujourd'hui de manière artisanale, via un fichier tableur partagé entre le président et le trésorier, mis à jour irrégulièrement. Le président souhaite professionnaliser cette démarche pour anticiper les sinistres bloquants et pouvoir justifier d'une traçabilité rigoureuse en cas de contrôle CNIL ou d'interrogation des parents.

## 2. Problème

L'association gère des données critiques sans processus formalisé ni centralisé pour évaluer et traiter ses vulnérabilités numériques. L'usage d'un tableur rend le suivi chronophage, irrégulier et inadapté à une délégation de tâches sans exposer l'ensemble des points faibles du club. Le club est exposé techniquement et réglementairement.

## 3. Objectifs

| # | Objectif | Comment on saura que c'est atteint |
|---|---|---|
| 1 | Cartographier le patrimoine informationnel à protéger. | Une liste exhaustive du matériel et des données est saisie, et la gravité de chaque élément est évaluée. |
| 2 | Faciliter l'identification visuelle des urgences. | Le tableau de bord affiche dès l'accueil un indicateur de criticité type « feu tricolore » ; les tâches en retard sont automatiquement signalées ; le contributeur voit ses échéances dès sa première page. **En moins de deux minutes**, l'administrateur sait ce qui est urgent et qui doit s'en occuper. L'administrateur identifie dès son arrivée les tâches nécessitant une intervention du bureau, distinctement des retards et des échéances (CR-04/Q67, CR-04/Q72). |
| 3 | Assurer la résolution et la traçabilité des vulnérabilités. | Les actions correctives sont assignées, leur statut est suivi, l'historique prouve « qui a fait quoi », et les actions d'un bénévole sortant sont réassignées avec trace de l'ancien assigné. |

## 4. Parties prenantes

| Partie prenante | Rôle | Ce qu'elle attend | Utilise l'application ? |
|---|---|---|---|
| Julien Payet (Président) | Commanditaire & Administrateur | Un outil simple, une vue globale des urgences, une couverture réglementaire. | oui |
| Le Trésorier | Co-Administrateur | Les mêmes pouvoirs que le président pour assurer la continuité ; une interface lisible avec agrandissement. | oui |
| Bénévoles « ciblés » | Contributeurs | Savoir exactement quelles tâches accomplir, sur PC ou smartphone, sans pollution de leur boîte mail. | oui |
| Bénévoles aux inscriptions | Secrétariat | Ne pas être impactés par l'outil de sécurité. | non |
| Parents & CNIL | Régulateur / Tiers de confiance | La garantie que les données personnelles, notamment des mineurs, sont sérieusement protégées et tracées. | non |

## 5. Personas

**Julien — Le Dirigeant / Administrateur**
- Contexte d'usage : domicile ou bureau de l'association, sur navigateur PC, de manière périodique ou post-incident.
- Objectif : voir en deux minutes ce qui est urgent et qui doit s'en occuper ; déléguer sans perdre le contrôle ; montrer ce qui a été fait avec les dates.
- Blocage actuel : fichier brouillon et décentralisé, délégation périlleuse.

**Thomas — Le Bénévole « bricoleur » / Contributeur**
- Contexte d'usage : au local, souvent sur smartphone, lors d'actions ponctuelles.
- Objectif : voir la tâche précise qui lui est confiée, la marquer comme faite, laisser un commentaire, et passer à autre chose.
- Blocage actuel : manque de directives centralisées et traçables ; la sécurité n'est pas son cœur de métier.

**Le Trésorier — Co-Administrateur**
- Contexte : plus de soixante ans, agrandit l'affichage.
- Attente : mêmes pouvoirs que le président, interface lisible, aucune dépendance à la seule couleur.

## 6. Périmètre

**Dans le périmètre**
- Cartographie des éléments matériels et des données.
- Évaluation des impacts via un questionnement en langage courant.
- Calcul de criticité et tableau de bord type « feu tricolore ».
- Signalétique des données personnelles/sensibles et pondération de la criticité.
- Assignation et suivi de plans d'action correctifs.
- Affichage restreint des tâches pour le contributeur, avec mise à jour du statut et commentaires de suivi ; commentaires réservés au bureau.
- Notifications **uniquement dans l'application**, visibles dès la première page du contributeur.
- Marquage automatique des actions en retard.
- Parcours mobile simplifié pour le contributeur : consulter ses tâches, les commencer, les interrompre ou les marquer comme faites, et consulter ou ajouter des commentaires de suivi.
- Gestion des comptes par les administrateurs, avec traçabilité des changements de rôle et désactivations.
- Gestion des départs : désactivation, changement de rôle au cas par cas, réassignation des actions ; réactivation explicite d'un compte existant au retour d'un bénévole.
- Mécanisme de reprise de la main en cas de double départ des administrateurs, sans compte administrateur permanent supplémentaire.
- Impression lisible des écrans principaux, via la fonction d'impression du navigateur.
- Bilan des actions terminées par période (V1.1).

- Demandes explicites d'intervention du bureau dans un commentaire partagé, traitement et collecte (V1, REQ-023 ; CR-04/Q74).
- Compteur des sollicitations et restitution de l'auteur/date des traitements (V1.1, avançable en V1, REQ-024 ; CR-04/Q74).

**Hors périmètre**

| Élément écarté | Motif |
|---|---|
| Rappels automatiques par e-mail | Le client refuse de polluer les boîtes personnelles ; notifications in-app uniquement (CR-01/Q07, CR-02/Q20). |
| Remontée systématique des commentaires ordinaires, détection automatique du motif et notification particulière au contributeur après traitement | Sollicitation volontaire uniquement ; aucune information de demande dans les impressions (CR-04/Q67, CR-04/Q68, CR-04/Q69, CR-04/Q73). |
| Gestion des alertes RGPD complexes | Une case à cocher et une pondération suffisent ; refus de l'usine à gaz réglementaire (CR-01/Q10). |
| Écran d'audit global avec recherche avancée | Un historique sous la tâche suffit ; les traces de compte sont consultables dans la fiche de compte (CR-01/Q11, CR-02/Q18, CR-02/Q28, CR-03/Q58). |
| Inscription libre des utilisateurs | Création manuelle et contrôlée par les administrateurs (CR-01/Q13). |
| Profil « Lecture seule » / Auditeur | Cas d'usage trop rare, dépriorisé pour la V1 (CR-01/Q16). |
| Export CSV ou PDF | Une impression propre de l'écran suffit pour commencer (CR-02/Q46) ; voir REQ-019. |
| Double authentification en V1 | À envisager plus tard, éventuellement pour les administrateurs (CR-02/Q45). |
| Multi-organisation, scanners de vulnérabilités, IA d'aide à l'analyse | Pour plus tard ou jamais (CR-02/Q48). |
| Compte administrateur permanent de secours | Explicitement écarté : pas de troisième compte dormant avec tous les pouvoirs (CR-02/Q50, CR-02/Q53). |
| Historique des évaluations de risque dans la liste des risques | Non demandé ; si existant, uniquement dans le détail (CR-02/Q47). |

### Versions cibles

| Version | Échéance | Objectif |
|---|---|---|
| V1 | Janvier 2027 | Première mise en service couvrant les fonctionnalités indispensables au fonctionnement quotidien et à la traçabilité. |
| V1.1 | Avant l'assemblée générale de fin juin 2027 | Reprise de la main administrative et bilan des actions terminées par période. Affichages complémentaires des demandes d'intervention (REQ-024) s'ils ne sont pas avancés en V1 (CR-04/Q74). |
| Ultérieure | Non définie | Fonctionnalités dont le report a été autorisé sans échéance particulière. |

La priorité MoSCoW s'apprécie au regard de la version cible
de chaque exigence.

Une exigence Must de la V1.1 est indispensable à cette version,
mais ne constitue pas un critère bloquant de livraison de la V1.

Les données nécessaires aux fonctionnalités différées doivent
être collectées dès la V1 lorsque leur absence empêcherait
une exploitation ultérieure.

Source : CR-03/Q57, CR-03/Q65, CR-03/Q66, CR-04/Q74, CR-04/Q75.

## 7. Contraintes

> Renommées **CT-** pour éviter la collision avec les compétences C1 à C11 du REAC.

| # | Contrainte | Nature | Source | Exigence liée |
|---|---|---|---|---|
| CT-01 | Ergonomie lexicale : questions en langage courant, pas de notes abstraites. | UX / Accessibilité | CR-01/Q08 | REQ-101 |
| CT-02 | Compartimentation stricte : le contributeur ne voit pas la cartographie globale ; les commentaires réservés au bureau ne lui sont jamais accessibles. | Sécurité / Métier | CR-01/Q05, CR-03/Q62 | REQ-102 |
| CT-03 | Inscription verrouillée : aucune page publique d'inscription. | Sécurité | CR-01/Q13 | REQ-103 |
| CT-04 | Budget d'hébergement : plafond de 12 €/mois TTC, tous frais compris, moins si possible ; offre précise présentée avant souscription ; règlement par le trésorier ; aucun engagement pluriannuel. | Financière | CR-02/Q34, CR-03/Q59 | REQ-111 |
| CT-05 | Hébergement en France ou en Europe. | Réglementaire / Confiance | CR-02/Q35 | REQ-110 |
| CT-06 | Accessibilité visuelle : lisibilité, agrandissement, ne pas dépendre uniquement de la couleur ; impressions lisibles sans couleur. | UX / Accessibilité | CR-02/Q40, CR-02/Q41, CR-03/Q65 | REQ-106 |
| CT-07 | Mobile simplifié pour Thomas : voir ses tâches, utiliser les transitions autorisées et les commentaires de suivi ; le reste n'a pas à être parfait sur téléphone. | UX | CR-02/Q38, CR-02/Q39, CR-03/Q60, CR-03/Q62 | REQ-012 |
| CT-08 | Sauvegarde quotidienne conservée 30 jours, avec essai de restauration avant mise en service ; perte maximale acceptable : une journée. | Continuité | CR-02/Q36, CR-02/Q52 | REQ-108 |
| CT-09 | Conservation de l'historique : 3 ans avec les noms si justifiable, sinon durée maximale justifiable ; pas d'anonymisation ni d'archivage intermédiaire. | Réglementaire | CR-02/Q29, CR-02/Q51 | REQ-109 |
| CT-10 | Aucun abonnement supplémentaire ; le nom de domaine du club existe déjà ; pas d'e-mails transactionnels. | Financière | CR-02/Q37 | REQ-111 |

## 8. Règles métier

| # | Règle | Source | Exigence(s) liée(s) |
|---|---|---|---|
| R-01 | Les administrateurs sont les seuls habilités à créer des comptes utilisateurs. | CR-01/Q13, CR-01/Q14 | REQ-009 |
| R-02 | Le nombre d'administrateurs disposant d'un accès total est strictement limité à deux. | CR-01/Q14, CR-02/Q25 | REQ-010 |
| R-03 | Un contributeur ne visualise que les actions qui lui sont assignées ; il ne voit pas la liste globale des risques. | CR-01/Q05, CR-02/Q43 | REQ-005, REQ-102 |
| R-04 | La présence de données personnelles/sensibles augmente mécaniquement la criticité du risque associé. | déduit — CR-01/Q10, CR-01/Q12 | REQ-003 |
| R-05 | Les notifications sont uniquement visibles dans l'application ; aucun e-mail n'est envoyé. Les demandes d'intervention ne remontent que sur sollicitation explicite du contributeur. | CR-01/Q07, CR-02/Q20, CR-04/Q67, CR-04/Q68 | REQ-011, REQ-023 |
| R-06 | Une action dont l'échéance est dépassée est automatiquement marquée « en retard ». | CR-02/Q22 | REQ-007 |
| R-07 | Le contributeur voit ses notifications et ses tâches dès sa première page après connexion. | CR-02/Q17, CR-02/Q23 | REQ-011 |
| R-08 | Les changements de rôle, désactivations et réactivations de compte sont tracés avec identité et date. | CR-02/Q28, CR-03/Q64 | REQ-009, REQ-013, REQ-014 |
| R-09 | Un administrateur sortant perd immédiatement ses droits ; rien n'est supprimé de son historique. | CR-02/Q27 | REQ-014 |
| R-10 | Un bénévole sortant est désactivé ; son nom reste sur les actions qu'il a réalisées. | CR-02/Q30, CR-02/Q31 | REQ-014 |
| R-11 | Un administrateur quittant le bureau devient contributeur limité s'il reste bénévole avec des tâches, sinon il perd tout accès ; décision au cas par cas par l'administrateur restant. | CR-02/Q54 | REQ-014 |
| R-12 | Un ancien bénévole n'a plus accès ; seuls les administrateurs consultent son historique. L'interdiction d'accès concerne les comptes désactivés et les anciennes tâches qui ne sont plus autorisées, y compris après une réactivation. | CR-02/Q33, CR-03/Q64 | REQ-102, REQ-014 |
| R-13 | L'historique est conservé 3 ans avec les noms si justifiable, sinon durée maximale justifiable ; puis suppression définitive, sans anonymisation ni archivage. | CR-02/Q29, CR-02/Q51, CR-02/Q32 | REQ-109 |
| R-14 | Les actions d'un bénévole sortant sont réassignées ; la trace de l'ancien assigné est conservée. | CR-02/Q55 | REQ-015 |
| R-15 | Aucun compte administrateur permanent supplémentaire n'est créé. | CR-02/Q50, CR-02/Q53 | REQ-016 |
| R-16 | Un mécanisme de reprise de la main doit exister en cas de double départ des administrateurs, sans accès ouvert en temps normal ; échéance : V1.1, avant l'assemblée générale de fin juin 2027. | CR-02/Q26, CR-02/Q50, CR-02/Q53, CR-03/Q57 | REQ-016 |
| R-17 | Minimisation : pas d'adresse IP, pas de données personnelles superflues. | CR-02/Q42 | REQ-105 |
| R-18 | Sauvegarde quotidienne conservée 30 jours, avec test de restauration avant mise en service. | CR-02/Q36, CR-02/Q52 | REQ-108 |
| R-19 | Le contributeur peut commencer, interrompre ou terminer ses propres actions. Seul un administrateur peut rouvrir une action terminée. | CR-03/Q60 | REQ-005 |
| R-20 | Les commentaires partagés suivent la tâche lors de sa réassignation. Un commentaire réservé au bureau n'est accessible qu'aux administrateurs. La visibilité partagée est proposée par défaut. | CR-03/Q62, CR-03/Q66 | REQ-021 |
| R-21 | Une section distincte de demandes d'intervention précède les sections d'échéances administratives. Dans le suivi des échéances, les administrateurs voient prioritairement les retards, puis les échéances de J à J+7 inclus. Les contributeurs utilisent les mêmes bornes, réparties en deux sections distinctes. | CR-03/Q61, CR-04/Q72, CR-04/Q75 | REQ-007, REQ-011, REQ-023 |
| R-22 | La réactivation d'un compte existant exige une décision administrative explicite. Le compte retrouve uniquement le rôle contributeur, avec un nouvel accès provisoire, sans restauration automatique des anciennes assignations. | CR-03/Q64, CR-03/Q66 | REQ-014 |
| R-23 | Chaque clôture effective est datée dès la V1. Le bilan par période ne comptabilise qu'une fois chaque action actuellement terminée, selon sa dernière clôture. | CR-03/Q65, déduit | REQ-004, REQ-022 |
| R-24 | Les impressions excluent les commentaires, les descriptions détaillées des risques et toute information relative aux demandes d'intervention, y compris les compteurs. Elles comprennent l'ensemble des lignes correspondant aux filtres sélectionnés et restent lisibles en noir et blanc. | CR-03/Q65, CR-04/Q73 | REQ-019, REQ-023 |
| R-25 | Un contributeur actuellement autorisé peut demander explicitement l'intervention du bureau lors de l'ajout d'un commentaire partagé. Les sollicitations non traitées sont regroupées par tâche et visibles par tous les administrateurs actifs ; les tâches terminées sont prioritaires. Seul un traitement administratif explicite met fin à la demande en attente, sans modifier le statut de la tâche. Toute nouvelle sollicitation après traitement crée une nouvelle attente. Les sollicitations, l'auteur et la date du traitement sont conservés selon les règles de conservation applicables. | CR-04/Q67, CR-04/Q68, CR-04/Q69, CR-04/Q70, CR-04/Q71, CR-04/Q72, CR-04/Q74, CR-04/Q75 | REQ-023, REQ-024, REQ-021 |

## 9. Exigences fonctionnelles

> **Règle de numérotation :** cette v2.2 est la première version officielle de la refonte ; les identifiants ci-dessous sont désormais figés. Un identifiant retiré n'est jamais réattribué ni réutilisé.

| ID | Exigence | Priorité | Version cible | Justification de priorité | Persona | Source |
|---|---|---|---|---|---|---|
| **CU 1 — Cartographier le patrimoine** | | | | | | |
| REQ-001 | Enregistrer le patrimoine à protéger et évaluer sa gravité via des questions en langage courant. | Must | V1 | Cœur de la V1 validé. | Julien | CR-01/Q08, CR-01/Q12, CR-02/Q18 |
| REQ-003 | Identifier explicitement les actifs contenant des données personnelles via une case à cocher, et augmenter la criticité associée. | Must | V1 | La case doit avoir un effet sur le feu tricolore (R-04). | Julien | CR-01/Q10 |
| **CU 2 — Prioriser visuellement** | | | | | | |
| REQ-020 | Permettre aux administrateurs d'enregistrer un scénario de risque rattaché à un actif, avec les informations nécessaires à son évaluation. | Must | V1 | Régularisation d'un besoin établi dès le premier entretien (analyse d'impact du CR-03). | Julien | CR-01/Q12, CR-02/Q18 |
| REQ-002 | Calculer la criticité des risques et l'afficher sur un tableau de bord d'accueil type « feu tricolore ». | Must | V1 | Point d'entrée validé. | Julien | CR-01/Q09, CR-01/Q12, CR-02/Q18 |
| REQ-007 | Signaler les actions actives en retard et présenter sur le tableau de bord administrateur les retards, puis les échéances de J à J+7 inclus, avec leur responsable. Les sections d'échéances sont précédées de la section distincte de REQ-023 ; leur ordre interne et leurs bornes sont inchangés. | Must | V1 | Exigence restaurée ; couvre le marquage automatique et la vue des retards. | Julien | CR-02/Q22, CR-02/Q24, CR-03/Q61, CR-04/Q72 |
| **CU 3 — Piloter et tracer** | | | | | | |
| REQ-004 | Créer, assigner et suivre les actions correctives. Enregistrer chaque changement de statut effectif et la date de clôture dès la première mise en service. | Must | V1 | Cœur de la V1 validé. | Julien | CR-01/Q12, CR-02/Q18, CR-03/Q60, CR-03/Q65 |
| REQ-005 | Permettre au contributeur de consulter ses propres tâches, de les commencer, de les remettre à faire ou de les terminer selon les transitions autorisées, et de les commenter. La réouverture d'une action terminée est réservée aux administrateurs. | Must | V1 | Couvre R-03 et R-19. | Thomas | CR-01/Q05, CR-01/Q07, CR-02/Q43, CR-02/Q44, CR-03/Q60 |
| REQ-006 | Afficher un historique textuel des actions (qui, quoi, quand) directement dans le détail de chaque tâche. | Must | V1 | Remplace tout écran d'audit global. | Julien | CR-01/Q11, CR-02/Q18 |
| REQ-011 | Afficher dès la première page du contributeur les tâches actives en retard, dues aujourd'hui et dues de J+1 à J+7 inclus. Aucun envoi automatique par e-mail. | Must | V1 | Condition de validation posée par le client. | Thomas | CR-02/Q17, CR-02/Q20, CR-02/Q21, CR-02/Q23, CR-03/Q61 |
| REQ-012 | Fournir un parcours mobile simplifié permettant de consulter ses tâches, d'utiliser les transitions autorisées et de consulter ou d'ajouter les commentaires de suivi. Le contributeur peut également demander l'intervention du bureau lors de la rédaction d'un commentaire sur smartphone, conformément à REQ-023. | Must | V1 | Condition de validation posée par le client ; l'extension aux transitions et commentaires est déduite de l'usage de Thomas. | Thomas | CR-02/Q17, CR-02/Q38, CR-02/Q39, CR-03/Q60, CR-03/Q62, CR-04/Q68, CR-04/Q74 |
| REQ-021 | Permettre la consultation des commentaires de suivi par le contributeur actuellement assigné, y compris les commentaires des précédents assignés. Permettre aux administrateurs de réserver volontairement un commentaire au bureau, avec une visibilité partagée par défaut. | Must | V1 | Condition de la transmission des tâches, exigée dès janvier. | Julien, Thomas | CR-03/Q62, CR-03/Q66 |
| REQ-023 | Permettre au contributeur autorisé de solliciter le bureau en ajoutant un commentaire partagé avec une case « J'ai besoin du bureau » décochée par défaut. Présenter en priorité à tous les administrateurs actifs une ligne par tâche comportant au moins une sollicitation non traitée, les tâches terminées en premier, avant les retards et dans une section distincte. Afficher une mention compacte en l'absence de demande. Permettre le traitement explicite de l'ensemble des sollicitations en attente d'une tâche, avec disparition commune du tableau de bord et réapparition lors d'une nouvelle sollicitation. La lecture ne vaut pas traitement ; aucune réouverture ni notification particulière au contributeur n'est automatique. Enregistrer dès la V1 les sollicitations et l'auteur et la date de chaque traitement. | Must | V1 | Socle et collecte indispensables dès janvier ; arbitrage CR-04/Q74. Couvre R-25. | Julien, Thomas | CR-04/Q67, CR-04/Q68, CR-04/Q69, CR-04/Q70, CR-04/Q71, CR-04/Q72, CR-04/Q73, CR-04/Q74, CR-04/Q75 |
| REQ-024 | Afficher aux administrateurs le nombre de sollicitations actuellement en attente par tâche et permettre de consulter, dans le détail de la tâche, l'identité de l'administrateur ayant traité chaque demande et la date du traitement, à partir des données collectées dès la V1. | Should | V1.1 | Avançable en V1 après estimation, sans compromettre janvier ; cible avant l'assemblée générale de fin juin 2027. Dépend de REQ-023. | Julien | CR-04/Q69, CR-04/Q70, CR-04/Q74, CR-04/Q75 |
| REQ-022 | Permettre aux administrateurs de sélectionner une période pour retrouver les actions terminées pendant celle-ci et exploiter la sélection dans les impressions prévues. | Must | V1.1 | Bilan de l'assemblée générale de fin juin 2027 ; les dates de clôture sont collectées dès la V1 (REQ-004). | Julien | CR-03/Q65, CR-03/Q66 |
| REQ-018 | Permettre au contributeur de consulter l'historique autorisé des opérations métier concernant ses tâches. La consultation des commentaires de suivi relève d'une exigence distincte. | Should | Ultérieure | Report autorisé sans échéance ; le cloisonnement reste prioritaire. | Thomas | CR-02/Q56, CR-02/Q43, CR-03/Q57, CR-03/Q62 |
| REQ-019 | Imprimer les écrans principaux et toutes les lignes correspondant aux filtres sélectionnés, dans un format lisible en noir et blanc, sans commentaires ni descriptions détaillées des risques. Toute information relative aux demandes d'intervention, y compris leur nombre, est exclue. | Should | V1 | Demande explicite pour le bureau et l'assemblée générale, mais non bloquante pour la V1. | Julien | CR-02/Q46, CR-03/Q65, CR-03/Q66, CR-04/Q73 |
| **CU 4 — Administrer les comptes et les transitions** | | | | | | |
| REQ-009 | Création des comptes et modification des rôles par les administrateurs, avec traçabilité. | Must | V1 | Arbitré au CR-03 ; découle de R-01. | Julien | CR-01/Q13, CR-01/Q14, CR-02/Q28, CR-03/Q57 |
| REQ-010 | Limiter à deux le nombre d'administrateurs actifs simultanés. | Must | V1 | Arbitré au CR-03 ; non reportable ; découle de R-02. | Julien | CR-01/Q14, CR-02/Q25, CR-03/Q57 |
| REQ-013 | Afficher dans la fiche de chaque compte les événements de création, de changement de rôle, de désactivation et de réactivation, avec leur auteur et leur date. | Must | V1 | Arbitré au CR-03 : enregistrement et consultation simple dès janvier, dans la fiche de compte. | Julien | CR-02/Q28, CR-02/Q18, CR-03/Q57, CR-03/Q58, CR-03/Q64 |
| REQ-014 | Permettre aux administrateurs de gérer les départs et de réactiver explicitement les comptes existants, sans rétablissement automatique des anciens droits ou des anciennes assignations. | Must | V1 | Arbitré au CR-03 ; découle de R-09, R-10, R-11 et R-22. | Julien | CR-02/Q27, CR-02/Q30, CR-02/Q54, CR-03/Q57, CR-03/Q64, CR-03/Q66 |
| REQ-015 | Réassigner les actions actives d'un bénévole sortant en conservant la trace de l'ancien assigné. | Must | V1 | Arbitré au CR-03, conjointement à la désactivation ; découle de R-14. | Julien | CR-02/Q55, CR-03/Q57 |
| REQ-016 | Permettre la reprise de la main administrative en cas de double départ, sans compte de secours permanent ni accès ouvert en temps normal. La solution est à spécifier dans une décision d'architecture. | Must | V1.1 | Reportable après janvier, mais disponible avant l'assemblée générale de fin juin 2027 ; couvre R-15 et R-16. | Julien | CR-02/Q26, CR-02/Q50, CR-02/Q53, CR-03/Q57, CR-03/Q66 |
| REQ-017 | Enregistrer la date de dernière connexion dès la première mise en service. Permettre ultérieurement aux administrateurs de la consulter dans la gestion des comptes afin de repérer les bénévoles qui n'ouvrent jamais l'outil. | Must pour la collecte ; Should pour l'affichage | V1 pour la collecte ; Ultérieure pour l'affichage | L'affichage peut être reporté sans échéance imposée. La collecte anticipée est nécessaire pour disposer d'une information exploitable lors de sa livraison. | Julien | CR-02/Q42, CR-03/Q57, déduit |

## 10. Exigences non fonctionnelles

| ID | Exigence | Comment on la vérifie | Source |
|---|---|---|---|
| REQ-101 | Accessibilité métier : l'évaluation des actifs utilise des questions fermées contextualisées, pas des notes abstraites. | Présence d'un questionnaire métier du type « Peut-on fonctionner si ce PC est en panne ? ». | CR-01/Q08 |
| REQ-102 | Cloisonnement des données : un contributeur ne peut techniquement pas accéder à la cartographie globale des risques ; le cloisonnement s'étend aux commentaires réservés au bureau et aux données retournées lors des consultations et impressions. Le cloisonnement couvre les opérations de traitement et les métadonnées administratives des demandes. | Tentative d'accès direct à la liste des risques ou à un commentaire réservé avec un compte contributeur : refus et message clair. Un contributeur ne peut traiter une demande ; les données de demande sont absentes du modèle de données imprimable et du rendu. | CR-01/Q05, CR-03/Q62, CR-03/Q65, CR-04/Q69, CR-04/Q73, CR-04/Q75, déduit |
| REQ-103 | Contrôle d'accès : aucune page d'inscription publique n'existe ou n'est accessible. | Absence de lien « S'inscrire » ; échec d'une URL d'inscription générique. | CR-01/Q13 |
| REQ-104 | Politique de mots de passe : longueur minimale imposée, sans obligation de caractères spéciaux. Les mots de passe provisoires ont une durée de validité limitée, doivent être remplacés et sont invalidés après utilisation effective ou renouvellement. | Échec avec mot de passe court ; succès avec mot de passe long alphanumérique ; refus d'un mot de passe provisoire expiré. | CR-01/Q13, CR-03/Q63 |
| REQ-105 | Minimisation RGPD : ne collecter que le nécessaire à l'authentification et au suivi. Pas d'adresse IP, pas de téléphone, pas d'adresse postale, pas de date de naissance. | Le modèle utilisateur ne contient aucun champ personnel superflu. | CR-02/Q42, déduit — CR-01/Q06 |
| REQ-106 | Accessibilité visuelle : interface lisible, compatible avec l'agrandissement, ne reposant pas uniquement sur la couleur pour distinguer les niveaux de criticité ; impressions monochromes lisibles et niveaux du feu tricolore compréhensibles indépendamment des couleurs. | Test avec agrandissement ; vérification que le feu tricolore possède un libellé, une icône ou un motif en plus de la couleur ; impression en noir et blanc. | CR-02/Q40, CR-02/Q41, CR-03/Q65 |
| REQ-108 | Sauvegarde quotidienne conservée 30 jours, avec procédure de restauration testée avant mise en service ; perte maximale acceptable : une journée de saisie. | Vérification de la planification, de la rétention et d'un essai de restauration documenté. | CR-02/Q36, CR-02/Q52 |
| REQ-109 | Conservation de l'historique : 3 ans avec les noms si cette durée est justifiable, sinon durée maximale réellement justifiable ; puis suppression définitive, sans anonymisation ni archivage intermédiaire. | Vérification de la durée retenue, de sa justification et de la purge définitive. | CR-02/Q29, CR-02/Q51, CR-02/Q32 |
| REQ-110 | Hébergement des données en France ou en Europe. | Vérification de la localisation de l'hébergement retenu. | CR-02/Q35 |
| REQ-111 | Coût d'hébergement maîtrisé : 12 € mensuels TTC, tous frais compris, moins si possible ; aucun abonnement supplémentaire ; offre précise présentée avant souscription, règlement par le trésorier, aucun engagement pluriannuel. | Vérification de l'offre retenue, de sa présentation avant souscription et de l'absence d'engagement pluriannuel. | CR-02/Q34, CR-02/Q37, CR-03/Q59 |

## 11. Questions ouvertes et clôturées

### Questions restant à traiter

| # | Question | Décision à prendre | Responsable |
|---|---|---|---|
| QO-01 | Comment permettre au nouveau bureau de reprendre la main si les deux administrateurs quittent le club en même temps, sans compte administrateur permanent supplémentaire ni accès ouvert en temps normal ? | Étudier et justifier une solution dans une décision d'architecture, avant juin (V1.1). | Maîtrise d'œuvre |
| QO-02 | Quelle durée maximale est réellement justifiable pour conserver les noms dans l'historique ? | Vérifier les règles applicables ; retenir 3 ans si justifiable, sinon la durée maximale justifiable, sans entre-deux. | Maîtrise d'œuvre |
| QO-03 | Quelle obligation d'accessibilité est applicable à l'association ? | Vérifier et expliquer le niveau attendu à M. Payet. | Maîtrise d'œuvre |

### Questions clôturées

| # | État | Décision |
|---|---|---|
| QO-04 | Fermée — CR-03/Q57 | Priorités et versions cibles définies. |
| QO-05 | Fermée — CR-03/Q58 | Historique dans la fiche de compte dès janvier. |
| QO-06 | Fermée — CR-03/Q59 | Enveloppe votée de 12 €/mois, souscription conditionnelle. |
| QO-ACTION-04-01 | Tranchée — CR-04/Q67-Q75 | Demandes explicites, regroupées par tâche et traitées par tout administrateur actif ; socle et collecte en V1, affichages complémentaires reportables à V1.1. Voir REQ-023, REQ-024 et R-25. |

La sélection de l'offre d'hébergement reste un travail à réaliser. Il ne s'agit plus d'une question ouverte sur le montant du budget.

## 12. Validation client

| Version | Date | Présentée au client | Retour |
|---|---|---|---|
| v1.2 | 18/08/2026 | oui, le 18/11/2026 | Validée sous réserve de deux points : notifications in-app visibles dès connexion et parcours mobile contributeur. |
| v2.2 | 06/12/2026 | non | Version officielle de la refonte ; à présenter en relecture finale. |
| v2.3 | 07/12/2026 | non | Formalise les décisions de la simulation CR-03. La synthèse a été validée en séance (CR-03/Q66), mais le document v2.3 lui-même n'a pas encore fait l'objet d'une relecture client distincte. |
| v2.4 | 09/12/2026 | non | Formalise le CR-04. La synthèse a été validée pendant la simulation (CR-04/Q75) ; la version documentaire v2.4 n'a pas fait l'objet d'une relecture client distincte. |

> Les versions 2.0 et 2.1 étaient des brouillons internes, non diffusés et non soumis au client. Elles ne constituent pas des versions du présent document.

## Annexe A — Traçabilité CR-02

| Question | Décision retenue | Exigence / règle |
|---|---|---|
| CR-02/Q17 | Validation des objectifs et du périmètre ; deux réserves bloquantes : notifications in-app et mobile. | REQ-011, REQ-012 |
| CR-02/Q18 | Modules essentiels : actifs, risques, actions, tableau de bord, historique sous la tâche ; pas d'écran d'audit séparé. | REQ-001, REQ-002, REQ-004, REQ-006, REQ-013 |
| CR-02/Q19 | Savoir en deux minutes ce qui est urgent et qui s'en occupe ; montrer ce qui a été fait avec les dates. | REQ-002, REQ-004, REQ-006, objectif 2 |
| CR-02/Q20 | Notifications dans l'application uniquement, pas d'e-mail. | REQ-011, R-05 |
| CR-02/Q21 | Prévenir une semaine avant et clairement le jour même. | REQ-011, REQ-007 |
| CR-02/Q22 | Marquage automatique « en retard ». | REQ-007, R-06 |
| CR-02/Q23 | Notifications sur la première page à la connexion. | REQ-011, R-07 |
| CR-02/Q24 | Les administrateurs voient les retards sur leur tableau de bord. | REQ-007, REQ-002 |
| CR-02/Q25 | Deux administrateurs au maximum. | REQ-010, R-02 |
| CR-02/Q26 | L'administrateur restant nomme le remplaçant ; cas du double départ à étudier. | REQ-014, REQ-016, R-16 |
| CR-02/Q27 | Droits retirés immédiatement ; historique conservé. | REQ-014, R-09 |
| CR-02/Q28 | Changement de rôle tracé avec identité et date. | REQ-009, REQ-013, R-08 |
| CR-02/Q29 | Conservation 3 ans si justifiable. | REQ-109, R-13 |
| CR-02/Q30 | Bénévole sortant désactivé ; son nom reste sur ses actions. | REQ-014, R-10 |
| CR-02/Q31 | Voir son nom, ce qu'il a fait et quand. | REQ-006, REQ-013 |
| CR-02/Q32 | Suppression définitive à l'expiration. | REQ-109, R-13 |
| CR-02/Q33 | Ancien bénévole sans accès ; seuls les administrateurs voient l'historique. | REQ-102, R-12 |
| CR-02/Q34 | Budget 10 à 15 €/mois maximum, vote du bureau. | REQ-111, CT-04 |
| CR-02/Q35 | Hébergement en France ou en Europe. | REQ-110, CT-05 |
| CR-02/Q36 | Sauvegarde quotidienne ; perte d'une journée acceptable, pas d'un mois. | REQ-108, CT-08 |
| CR-02/Q37 | Pas d'abonnement supplémentaire ; pas d'e-mails. | REQ-111, CT-10 |
| CR-02/Q38 | Mobile pour Thomas : voir ses tâches et cocher fait. | REQ-012, CT-07 |
| CR-02/Q39 | Version mobile simple suffisante. | REQ-012, CT-07 |
| CR-02/Q40 | Obligation d'accessibilité à vérifier et expliquer ; lisibilité et non-blocage. | REQ-106, QO-03 |
| CR-02/Q41 | Agrandissement pour le trésorier ; daltonisme pour un bénévole. | REQ-106, CT-06 |
| CR-02/Q42 | Collecter nom, prénom, e-mail ; date de dernière connexion ; pas d'adresse IP. | REQ-105, REQ-017 |
| CR-02/Q43 | Contributeur : seulement ses tâches, avec le libellé du matériel concerné. | REQ-005, R-03 |
| CR-02/Q44 | Cocher et commenter ; ne pas modifier la tâche. | REQ-005 |
| CR-02/Q45 | Double authentification plus tard, pas en V1. | §6 |
| CR-02/Q46 | Impression écran suffisante ; pas d'export CSV/PDF. | REQ-019, §6 |
| CR-02/Q47 | Pas d'historique des évaluations de risque dans la liste ; uniquement dans le détail si existant. | §6 |
| CR-02/Q48 | Évolutions futures ou jamais. | §6 |
| CR-02/Q49 | Principe de la refonte validé sous réserve de relecture. | §12 |
| CR-02/Q50 | Pas de troisième administrateur permanent ; besoin de reprise sans porte ouverte. | REQ-016, R-15, R-16 |
| CR-02/Q51 | Pas d'anonymisation ; 3 ans avec les noms si justifiable, sinon maximum justifiable puis suppression. | REQ-109, R-13 |
| CR-02/Q52 | Sauvegarde quotidienne conservée 30 jours, restauration testée. | REQ-108, CT-08 |
| CR-02/Q53 | Synthèse validée : double départ, conservation, sauvegardes. | REQ-016, REQ-109, REQ-108 |
| CR-02/Q54 | Administrateur quittant le bureau : contributeur limité ou aucun accès, au cas par cas. | REQ-014, R-11 |
| CR-02/Q55 | Actions d'un bénévole sortant réassignées ; trace de l'ancien assigné. | REQ-015, R-14 |
| CR-02/Q56 | Contributeur peut voir l'historique de sa propre tâche, pas les risques. | REQ-018, REQ-102 |

## Annexe B — Journal des corrections de la revue du 6 décembre 2026

| Point de revue | Correction apportée en v2.2 |
|---|---|
| Sources non traçables par le script | Préfixes `CR-01/` et `CR-02/` rétablis dans tous les tableaux (exigences, contraintes, règles, annexe A). Les mentions « déduit » sont conservées là où la source est une inférence. |
| Identifiants réattribués | Les brouillons internes 2.0 et 2.1 sont déclarés non diffusés et retirés du §12. La v2.2 est la première version officielle : la numérotation est gelée à compter de maintenant. Aucune mention d'identifiant retiré ne subsiste dans le document. |
| Besoin d'impression perdu | Réintégré comme exigence fonctionnelle non bloquante (voir CU 3, ligne « impression lisible des écrans principaux »), et le hors périmètre est reformulé pour ne plus écarter que l'export CSV/PDF. |
| Dates incohérentes | v2.2 datée du 6 décembre 2026 ; revue de cohérence datée du 6 décembre 2026. |
| Collision C1–C10 / REAC | Contraintes renommées CT-01 à CT-10 ; renvois mis à jour dans tout le document. |
| Deux exigences mal marquées « déduit » | Passées en Must, source CR-02/Q17. |
| Indicateur « deux minutes » perdu | Réintégré dans l'objectif 2. |
| Fiche de compte présentée comme acquise | Le hors périmètre parle désormais d'un emplacement **proposé**, renvoyant à QO-05. |
| Question IP / ANSSI mal placée | Retirée du §11 ; traitée hors document, dans la décision d'architecture et le journal de projet. |
| Mention d'identifiants retirés | Supprimées du corps du document pour ne pas déclencher de fausse rupture de traçabilité. |

> Les identifiants d'exigences ne sont volontairement pas cités dans cette annexe : le script de traçabilité relève chaque identifiant présent dans le fichier et exigerait une source `CR-nn/Qnn` ou « déduit » sur la même ligne. Les corrections concernées sont décrites par leur intitulé.

## Annexe C — Traçabilité CR-03

| Question | Décision retenue | Exigence / règle |
|---|---|---|
| CR-03/Q57 | Priorités arbitrées : V1 en janvier, reprise de la main avant l'assemblée générale de fin juin, dernière connexion et historique contributeur reportables ; traces de compte consultables dès janvier. | REQ-009, REQ-010, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018 |
| CR-03/Q58 | Historique des comptes dans la fiche de chaque utilisateur ; pas d'écran global. | REQ-013 |
| CR-03/Q59 | Plafond de 12 €/mois tout compris voté ; offre présentée avant souscription, règlement par le trésorier, sans engagement pluriannuel. | REQ-111, CT-04 |
| CR-03/Q60 | Le contributeur peut commencer, interrompre ou terminer ; réouverture réservée aux administrateurs ; commentaire facultatif. | REQ-004, REQ-005, REQ-012, R-19 |
| CR-03/Q61 | Tableau de bord administrateur : retards, puis échéances de J à J+7 inclus, avec responsable ; mêmes bornes que le contributeur. | REQ-007, REQ-011, R-21 |
| CR-03/Q62 | Commentaires partagés transmis au nouvel assigné ; case « réservé au bureau » dès janvier. | REQ-012, REQ-018, REQ-021, R-20 |
| CR-03/Q63 | Remise et réinitialisation autonomes par les administrateurs ; mot de passe provisoire à durée de validité limitée. | REQ-104 |
| CR-03/Q64 | Réactivation explicite du compte existant, rôle contributeur, nouvel accès provisoire, sans reprise des anciennes tâches. | REQ-013, REQ-014, R-08, R-22 |
| CR-03/Q65 | Impression de toutes les lignes filtrées, en noir et blanc, sans commentaires ni détails des risques ; bilan par période pour juin ; dates de clôture enregistrées dès janvier. | REQ-004, REQ-019, REQ-022, REQ-106, R-23, R-24 |
| CR-03/Q66 | Synthèse validée ; case « réservé au bureau » décochée par défaut ; réactivation jamais automatique. | REQ-016, REQ-021, REQ-022 |

## Annexe D — Traçabilité CR-04

| Source | Décision | Exigences / règles |
|---|---|---|
| CR-04/Q67 | Remontée à l'écran des seules sollicitations utiles, aucun e-mail | REQ-023, R-05 |
| CR-04/Q68 | Case décochée par défaut, sans motif | REQ-012, REQ-023, R-25 |
| CR-04/Q69 | Traitement explicite et partagé, attribution conservée | REQ-023, REQ-024, R-25 |
| CR-04/Q70 | Une ligne par tâche, historique et relances | REQ-023, REQ-024, R-25 |
| CR-04/Q71 | Tâches terminées prioritaires | REQ-023, R-25 |
| CR-04/Q72 | Section prioritaire distincte des retards, état vide compact | REQ-007, REQ-023, R-21 |
| CR-04/Q73 | Exclusion complète des impressions | REQ-019, REQ-102, REQ-023, R-24 |
| CR-04/Q74 | Socle et collecte en V1, deux affichages reportables | REQ-023, REQ-024, R-25 |
| CR-04/Q75 | Synthèse confirmée ; égalité des administrateurs ; lecture sans traitement | REQ-023, REQ-024, R-25 |
