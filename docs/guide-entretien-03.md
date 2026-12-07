# Guide d'entretien n° 03 — Validation fonctionnelle finale

**Projet :** SecuTrack
**Commanditaire de référence :** Association Réunion Nautique Jeunesse
**Interlocuteur :** M. Julien Payet, président de l'association
**Maîtrise d'œuvre :** Arnaud BIDEL
**Date de l'entretien :** à renseigner
**Statut :** préparé — entretien à réaliser
**Documents de référence :** cahier des charges v2.2, CR-01, CR-02 et spécifications fonctionnelles des domaines ASSET, RISK, ACTION, AUTH et UI.

> Précision méthodologique : SecuTrack est un projet réalisé dans le cadre de la formation Concepteur Développeur d'Applications, sans commanditaire réel. L'entretien est réalisé avec un assistant IA tenant le rôle d'un profil-type représentatif du public cible. Ce document constitue un guide de préparation et ne contient aucune réponse attribuée au client.

## 1. Objectifs de l'entretien

Ce troisième entretien a pour objectif de lever les dernières ambiguïtés fonctionnelles avant la finalisation des maquettes et le lancement de la conception technique.

Il doit permettre de :

- confirmer les priorités fonctionnelles au regard de l'échéance de janvier 2027 ;
- préciser les interactions autorisées aux contributeurs ;
- confirmer les informations attendues sur les interfaces administratives ;
- clarifier les modalités de gestion des comptes utilisateurs ;
- préciser le périmètre de l'impression des écrans ;
- vérifier l'avancement de la validation du budget par le bureau.

L'entretien ne vise pas à remettre en question les décisions déjà validées lors des deux précédents échanges, sauf si le client exprime explicitement un changement de besoin.

Les décisions techniques relevant de la maîtrise d'œuvre ne sont pas soumises au client sous la forme de choix d'implémentation.

## 2. Modalités de conduite

Les questions sont numérotées à partir de Q57, dans la continuité du CR-02.

Les questions principales sont posées en langage courant, sans employer les identifiants techniques, les noms de statuts internes ou les références aux spécifications.

Les relances sont utilisées uniquement lorsque la réponse principale ne permet pas de lever complètement l'ambiguïté.

Les références documentaires associées à chaque question servent à assurer la traçabilité du besoin. Elles ne constituent pas une partie du questionnaire adressé au client.

Les réponses seront consignées dans le compte rendu de l'entretien, en distinguant :

- les décisions explicitement validées ;
- les nouvelles demandes ;
- les points restant ouverts ;
- les décisions relevant de la maîtrise d'œuvre.

Les réponses ne doivent pas être anticipées dans le présent guide.

## 3. Introduction proposée

Bonjour M. Payet,

Lors de notre dernier entretien, nous avons précisé le fonctionnement de SecuTrack, notamment les accès des bénévoles, les échéances des tâches, la gestion des départs et l'utilisation sur téléphone.

J'ai depuis repris le cahier des charges et détaillé le fonctionnement des différentes parties de l'application.

Avant de poursuivre la conception des écrans et de commencer le développement, j'aimerais revenir avec vous sur quelques situations concrètes qui n'ont pas encore été complètement définies.

L'objectif est de nous assurer que la première version correspond bien à vos besoins, tout en respectant l'échéance de janvier.

## 4. Questions soumises au client

### Q57 — Priorités de la première version

**Question ouverte concernée :** QO-04.

**Exigences concernées :** REQ-009, REQ-010, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018.

**Objectif :** confirmer les priorités déduites des précédents entretiens et identifier les fonctionnalités pouvant éventuellement être reportées après janvier.

**Question principale — [Arnaud Bidel] :**

Pour que nous puissions tenir l'échéance de janvier, j'aimerais vérifier avec vous les priorités de la première version.

Parmi les fonctionnalités suivantes, lesquelles doivent absolument être disponibles dès la mise en service, et lesquelles pourraient attendre une prochaine version ?

#### Support de discussion à présenter au client

| Fonctionnalité | Indispensable dès janvier | Peut attendre | À préciser |
|---|---|---|---|
| Créer les comptes des utilisateurs et modifier leurs droits, en gardant une trace de ces opérations | | | |
| Limiter à deux le nombre de personnes disposant de tous les droits | | | |
| Retrouver qui a modifié les droits d'un utilisateur ou désactivé son compte, et à quelle date | | | |
| Retirer les accès des personnes qui quittent le bureau ou l'association, sans perdre leur historique | | | |
| Confier à un autre bénévole les tâches d'une personne qui quitte l'association, en conservant la trace de l'ancien responsable | | | |
| Permettre au nouveau bureau de reprendre la main si les deux administrateurs quittent leurs fonctions en même temps | | | |
| Voir la date à laquelle chaque bénévole s'est connecté pour la dernière fois | | | |
| Permettre à un bénévole de consulter l'historique autorisé de ses propres tâches | | | |

#### Relances éventuelles

- Si cette fonctionnalité n'était disponible qu'après janvier, cela vous empêcherait-il de commencer à utiliser SecuTrack ?
- Certaines de ces fonctionnalités doivent-elles impérativement être disponibles ensemble ?
- Une fonctionnalité est-elle particulièrement importante pour le fonctionnement quotidien du club ?

#### Notes internes — maîtrise d'œuvre

Les priorités actuellement inscrites dans le cahier des charges sont les suivantes :

| Exigence | Priorité actuelle |
|---|---|
| REQ-009 | Must (déduit) |
| REQ-010 | Must (déduit) |
| REQ-013 | Must (déduit) |
| REQ-014 | Must (déduit) |
| REQ-015 | Must (déduit) |
| REQ-016 | Must (déduit) |
| REQ-017 | Should (déduit) |
| REQ-018 | Should (déduit) |

Les priorités actuelles ne sont pas indiquées dans le support présenté au client afin de ne pas orienter ses arbitrages.

La question porte sur la priorité de réalisation des fonctionnalités, et non sur la suppression des garanties de sécurité déjà validées.

Un éventuel report ne doit pas introduire un accès non autorisé, un troisième administrateur permanent ou une perte de traçabilité incompatible avec les règles métier existantes.

Les conséquences techniques et les dépendances entre fonctionnalités seront analysées après l'entretien.

**Sources antérieures :** CR-01/Q13, CR-01/Q14, CR-02/Q18, CR-02/Q25, CR-02/Q26, CR-02/Q27, CR-02/Q28, CR-02/Q30, CR-02/Q42, CR-02/Q50, CR-02/Q53, CR-02/Q54, CR-02/Q55, CR-02/Q56.

---

### Q58 — Consultation de l'historique des comptes

**Question ouverte concernée :** QO-05.

**Exigence concernée :** REQ-013.

**Spécification concernée :** SPEC-AUTH-06.

**Objectif :** confirmer l'emplacement de consultation des traces administratives relatives aux comptes utilisateurs.

**Question principale — [Arnaud Bidel] :**

Imaginons que vous souhaitiez retrouver qui a retiré les droits d'un ancien membre du bureau, ou qui a désactivé le compte d'un bénévole.

À quel endroit de l'application vous attendriez-vous à retrouver ces informations ?

#### Relances éventuelles

- Lorsque vous consultez la fiche d'un utilisateur, quelles informations sur les changements de ses droits souhaiteriez-vous retrouver ?
- La consultation de ces informations dans la fiche de la personne concernée vous suffirait-elle ?
- Avez-vous besoin de retrouver les changements concernant plusieurs personnes depuis un même endroit ?

#### Notes internes — maîtrise d'œuvre

Le cahier des charges prévoit provisoirement la consultation des événements administratifs dans la fiche de chaque compte.

Le client a précédemment exprimé qu'un écran de journal d'activité séparé ne lui était pas nécessaire pour le suivi des tâches. Il n'a toutefois pas explicitement validé l'emplacement des événements de compte.

La question doit permettre de confirmer ou de remettre en cause la présentation proposée, sans suggérer immédiatement la création d'un écran d'audit supplémentaire.

Le besoin de tracer l'auteur, l'opération et sa date est déjà établi.

**Sources antérieures :** CR-02/Q18, CR-02/Q28.

---

### Q59 — Validation du budget par le bureau

**Question ouverte concernée :** QO-06.

**Contrainte concernée :** CT-04.

**Exigence liée :** REQ-111.

**Objectif :** connaître l'état d'avancement de la validation financière par le bureau de l'association.

**Question principale — [Arnaud Bidel] :**

Lors de notre dernier entretien, vous m'aviez indiqué qu'un budget de dix à quinze euros par mois au maximum devait être soumis au bureau.

Où en êtes-vous aujourd'hui concernant cette validation ?

#### Relances éventuelles

Si le bureau a déjà statué :

- Quel montant mensuel maximum a été retenu ?
- Y a-t-il des conditions particulières associées à cette décision ?

Si le bureau n'a pas encore statué :

- À quel moment pensez-vous pouvoir lui présenter le budget ?
- Y a-t-il des informations dont vous avez besoin pour préparer cette décision ?

#### Notes internes — maîtrise d'œuvre

Le budget évoqué dans le CR-02 ne constitue pas encore une autorisation de dépense.

Aucune offre d'hébergement définitive ni aucun montant contractuel ne sont présentés dans ce guide.

Si le vote n'a pas eu lieu, QO-06 reste ouverte.

Si une enveloppe budgétaire a été validée, son montant et les éventuelles conditions associées sont consignés dans le compte rendu.

La sélection de l'hébergement, la localisation des données, les sauvegardes et la maîtrise des coûts relèvent des travaux de conception technique.

Aucun engagement financier n'est pris à l'occasion de cet entretien.

**Sources antérieures :** CR-02/Q34, CR-02/Q37.

---

### Q60 — Actions autorisées au contributeur

**Question ouverte concernée :** QO-ACTION-01-01.

**Exigences concernées :** REQ-004, REQ-005, REQ-012.

**Spécification concernée :** SPEC-ACTION-01.

**Objectif :** déterminer les changements de statut qu'un contributeur peut effectuer sur ses propres tâches.

**Question principale — [Arnaud Bidel] :**

Lorsqu'une tâche est confiée à Thomas, comment souhaitez-vous qu'il puisse indiquer l'avancement de son travail dans SecuTrack ?

#### Relances éventuelles

- S'il commence une tâche mais ne peut pas la terminer immédiatement, que doit-il pouvoir indiquer dans l'application ?
- S'il marque une tâche comme faite par erreur, comment souhaitez-vous que cette situation soit corrigée ?
- Qui doit pouvoir remettre une tâche terminée parmi les tâches à effectuer ?

#### Notes internes — maîtrise d'œuvre

Le fonctionnement provisoire autorise le contributeur à effectuer uniquement les transitions suivantes :

- TODO vers DONE ;
- IN_PROGRESS vers DONE.

Les autres transitions sont réservées aux administrateurs.

Le modèle de données contient déjà les statuts TODO, IN_PROGRESS et DONE.

La question doit permettre de déterminer séparément :

- si le contributeur peut signaler qu'une tâche est en cours ;
- s'il peut remettre une tâche en cours parmi les tâches à effectuer ;
- s'il peut rouvrir une tâche terminée ;
- si certaines corrections nécessitent l'intervention d'un administrateur.

Le contributeur ne peut pas modifier le contenu de la tâche ni accéder aux risques associés. Ces restrictions ont déjà été validées.

**Sources antérieures :** CR-01/Q05, CR-02/Q38, CR-02/Q39, CR-02/Q44.

---

### Q61 — Échéances sur le tableau de bord administrateur

**Question ouverte concernée :** QO-ACTION-02-01.

**Exigences concernées :** REQ-007, REQ-011.

**Spécification concernée :** SPEC-ACTION-02.

**Objectif :** déterminer les informations relatives aux échéances que les administrateurs doivent retrouver sur leur tableau de bord.

**Question principale — [Arnaud Bidel] :**

Lorsque vous ou le trésorier ouvrez SecuTrack, quelles informations concernant les dates d'échéance des tâches souhaitez-vous retrouver sur votre tableau de bord ?

#### Relances éventuelles

- Lorsqu'une tâche doit être terminée aujourd'hui, souhaitez-vous en être informé depuis cet écran ?
- Et lorsqu'une tâche doit être réalisée dans les sept prochains jours ?
- Souhaitez-vous retrouver les mêmes catégories d'échéances que les bénévoles, ou une présentation différente ?

#### Notes internes — maîtrise d'œuvre

CR-02/Q21 indique que M. Payet souhaite également voir les échéances de son côté.

CR-02/Q24 confirme explicitement que les retards doivent apparaître sur le tableau de bord administrateur.

La présence des échéances du jour et des sept prochains jours sur ce tableau de bord reste à confirmer.

Le classement des échéances sur la première page du contributeur est déjà défini et ne fait pas l'objet d'un nouvel arbitrage.

Il ne s'agit pas de réintroduire des notifications par e-mail ou des notifications concernant chaque tâche terminée.

**Sources antérieures :** CR-02/Q19, CR-02/Q21, CR-02/Q23, CR-02/Q24.

---

### Q62 — Visibilité des commentaires après réassignation

**Question ouverte concernée :** QO-ACTION-03-01.

**Exigences concernées :** REQ-005, REQ-006, REQ-018, REQ-102.

**Spécification concernée :** SPEC-ACTION-03.

**Objectif :** préciser quelles informations issues des commentaires sont accessibles au contributeur actuellement assigné à une tâche.

**Question principale — [Arnaud Bidel] :**

Quand la tâche passe de Thomas à Marc, que doit voir Marc des commentaires laissés avant lui ?

#### Relances éventuelles

- Y a-t-il des commentaires que vous souhaiteriez réserver au président et au trésorier ?
- Qu'en est-il des commentaires que vous ou le trésorier ajoutez directement à une tâche ?
- Une fois la tâche confiée à Marc, que souhaitez-vous qu'il puisse retrouver des échanges précédents ?
- Si certains commentaires doivent rester réservés aux administrateurs, comment souhaiteriez-vous que cette distinction soit faite dans votre utilisation quotidienne ?

#### Notes internes — maîtrise d'œuvre

Le client a déjà confirmé que le contributeur peut consulter les événements autorisés de sa propre tâche, mais qu'il ne doit accéder à aucune information concernant les risques ou les points faibles du club.

Dans la spécification actuelle, seuls les commentaires rédigés par le contributeur lui-même lui sont accessibles. Les autres commentaires restent réservés aux administrateurs.

Cette restriction est provisoire.

Elle peut toutefois empêcher une transmission utile d'informations lors de la réassignation d'une tâche, notamment dans le cas du commentaire de suivi évoqué en CR-02/Q44.

La réponse doit permettre de distinguer :

- les commentaires du contributeur actuel ;
- les commentaires des précédents assignés ;
- les commentaires des administrateurs ;
- les éventuels commentaires réservés à l'administration.

La question principale ne présente pas d'emblée les difficultés de confidentialité afin de ne pas orienter la réponse.

Les relances doivent ensuite permettre de concilier le besoin de transmission des informations et les restrictions de confidentialité déjà validées.

Une éventuelle autorisation de consulter les commentaires précédents ne constitue pas une autorisation d'accéder aux risques ou aux points faibles du club.

Le mécanisme technique permettant d'appliquer la règle retenue sera étudié après l'entretien.

**Sources antérieures :** CR-02/Q43, CR-02/Q44, CR-02/Q55, CR-02/Q56.

---

### Q63 — Remise et récupération des accès utilisateurs

**Question ouverte concernée :** QO-AUTH-04-01.

**Exigences liées :** REQ-009, REQ-103, REQ-104.

**Spécification concernée :** SPEC-AUTH-04.

**Contraintes concernées :** CT-03, CT-10.

**Objectif :** définir les modalités pratiques de remise d'un accès lors de la création d'un compte et de récupération d'un accès en cas d'oubli du mot de passe.

**Question principale — [Arnaud Bidel] :**

Lorsque vous créez un compte pour un nouveau bénévole, comment souhaitez-vous lui remettre les informations nécessaires pour qu'il puisse se connecter ?

Et si ce bénévole oublie ensuite son mot de passe, comment souhaitez-vous que cela se passe ?

#### Relances éventuelles

- Le bénévole doit-il vous contacter personnellement, contacter le trésorier, ou les deux possibilités doivent-elles être prévues ?
- Comment cela devrait-il se passer si le bénévole n'est pas présent au local ?
- Lorsque le bénévole reçoit un accès provisoire, comment souhaitez-vous qu'il puisse ensuite définir son propre mot de passe ?
- Si le trésorier oublie son mot de passe, comment souhaitez-vous organiser le rétablissement de son accès ?

#### Notes internes — maîtrise d'œuvre

Les comptes sont créés par les administrateurs.

Aucune inscription publique ni aucun e-mail transactionnel envoyé par SecuTrack ne sont prévus.

La spécification actuelle prévoit provisoirement :

- un mot de passe provisoire lors de la création du compte ;
- un changement obligatoire avant l'accès aux fonctionnalités métier ;
- une réinitialisation administrée en cas d'oubli ;
- l'invalidation des anciennes sessions après réinitialisation.

Le client n'a pas explicitement validé les modalités pratiques de remise et de récupération des accès.

La question porte sur l'organisation souhaitée au sein de l'association.

Le choix du mécanisme de génération, de la durée de validité, du canal sécurisé de transmission et des protections techniques relève de la maîtrise d'œuvre.

Les mesures de sécurité ne sont pas abandonnées pour des raisons de commodité. Si la pratique souhaitée présente un risque, une solution adaptée devra être proposée et justifiée.

La récupération exceptionnelle de l'accès lorsqu'aucun administrateur ne peut intervenir relève d'une décision d'architecture distincte.

**Sources antérieures :** CR-01/Q13, CR-01/Q14, CR-02/Q37.

---

### Q64 — Retour d'un ancien bénévole

**Question ouverte concernée :** QO-AUTH-05-01.

**Exigences liées :** REQ-009, REQ-014.

**Spécification concernée :** SPEC-AUTH-05.

**Objectif :** déterminer le traitement du compte d'un bénévole qui revient dans l'association après avoir perdu ses accès.

**Question principale — [Arnaud Bidel] :**

Imaginons que Thomas quitte l'association pendant plusieurs mois. Son accès à SecuTrack est retiré.

Lorsqu'il revient et que vous souhaitez lui confier de nouvelles tâches, comment voulez-vous que son accès à l'application soit rétabli ?

#### Relances éventuelles

- Souhaitez-vous retrouver les informations liées à son ancienne participation lorsque son accès est rétabli ?
- Qui doit pouvoir décider de lui redonner accès ?
- Que doit-il retrouver concernant les tâches qu'il avait réalisées avant son départ ?
- Comment souhaitez-vous procéder s'il utilise toujours la même adresse e-mail ?

Si nécessaire, présenter la contrainte suivante en langage courant :

L'adresse e-mail sert actuellement à identifier un compte. Une personne qui revient avec la même adresse possède donc déjà un compte dans l'application, même si celui-ci est désactivé.

Comment souhaitez-vous que cette situation soit traitée ?

#### Notes internes — maîtrise d'œuvre

Le modèle de données impose l'unicité de l'adresse e-mail, y compris pour les comptes désactivés.

Une création de compte avec une adresse déjà utilisée est donc refusée.

La réactivation du compte existant permettrait de respecter cette contrainte et de préserver la continuité de l'identité historique, mais n'a pas encore été validée par le client.

Aucune fonctionnalité ordinaire de réactivation n'est actuellement spécifiée.

La question ne doit pas laisser entendre qu'un retour dans l'association rétablit automatiquement les anciens droits administratifs ou les anciennes assignations.

Les opérations historiques restent conservées conformément à la politique de conservation applicable.

Les permissions, les modalités de récupération du mot de passe et la traçabilité d'une éventuelle réactivation devront être analysées après l'entretien.

**Sources antérieures :** CR-02/Q27, CR-02/Q30, CR-02/Q31, CR-02/Q33, CR-02/Q54.

---

### Q65 — Périmètre de l'impression des écrans

**Question ouverte concernée :** QO-UI-02-01.

**Exigence concernée :** REQ-019.

**Spécification concernée :** SPEC-UI-02.

**Objectif :** déterminer le périmètre des informations que les administrateurs souhaitent imprimer pour les réunions du bureau et l'assemblée générale.

**Question principale — [Arnaud Bidel] :**

Lorsque vous imprimez la liste des actions pour une réunion du bureau ou une assemblée générale, quelles informations souhaitez-vous retrouver sur papier ?

#### Relances éventuelles

- Souhaitez-vous présenter toutes les actions ou seulement certaines d'entre elles ?
- Si la liste est filtrée pour ne montrer que les actions en retard, que souhaitez-vous retrouver sur le document imprimé ?
- Si la liste est longue et que l'écran ne montre qu'une partie des actions, que souhaitez-vous retrouver sur papier ?
- Concernant le tableau de bord et la liste des actifs, y a-t-il des informations qui doivent impérativement apparaître ou ne pas apparaître sur les impressions ?

#### Notes internes — maîtrise d'œuvre

Le client a confirmé qu'une impression propre de l'écran suffisait pour la première version.

Un mécanisme dédié d'export CSV ou de génération de rapports PDF reste hors périmètre.

La spécification actuelle prévoit l'impression des données de la vue consultée, en respectant les éventuels filtres appliqués.

Dans le cas d'une liste paginée, seule la page consultée est actuellement prévue dans le périmètre de l'impression.

Cette dernière règle est une décision de conception non validée par le client.

La question QO-UI-02-01 a été identifiée après la rédaction initiale de SPEC-UI-02. Elle n'a pas encore été ajoutée à la spécification présente sur main.

Le choix d'une liste paginée ou non paginée relève de la conception de l'interface.

L'entretien doit uniquement déterminer quelles données doivent figurer sur les documents imprimés.

Une éventuelle impression de toutes les actions ne nécessite pas automatiquement la création d'un mécanisme d'export dédié.

**Source antérieure :** CR-02/Q46.

## 5. Travaux relevant de la maîtrise d'œuvre

Les questions suivantes ne sont pas soumises au client pour qu'il choisisse une solution technique ou réglementaire.

Les résultats pourront lui être présentés lorsqu'ils auront été étudiés et justifiés.

### QO-01 — Reprise de la main administrative

**Exigence :** REQ-016.

**Travail à réaliser :**

- étudier un mécanisme de reprise de la main lorsque les deux administrateurs ne peuvent plus intervenir ;
- garantir l'absence de compte administrateur permanent supplémentaire ;
- garantir l'absence d'accès de secours ouvert en temps normal ;
- définir les conditions de déclenchement et de traçabilité ;
- justifier la décision dans un ADR dédié.

**Livrable prévu :** ADR-006 — Reprise de la main administrative.

**Présentation au client :** expliquer le fonctionnement organisationnel de la solution retenue et vérifier qu'il est compatible avec la gouvernance de l'association.

Le choix du mécanisme technique appartient à la maîtrise d'œuvre.

La validation de la priorité fonctionnelle de ce besoin est traitée séparément dans Q57.

### QO-02 — Durée de conservation du journal

**Exigence :** REQ-109.

**Travail à réaliser :**

- identifier les règles applicables à la conservation des données nominatives ;
- analyser les finalités de traçabilité ;
- vérifier si une durée de trois ans est réellement justifiable ;
- déterminer la durée de conservation applicable ;
- définir les modalités de suppression définitive des données.

Le besoin exprimé par le client reste la conservation nominative pendant trois ans si cette durée est justifiable, ou pendant la durée maximale réellement justifiable dans le cas contraire.

Aucun mécanisme intermédiaire d'archivage ou d'anonymisation n'est prévu dans le besoin actuel.

La durée retenue doit résulter d'une analyse justifiée et non d'un simple arbitrage de convenance.

### QO-03 — Obligations d'accessibilité

**Exigence :** REQ-106.

**Travail à réaliser :**

- vérifier le champ d'application des obligations d'accessibilité concernant l'association ;
- déterminer les critères applicables ou pertinents pour SecuTrack ;
- justifier les critères de conception retenus ;
- prévoir les vérifications de lisibilité, d'agrandissement et de compréhension indépendante des couleurs.

Le besoin de lisibilité exprimé par le client reste applicable indépendamment de l'existence d'une obligation réglementaire particulière.

Les résultats de l'étude seront intégrés à la conception des interfaces et expliqués au client.

### Autres travaux de conception et d'exploitation

| Exigence | Travail à réaliser |
|---|---|
| REQ-108 | Définir les sauvegardes quotidiennes, leur rétention et la procédure de restauration testée. |
| REQ-110 | Sélectionner une solution d'hébergement compatible avec la localisation des données exigée. |
| REQ-111 | Comparer les coûts d'exploitation et retenir une solution compatible avec le budget validé par le bureau. |

Ces travaux relèvent de l'étape 5.

Ils ne nécessitent pas de rouvrir les besoins déjà exprimés dans le CR-02.

La confirmation de l'enveloppe financière par le bureau reste néanmoins nécessaire avant tout engagement.

## 6. Tableau de traçabilité de l'entretien

| Question | Question ouverte | Exigences concernées ou liées | Document à actualiser selon la réponse |
|---|---|---|---|
| Q57 | QO-04 | REQ-009, REQ-010, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018 | Cahier des charges et spécifications concernées |
| Q58 | QO-05 | REQ-013 | Cahier des charges, SPEC-AUTH-06, CASE-AUTH-06 |
| Q59 | QO-06 | REQ-111, CT-04 | Cahier des charges et décisions d'exploitation |
| Q60 | QO-ACTION-01-01 | REQ-004, REQ-005, REQ-012 | SPEC-ACTION-01, CASE-ACTION-01, matrice RBAC, maquettes |
| Q61 | QO-ACTION-02-01 | REQ-007, REQ-011 | SPEC-ACTION-02, CASE-ACTION-02, tableau de bord administrateur |
| Q62 | QO-ACTION-03-01 | REQ-005, REQ-006, REQ-018, REQ-102 | SPEC-ACTION-03, CASE-ACTION-03, matrice RBAC, maquettes |
| Q63 | QO-AUTH-04-01 | REQ-009, REQ-103, REQ-104 | SPEC-AUTH-04, CASE-AUTH-04, matrice RBAC, conception de l'authentification |
| Q64 | QO-AUTH-05-01 | REQ-009, REQ-014 | SPEC-AUTH-01, SPEC-AUTH-05, SPEC-AUTH-06, CASE associés, matrice RBAC |
| Q65 | QO-UI-02-01 | REQ-019 | SPEC-UI-02, CASE-UI-02, maquettes PRINT |

Les documents indiqués dans ce tableau sont des documents potentiellement concernés.

Leur modification effective dépendra des réponses obtenues et de l'analyse d'impact.

## 7. Clôture de l'entretien

À la fin de l'échange, reformuler les décisions prises à partir des réponses effectivement obtenues.

La synthèse doit notamment préciser :

- les fonctionnalités indispensables dès janvier ;
- les fonctionnalités pouvant être reportées ;
- l'emplacement retenu pour les historiques de compte ;
- les opérations autorisées au contributeur ;
- les informations d'échéance attendues sur le tableau de bord administrateur ;
- les règles de consultation des commentaires ;
- les modalités souhaitées de remise et de récupération des accès ;
- le traitement du retour d'un ancien bénévole ;
- les données attendues lors d'une impression ;
- l'état de validation du budget.

Demander au client si cette reformulation correspond fidèlement à ses réponses.

La formulation de cette synthèse sera préparée après réception des réponses, afin de ne pas anticiper les décisions du client.

Si une question supplémentaire est nécessaire à la validation de la synthèse, elle sera numérotée à partir de Q66.

Une question non résolue ne doit pas être présentée comme validée dans le compte rendu.

## 8. Livrables attendus après l'entretien

### 8.1. Compte rendu

**Fichier :** docs/compte-rendu-entretien-03.md

**Issue associée :** #10.

Le compte rendu contiendra :

- la date de réalisation de l'entretien ;
- le contexte méthodologique de la simulation ;
- les questions effectivement posées ;
- les réponses effectivement obtenues ;
- les éventuelles questions complémentaires ;
- la synthèse des décisions ;
- les questions restant ouvertes ;
- les actions à réaliser par chaque partie.

Les questions et réponses respecteront la convention de numérotation utilisée dans les comptes rendus précédents.

Les réponses ne devront pas être rédigées ou modifiées pour les faire correspondre artificiellement aux spécifications existantes.

### 8.2. Analyse d'impact

**Issue associée :** #11.

L'analyse d'impact identifiera les conséquences des décisions prises sur :

- le cahier des charges ;
- les priorités fonctionnelles ;
- les règles métier ;
- les spécifications ;
- les cas de test ;
- la matrice RBAC ;
- le modèle de données ;
- les diagrammes UML ;
- les maquettes ;
- les décisions d'architecture ;
- la planification du projet.

Elle distinguera les confirmations de l'existant, les modifications nécessaires et les nouvelles demandes.

La clôture d'une question ouverte nécessitera une réponse explicite et exploitable.

## 9. Références documentaires

- docs/cahier-des-charges.md — version 2.2.
- docs/compte-rendu-entretien-01.md.
- docs/compte-rendu-entretien-02.md.
- specs/action.md.
- specs/auth.md.
- specs/ui.md.
- docs/matrice-rbac.md.
- prisma/schema.prisma.

## 10. Historique du document

| Version | Date | Modification | Auteur |
|---|---|---|---|
| 1.0 | 07/12/2026 | Préparation du guide d'entretien n° 03 | Arnaud BIDEL |
