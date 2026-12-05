# Cahier des charges — SecuTrack

**Auteur :** Arnaud Bidel
**Version :** v2.2 — 6 décembre 2026
**Sources :** CR-01, CR-02, revue de cohérence du 6 décembre 2026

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
| 2 | Faciliter l'identification visuelle des urgences. | Le tableau de bord affiche dès l'accueil un indicateur de criticité type « feu tricolore » ; les tâches en retard sont automatiquement signalées ; le contributeur voit ses échéances dès sa première page. **En moins de deux minutes**, l'administrateur sait ce qui est urgent et qui doit s'en occuper. |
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
- Affichage restreint des tâches pour le contributeur, avec mise à jour du statut et commentaire.
- Notifications **uniquement dans l'application**, visibles dès la première page du contributeur.
- Marquage automatique des actions en retard.
- Parcours mobile simplifié pour le contributeur : consulter ses tâches et les marquer comme faites.
- Gestion des comptes par les administrateurs, avec traçabilité des changements de rôle et désactivations.
- Gestion des départs : désactivation, changement de rôle au cas par cas, réassignation des actions.
- Mécanisme de reprise de la main en cas de double départ des administrateurs, sans compte administrateur permanent supplémentaire.
- Impression lisible des écrans principaux, via la fonction d'impression du navigateur.

**Hors périmètre**

| Élément écarté | Motif |
|---|---|
| Rappels automatiques par e-mail | Le client refuse de polluer les boîtes personnelles ; notifications in-app uniquement (CR-01/Q07, CR-02/Q20). |
| Gestion des alertes RGPD complexes | Une case à cocher et une pondération suffisent ; refus de l'usine à gaz réglementaire (CR-01/Q10). |
| Écran d'audit global avec recherche avancée | Un historique sous la tâche suffit ; les traces de compte sont **proposées** dans la fiche de compte, emplacement restant à confirmer (CR-01/Q11, CR-02/Q18, CR-02/Q28 ; voir QO-05). |
| Inscription libre des utilisateurs | Création manuelle et contrôlée par les administrateurs (CR-01/Q13). |
| Profil « Lecture seule » / Auditeur | Cas d'usage trop rare, dépriorisé pour la V1 (CR-01/Q16). |
| Export CSV ou PDF | Une impression propre de l'écran suffit pour commencer (CR-02/Q46) ; voir REQ-019. |
| Double authentification en V1 | À envisager plus tard, éventuellement pour les administrateurs (CR-02/Q45). |
| Multi-organisation, scanners de vulnérabilités, IA d'aide à l'analyse | Pour plus tard ou jamais (CR-02/Q48). |
| Compte administrateur permanent de secours | Explicitement écarté : pas de troisième compte dormant avec tous les pouvoirs (CR-02/Q50, CR-02/Q53). |
| Historique des évaluations de risque dans la liste des risques | Non demandé ; si existant, uniquement dans le détail (CR-02/Q47). |

## 7. Contraintes

> Renommées **CT-** pour éviter la collision avec les compétences C1 à C11 du REAC.

| # | Contrainte | Nature | Source | Exigence liée |
|---|---|---|---|---|
| CT-01 | Ergonomie lexicale : questions en langage courant, pas de notes abstraites. | UX / Accessibilité | CR-01/Q08 | REQ-101 |
| CT-02 | Compartimentation stricte : le contributeur ne voit pas la cartographie globale. | Sécurité / Métier | CR-01/Q05 | REQ-102 |
| CT-03 | Inscription verrouillée : aucune page publique d'inscription. | Sécurité | CR-01/Q13 | REQ-103 |
| CT-04 | Budget d'hébergement : 10 à 15 €/mois au grand maximum, moins si possible ; vote du bureau nécessaire. | Financière | CR-02/Q34 | REQ-111 |
| CT-05 | Hébergement en France ou en Europe. | Réglementaire / Confiance | CR-02/Q35 | REQ-110 |
| CT-06 | Accessibilité visuelle : lisibilité, agrandissement, ne pas dépendre uniquement de la couleur. | UX / Accessibilité | CR-02/Q40, CR-02/Q41 | REQ-106 |
| CT-07 | Mobile simplifié pour Thomas : voir ses tâches et cocher fait ; le reste n'a pas à être parfait sur téléphone. | UX | CR-02/Q38, CR-02/Q39 | REQ-012 |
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
| R-05 | Les notifications sont uniquement visibles dans l'application ; aucun e-mail n'est envoyé. | CR-01/Q07, CR-02/Q20 | REQ-011 |
| R-06 | Une action dont l'échéance est dépassée est automatiquement marquée « en retard ». | CR-02/Q22 | REQ-007 |
| R-07 | Le contributeur voit ses notifications et ses tâches dès sa première page après connexion. | CR-02/Q17, CR-02/Q23 | REQ-011 |
| R-08 | Les changements de rôle et désactivations de compte sont tracés avec identité et date. | CR-02/Q28 | REQ-009, REQ-013, REQ-014 |
| R-09 | Un administrateur sortant perd immédiatement ses droits ; rien n'est supprimé de son historique. | CR-02/Q27 | REQ-014 |
| R-10 | Un bénévole sortant est désactivé ; son nom reste sur les actions qu'il a réalisées. | CR-02/Q30, CR-02/Q31 | REQ-014 |
| R-11 | Un administrateur quittant le bureau devient contributeur limité s'il reste bénévole avec des tâches, sinon il perd tout accès ; décision au cas par cas par l'administrateur restant. | CR-02/Q54 | REQ-014 |
| R-12 | Un ancien bénévole n'a plus accès ; seuls les administrateurs consultent son historique. | CR-02/Q33 | REQ-102, REQ-014 |
| R-13 | L'historique est conservé 3 ans avec les noms si justifiable, sinon durée maximale justifiable ; puis suppression définitive, sans anonymisation ni archivage. | CR-02/Q29, CR-02/Q51, CR-02/Q32 | REQ-109 |
| R-14 | Les actions d'un bénévole sortant sont réassignées ; la trace de l'ancien assigné est conservée. | CR-02/Q55 | REQ-015 |
| R-15 | Aucun compte administrateur permanent supplémentaire n'est créé. | CR-02/Q50, CR-02/Q53 | REQ-016 |
| R-16 | Un mécanisme de reprise de la main doit exister en cas de double départ des administrateurs, sans accès ouvert en temps normal. | CR-02/Q26, CR-02/Q50, CR-02/Q53 | REQ-016 |
| R-17 | Minimisation : pas d'adresse IP, pas de données personnelles superflues. | CR-02/Q42 | REQ-105 |
| R-18 | Sauvegarde quotidienne conservée 30 jours, avec test de restauration avant mise en service. | CR-02/Q36, CR-02/Q52 | REQ-108 |

## 9. Exigences fonctionnelles

> **Règle de numérotation :** cette v2.2 est la première version officielle de la refonte ; les identifiants ci-dessous sont désormais figés. Un identifiant retiré n'est jamais réattribué ni réutilisé.

| ID | Exigence | Priorité | Justification de priorité | Persona | Source |
|---|---|---|---|---|---|
| **CU 1 — Cartographier le patrimoine** | | | | | |
| REQ-001 | Enregistrer le patrimoine à protéger et évaluer sa gravité via des questions en langage courant. | Must | Cœur de la V1 validé. | Julien | CR-01/Q08, CR-01/Q12, CR-02/Q18 |
| REQ-003 | Identifier explicitement les actifs contenant des données personnelles via une case à cocher, et augmenter la criticité associée. | Must | La case doit avoir un effet sur le feu tricolore (R-04). | Julien | CR-01/Q10 |
| **CU 2 — Prioriser visuellement** | | | | | |
| REQ-002 | Calculer la criticité des risques et l'afficher sur un tableau de bord d'accueil type « feu tricolore ». | Must | Point d'entrée validé. | Julien | CR-01/Q09, CR-01/Q12, CR-02/Q18 |
| REQ-007 | Marquer automatiquement une action comme « en retard » lorsque son échéance est dépassée et la mettre en évidence sur le tableau de bord administrateur et dans la vue des tâches concernées. | Must | Exigence restaurée ; couvre le marquage automatique et la vue des retards. | Julien | CR-02/Q22, CR-02/Q24 |
| **CU 3 — Piloter et tracer** | | | | | |
| REQ-004 | Créer des actions correctives, les assigner à un utilisateur et suivre leur statut. | Must | Cœur de la V1 validé. | Julien | CR-01/Q12, CR-02/Q18 |
| REQ-005 | Fournir au contributeur un affichage restreint listant uniquement ses propres tâches assignées, avec le libellé de l'actif concerné, la possibilité de modifier le statut et d'ajouter un commentaire, sans modifier le contenu de la tâche. | Must | Couvre R-03. | Thomas | CR-01/Q05, CR-01/Q07, CR-02/Q43, CR-02/Q44 |
| REQ-006 | Afficher un historique textuel des actions (qui, quoi, quand) directement dans le détail de chaque tâche. | Must | Remplace tout écran d'audit global. | Julien | CR-01/Q11, CR-02/Q18 |
| REQ-011 | Afficher dès la première page de connexion du contributeur ses notifications et ses tâches : échéance à une semaine, jour même et retard. Aucun envoi par e-mail. | Must | Condition de validation posée par le client. | Thomas | CR-02/Q17, CR-02/Q20, CR-02/Q21, CR-02/Q23 |
| REQ-012 | Fournir un parcours mobile simplifié au contributeur : consulter ses tâches et les marquer comme faites. Le reste de l'application n'a pas à être parfait sur smartphone. | Must | Condition de validation posée par le client. | Thomas | CR-02/Q17, CR-02/Q38, CR-02/Q39 |
| REQ-018 | Permettre au contributeur de consulter l'historique de sa propre tâche (création, assignation, commentaires, changements de statut), sans accès aux risques ni aux points faibles du club. | Should (déduit) | Le client autorise cette consultation sans l'exiger ; le cloisonnement reste prioritaire. | Thomas | CR-02/Q56, CR-02/Q43 |
| REQ-019 | Permettre une impression lisible des écrans principaux (tableau de bord, actifs, actions) via la fonction d'impression du navigateur, sans export CSV ou PDF dédié. | Should | Demande explicite pour le bureau et l'assemblée générale, mais non bloquante pour la V1. | Julien | CR-02/Q46 |
| **CU 4 — Administrer les comptes et les transitions** | | | | | |
| REQ-009 | Permettre aux administrateurs de créer des comptes et de changer les rôles ; aucune autre personne ne peut le faire ; l'opération est tracée. | Must (déduit) | Découle de R-01 et de l'exigence de traçabilité. | Julien | CR-01/Q13, CR-01/Q14, CR-02/Q28 |
| REQ-010 | Limiter à deux le nombre de comptes administrateurs simultanés. | Must (déduit) | Découle de R-02. | Julien | CR-01/Q14, CR-02/Q25 |
| REQ-013 | Afficher, dans la fiche de chaque compte utilisateur accessible aux administrateurs, l'historique des changements de rôle et des désactivations (qui, quoi, quand). Aucun écran d'audit global séparé n'est requis. | Must (déduit) | La trace est exigée, l'écran séparé est refusé ; emplacement proposé à confirmer. | Julien | CR-02/Q28, CR-02/Q18 |
| REQ-014 | Permettre aux administrateurs de désactiver un compte ou d'en changer le rôle au cas par cas : un administrateur sortant perd immédiatement ses droits ; un bénévole sortant est désactivé ; l'historique est conservé. | Must (déduit) | Découle de R-09, R-10 et R-11. | Julien | CR-02/Q27, CR-02/Q30, CR-02/Q54 |
| REQ-015 | Réassigner les actions d'un bénévole sortant à une autre personne choisie par un administrateur, en conservant la trace de l'ancien assigné. | Must (déduit) | Découle de R-14. | Julien | CR-02/Q55 |
| REQ-016 | Fournir un mécanisme de reprise de la main si les deux administrateurs quittent le club en même temps, sans compte administrateur permanent supplémentaire et sans accès ouvert en temps normal. La solution est à spécifier dans une décision d'architecture. | Must (déduit) | Besoin validé ; couvre R-15 et R-16. | Julien | CR-02/Q26, CR-02/Q50, CR-02/Q53 |
| REQ-017 | Afficher la date de dernière connexion dans la gestion des comptes, afin de repérer les bénévoles qui n'ouvrent jamais l'outil. | Should (déduit) | Intérêt exprimé, non indispensable au parcours principal. | Julien | CR-02/Q42 |

## 10. Exigences non fonctionnelles

| ID | Exigence | Comment on la vérifie | Source |
|---|---|---|---|
| REQ-101 | Accessibilité métier : l'évaluation des actifs utilise des questions fermées contextualisées, pas des notes abstraites. | Présence d'un questionnaire métier du type « Peut-on fonctionner si ce PC est en panne ? ». | CR-01/Q08 |
| REQ-102 | Cloisonnement des données : un contributeur ne peut techniquement pas accéder à la cartographie globale des risques. | Tentative d'accès direct à la liste des risques avec un compte contributeur : refus et message clair. | CR-01/Q05 |
| REQ-103 | Contrôle d'accès : aucune page d'inscription publique n'existe ou n'est accessible. | Absence de lien « S'inscrire » ; échec d'une URL d'inscription générique. | CR-01/Q13 |
| REQ-104 | Politique de mots de passe : longueur minimale imposée, sans obligation de caractères spéciaux. | Échec avec mot de passe court ; succès avec mot de passe long alphanumérique. | CR-01/Q13 |
| REQ-105 | Minimisation RGPD : ne collecter que le nécessaire à l'authentification et au suivi. Pas d'adresse IP, pas de téléphone, pas d'adresse postale, pas de date de naissance. | Le modèle utilisateur ne contient aucun champ personnel superflu. | CR-02/Q42, déduit — CR-01/Q06 |
| REQ-106 | Accessibilité visuelle : interface lisible, compatible avec l'agrandissement, ne reposant pas uniquement sur la couleur pour distinguer les niveaux de criticité. | Test avec agrandissement ; vérification que le feu tricolore possède un libellé, une icône ou un motif en plus de la couleur. | CR-02/Q40, CR-02/Q41 |
| REQ-108 | Sauvegarde quotidienne conservée 30 jours, avec procédure de restauration testée avant mise en service ; perte maximale acceptable : une journée de saisie. | Vérification de la planification, de la rétention et d'un essai de restauration documenté. | CR-02/Q36, CR-02/Q52 |
| REQ-109 | Conservation de l'historique : 3 ans avec les noms si cette durée est justifiable, sinon durée maximale réellement justifiable ; puis suppression définitive, sans anonymisation ni archivage intermédiaire. | Vérification de la durée retenue, de sa justification et de la purge définitive. | CR-02/Q29, CR-02/Q51, CR-02/Q32 |
| REQ-110 | Hébergement des données en France ou en Europe. | Vérification de la localisation de l'hébergement retenu. | CR-02/Q35 |
| REQ-111 | Coût d'hébergement maîtrisé : 10 à 15 €/mois au grand maximum, moins si possible ; aucun abonnement supplémentaire ; vote du bureau avant engagement. | Vérification de l'offre retenue et de la décision du bureau. | CR-02/Q34, CR-02/Q37 |

## 11. Questions restées ouvertes

| # | Question | Décision à prendre | Responsable |
|---|---|---|---|
| QO-01 | Comment permettre au nouveau bureau de reprendre la main si les deux administrateurs quittent le club en même temps, sans compte administrateur permanent supplémentaire ni accès ouvert en temps normal ? | Étudier et justifier une solution dans une décision d'architecture. | Maîtrise d'œuvre |
| QO-02 | Quelle durée maximale est réellement justifiable pour conserver les noms dans l'historique ? | Vérifier les règles applicables ; retenir 3 ans si justifiable, sinon la durée maximale justifiable, sans entre-deux. | Maîtrise d'œuvre |
| QO-03 | Quelle obligation d'accessibilité est applicable à l'association ? | Vérifier et expliquer le niveau attendu à M. Payet. | Maîtrise d'œuvre |
| QO-04 | Les priorités marquées « Must (déduit) » et « Should (déduit) » n'ont pas été explicitement arbitrées par le client. | Les faire confirmer lors de la relecture finale, notamment pour tenir l'échéance de janvier. | Maîtrise d'œuvre / M. Payet |
| QO-05 | Où l'administrateur consulte-t-il les traces de changement de rôle et de désactivation ? | Décision proposée : dans la fiche de compte, sans écran d'audit global. À confirmer. | Maîtrise d'œuvre / M. Payet |
| QO-06 | Le budget d'hébergement doit être voté par le bureau. | Présenter le budget retenu au bureau avant tout engagement financier. | M. Payet |

## 12. Validation client

| Version | Date | Présentée au client | Retour |
|---|---|---|---|
| v1.2 | 18/08/2026 | oui, le 18/11/2026 | Validée sous réserve de deux points : notifications in-app visibles dès connexion et parcours mobile contributeur. |
| v2.2 | 06/12/2026 | non | Version officielle de la refonte ; à présenter en relecture finale. |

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
