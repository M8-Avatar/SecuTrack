# Analyse d'impact du CR-04 — SecuTrack

**Auteur :** Arnaud BIDEL
**Date :** 9 décembre 2026
**Version de référence :** cahier des charges v2.3
**Version cible :** v2.4 (version corrigée à intégrer)
**Source principale :** `docs/compte-rendu-entretien-04.md`
**Origine :** relecture du zoning MOB-05, issue #12 ; QO-ACTION-04-01 (PR #36 fusionnée).

## 1. Objet

Le signalement d'une erreur de clôture par commentaire existe dans SPEC-ACTION-04 SC-06, mais aucun besoin validé ne prévoit sa remontée au bureau. Le CR-04 établit ce nouveau besoin. La synthèse a été confirmée en simulation à Q75 ; la v2.4 elle-même n'a pas encore été relue.

## 2. Évolution fonctionnelle

| Source | Décision | Impact |
|---|---|---|
| CR-04/Q67-Q68 | Sollicitation volontaire par commentaire partagé ; case décochée, pas de motif ni e-mail | Nouveau besoin, MOB-05 / CTR-03 |
| CR-04/Q69-Q70 | Une demande en attente par tâche, traitement explicite commun, relances et nouveaux cycles | Cycle de vie métier, droits, cohérence transactionnelle |
| CR-04/Q71-Q72 | Demandes des tâches terminées prioritaires, section distincte avant retards, état vide compact | ADM-01 ; articulation avec criticité et échéances |
| CR-04/Q73 | Aucune information d'intervention sur papier | REQ-019, R-24, SPEC-UI-02, recettes d'impression |
| CR-04/Q74-Q75 | Socle et collecte V1 ; deux affichages reportables avant juin ; égalité des administrateurs | Versions, planning, RBAC, historique |

## 3. Exigences et règles

Ajouter REQ-023 (Must, V1 : socle et collecte), REQ-024 (Should, V1.1 : affichages complémentaires, avançable en V1) et R-25. REQ-021 conserve son périmètre de visibilité et transmission des commentaires ; elle ne se substitue pas à la nouvelle exigence. Compléter R-05, R-21, R-24 et les exigences REQ-007, REQ-012, REQ-019 et REQ-102 pour expliciter leurs interfaces avec REQ-023. Conserver les identifiants historiques, les règles de réouverture et la limite de deux administrateurs actifs (REQ-010/R-02). La mention d'un futur secrétaire à Q75 confirme une règle de permission fondée sur le rôle, pas une modification du plafond.

QO-ACTION-04-01 passe à « Tranchée (CR-04/Q67-Q75) ». Les QO-01 à QO-03 demeurent inchangées.

## 4. Versions de livraison

- V1 — REQ-023 (Must) : création des sollicitations, regroupement, priorité, consultation, traitement et réapparition ; collecte des données relatives aux sollicitations et traitements.
- V1.1 — REQ-024 (Should, avançable en V1) : compteur de sollicitations en attente par tâche et affichage dédié de l'auteur/date des traitements dans le détail. Ces deux affichages peuvent être avancés en V1 après estimation, sans remettre en cause les événements administratifs déjà exigés. La collecte des nouveaux traitements est obligatoire en V1 ; leur restitution nominative dans le détail relève de REQ-024.
- Aucune extension du calendrier de livraison ni du budget de 12 €/mois TTC n'est présumée. La charge doit être réestimée dans #29.

## 5. Conception déduite et données (à arbitrer dans #21 et #24)

La demande est distincte du statut de l'action : lire, commenter sans demande, réassigner, clôturer ou rouvrir l'action ne vaut pas traitement. Le classement prioritaire utilise le statut courant DONE, sans déduction de motif à partir du texte.

Recommandation : distinguer le commentaire partagé porteur d'une sollicitation et un enregistrement de traitement regroupant les sollicitations effectivement prises en charge. Conserver l'état métier faisant autorité et les commentaires dans PostgreSQL, conformément à l'orientation de l'analyse d'impact v2.2 → v2.3. MongoDB conserve les événements du journal append-only ; ne pas transformer le journal en registre métier mutable. Voir les variantes détaillées dans `propositions-modifications-v2.4.md`.

Prévoir une transaction métier unique, un refus sans effet d’un traitement portant sur un ensemble de sollicitations devenu obsolète, suivi d’une actualisation et d’une nouvelle commande explicite, ainsi qu'une traçabilité durable des opérations effectives. La stratégie d'outbox transactionnelle reste à étudier dans #21 ; ADR-003 n'est pas révisé par ce document. Respecter les règles de minimisation, de sauvegarde et de conservation déjà prévues (#26, #27).

## 6. Documents et travaux impactés

| Support | Travail |
|---|---|
| docs/cahier-des-charges.md | v2.4, périmètre, exigences, règles, validation, annexe CR-04 |
| specs/action.md | SPEC-ACTION-04 : scénarios, QO ; SPEC-ACTION-01, 02 et 03 : cohérence commentaire, ordre du tableau et historique |
| specs/risk.md | SPEC-RISK-02 : priorité des demandes sur la page, criticité toujours inchangée |
| specs/ui.md | SPEC-UI-01 : case mobile ; SPEC-UI-02 : sélection positive de champs sans demandes |
| docs/matrice-rbac.md | Permissions, refus serveur, égalité des administrateurs |
| tests/cases/ | Actualiser CASE-ACTION-04, CASE-ACTION-02, CASE-ACTION-03, CASE-UI-01, CASE-UI-02, CASE-RISK-04 |
| #12 zoning / #13 wireframes | MOB-05, CTR-03, ADM-01, ADM-09 : variantes V1 et affichages V1.1 ; vérifier PRINT-01 à 03 |
| #21 architecture / #24 modèle / #25 UML | Cohérence inter-bases, schéma, cycle de vie, séquences concurrentes |
| #26 sauvegarde / #27 conservation | Inclure les nouvelles données et leurs relations, sans inventer de nouvelle durée |
| #29 planning / #34 plan de tests | Réévaluer charge et calendrier ; scénarios, tests automatisés et recette |

## 7. Critères de passage à la conception

1. CR-04 et modifications v2.4 relus, sources et identifiants vérifiés.
2. Spécifications, cas de test et RBAC cohérents ; baseline de traçabilité contrôlée et générée par le script, sans masquer les ruptures.
3. Maquettes V1 et V1.1 identifiées ; modèle et décisions techniques non présentés comme déjà implémentés.
4. Estimation de charge puis décision de maintien ou d'avancement des affichages reportables.

L'impact ne justifie pas une refonte générale de SecuTrack. La criticité, les échéances, l'authentification, les règles de clôture et le cloisonnement restent applicables. L'enjeu principal est la cohérence du nouveau cycle de vie des demandes avec les commentaires, le tableau de bord et le journal.
