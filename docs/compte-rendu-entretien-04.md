# Compte rendu d'entretien n° 04 — Demandes d'intervention du bureau

**Projet :** SecuTrack
**Commanditaire de référence :** Association Réunion Nautique Jeunesse
**Interlocuteur :** M. Julien Payet, président de l'association
**Maîtrise d'œuvre :** Arnaud BIDEL
**Date de l'entretien :** 8 décembre 2026
**Statut :** simulation réalisée — synthèse validée (Q75)
**Documents de référence :** cahier des charges v2.3, CR-03, SPEC-ACTION-04 SC-06, SPEC-UI-01, SPEC-UI-02, zoning MOB-05, issue #12 et QO-ACTION-04-01 (PR #36 fusionnée le 8 décembre 2026 à 16 h 10, heure de La Réunion).

> Précision méthodologique : SecuTrack est un projet de formation Concepteur Développeur d'Applications, sans commanditaire réel. Les réponses de M. Payet sont issues d'une simulation avec un assistant IA tenant le rôle d'un profil-type. Elles ne constituent pas les déclarations d'un commanditaire réel.

## 1. Contexte et objectifs

La revue de MOB-05 a identifié une limite du parcours de signalement d'une erreur de clôture : un commentaire partagé est accessible au bureau, mais sa consultation suppose d'ouvrir le détail de la tâche. Aucune exigence existante ne prévoit de signaler au bureau qu'une intervention est attendue. QO-ACTION-04-01 a été proposée pour lever cette ambiguïté avant la conception d'ADM-01 et d'ADM-09.

L'entretien vise à définir le déclenchement, la visibilité, le regroupement, le traitement, la priorité et les échéances des demandes, sans remettre en cause les règles de confidentialité, les transitions de statut ni le périmètre imprimable.

## 2. Déroulement de l'entretien

Les questions Q67 à Q75 poursuivent la numérotation du CR-03. Les réponses ci-dessous reprennent les propos de la simulation sans reformulation de fond ; seules les mentions de fin de tour et les interventions hors rôle sont écartées.

### Q67 — Prise de connaissance des demandes

**[Arnaud Bidel] :**

Bonjour M. Payet,

Lors de notre dernier entretien, vous m'aviez indiqué que lorsqu'un bénévole marque une tâche comme terminée par erreur, il pouvait vous appeler ou laisser un commentaire sur cette tâche.

En préparant les écrans de SecuTrack, je me suis rendu compte que, dans le second cas, vous pourriez ne pas remarquer son commentaire sans consulter directement la tâche concernée.

**Lorsqu'un bénévole laisse un commentaire qui nécessite votre intervention ou celle du trésorier, comment souhaitez-vous en prendre connaissance ?**

**[M. Julien Payet] :**

Ah oui, bonne remarque. Franchement, quand c'est urgent, un bénévole m'appelle. Le commentaire, c'est plutôt quand il ne veut pas déranger, ou le soir. Dans ce cas, si je n'ouvre pas la tâche, je ne le vois pas, vous avez raison.

Par contre, je ne veux pas recevoir de mails. J'en ai déjà trop avec l'association et ils finiraient tous non lus. Je ne veux pas non plus voir passer tous les commentaires : la plupart du temps, c'est « fait, RAS » ou « j'ai changé l'ampoule », et ça ne me concerne pas.

Ce que je voudrais, c'est que quand je me connecte, en général avant les réunions de bureau ou quand je prépare le point de la semaine, je voie tout de suite qu'il y a quelque chose qui m'attend. Un peu comme les retards sur la page d'accueil dont on avait parlé. Et une fois que je l'ai traité, ça ne doit plus m'encombrer.

Pour le trésorier, c'est pareil : il a un compte administrateur, donc ce que je vois, il doit le voir aussi.

### Q68 — Déclenchement explicite

**[Arnaud Bidel] :**

Je comprends. Vous souhaitez donc retrouver, dès votre connexion, les éléments nécessitant une intervention du bureau, sans être sollicité pour les commentaires ordinaires.

Comment souhaitez-vous que SecuTrack distingue un simple commentaire de suivi d'un commentaire qui nécessite votre intervention ?

Préférez-vous que le bénévole puisse signaler explicitement, au moment de rédiger son commentaire, qu'il attend une intervention de votre part ou de celle du trésorier, ou envisagez-vous un autre fonctionnement ?

**[M. Julien Payet] :**

Oui, c'est le bénévole qui sait s'il a besoin de nous, pas le logiciel. Donc une case à cocher au moment d'écrire, quelque chose comme « J'ai besoin du bureau », ça me paraît bien. Par défaut elle doit être décochée, comme la case « réservé au bureau » dont on avait parlé, sinon tout le monde la laissera cochée sans réfléchir.

Il faut que ce soit très simple. Certains bénévoles sont à l'aise avec le téléphone, d'autres beaucoup moins. S'il y a une case, il faut qu'on comprenne tout de suite à quoi elle sert, sans explication.

Je ne me fais pas trop de souci pour les abus. On est une petite équipe, si quelqu'un coche à chaque fois, je lui en parlerai.

Et pour le cas de la tâche marquée terminée par erreur, c'est justement là que je veux le voir en premier. C'est le cas le plus gênant, parce que dans le tableau elle apparaît comme faite alors qu'elle ne l'est pas.

### Q69 — Traitement explicite et partagé

**[Arnaud Bidel] :**

Très bien. Je retiens une case facultative, décochée par défaut, permettant au bénévole de demander explicitement l'intervention du bureau.

Revenons sur le traitement de ces demandes. Imaginons que Thomas signale une erreur de clôture et que le trésorier s'en occupe avant votre prochaine connexion.

Souhaitez-vous que la demande disparaisse automatiquement dès qu'un administrateur consulte le commentaire, ou préférez-vous qu'il indique explicitement « Demande traitée », afin qu'elle disparaisse ensuite du tableau de bord des deux administrateurs ?

**[M. Julien Payet] :**

Surtout pas qu'elle disparaisse juste parce qu'on l'a ouverte. Il m'arrive de lire quelque chose en vitesse sur mon téléphone en me disant « je verrai ça ce soir ». Si ça disparaît à ce moment-là, je l'oublie, et le trésorier aussi, puisqu'il pensera que je m'en occupe.

Donc oui, il faut que celui qui règle le problème dise clairement « c'est traité ». Ensuite ça disparaît pour nous deux.

Par contre, j'aimerais savoir qui s'en est occupé et quand. Pas pour surveiller le trésorier, mais pour ne pas rappeler Thomas une deuxième fois pour la même chose. Pas besoin que ce soit affiché en gros, juste que je puisse le retrouver en regardant la tâche.

Thomas, lui, n'a pas besoin d'un message particulier. S'il voit sa tâche revenir « à faire » ou si le trésorier l'appelle, il aura compris.

### Q70 — Regroupement et relances

**[Arnaud Bidel] :**

Très bien. La demande restera donc visible pour les deux administrateurs jusqu'à ce que l'un d'eux la marque explicitement comme traitée. Son identité et la date du traitement seront conservées dans le détail de la tâche.

Imaginons maintenant que Thomas demande votre intervention sur une tâche, puis ajoute un deuxième commentaire en sollicitant de nouveau le bureau avant que vous ayez traité sa première demande.

Souhaitez-vous retrouver deux demandes distinctes sur votre tableau de bord, ou une seule demande par tâche, regroupant les commentaires qui nécessitent votre intervention ?

**[M. Julien Payet] :**

Une seule ligne par tâche, c'est plus clair. Si Thomas écrit deux fois pour la même chose, ça reste le même problème. Je ne veux pas avoir l'impression qu'il y a deux soucis alors qu'il n'y en a qu'un.

Par contre, quand j'ouvre la tâche, je veux bien voir tous ses messages, dans l'ordre, pour comprendre ce qui s'est passé. Et si possible, sur le tableau de bord, voir qu'il y en a plusieurs. Quand quelqu'un relance, c'est souvent que ça commence à presser.

Et quand je marque « traité », c'est pour toute la tâche, je ne vais pas valider chaque commentaire un par un. Si Thomas réécrit ensuite pour un nouveau problème, là il faut que ça réapparaisse.

### Q71 — Priorité des tâches terminées

**[Arnaud Bidel] :**

Je retiens donc une seule demande d'intervention par tâche, avec le nombre de sollicitations en attente. Le traitement concerne l'ensemble des sollicitations en cours, et toute nouvelle demande après traitement fait réapparaître la tâche sur le tableau de bord.

Vous m'avez également indiqué que les erreurs de clôture devaient être prioritaires.

Souhaitez-vous que toutes les demandes concernant des tâches terminées apparaissent en premier, quel que soit le motif du commentaire, ou souhaitez-vous distinguer spécifiquement les erreurs de clôture des autres demandes d'intervention ?

**[M. Julien Payet] :**

Je ne veux pas qu'on demande au bénévole de choisir un motif. On vient de dire qu'il faut que ce soit simple : une case, c'est bien, une liste de motifs, il ne saura pas quoi choisir.

Et en pratique, si quelqu'un nous appelle sur une tâche déjà terminée, c'est presque toujours qu'il y a un problème avec cette clôture. Soit elle n'est pas vraiment finie, soit c'est revenu, par exemple une porte qui se bloque à nouveau. Dans les deux cas, je dois regarder vite.

Donc oui, mettez en premier les demandes sur des tâches terminées, sans chercher à savoir pourquoi. Je lirai le commentaire, c'est là que je comprendrai ce qui se passe.

### Q72 — Position sur le tableau de bord

**[Arnaud Bidel] :**

Très bien. Nous conserverons une seule case « J'ai besoin du bureau », décochée par défaut, sans demander au bénévole de choisir un motif. Les demandes concernant les tâches terminées seront présentées en priorité parmi les demandes d'intervention.

Sur votre tableau de bord, nous avions déjà prévu le feu tricolore des risques, les actions en retard et les échéances proches.

**À quel endroit souhaitez-vous retrouver les demandes d'intervention du bureau : avant les actions en retard, juste après celles-ci ou dans une zone distincte du tableau de bord ?**

**[M. Julien Payet] :**

La disposition exacte, c'est votre métier, je vous fais confiance. Mais pour moi, c'est la première chose à voir en arrivant, avant les retards.

Un retard, je le connais souvent déjà, on en parle en réunion. Une demande d'intervention, c'est quelqu'un qui attend une réponse de notre part, et je ne suis peut-être pas au courant. Je préfère que ce soit bien séparé des retards, pour ne pas mélanger les deux.

Cela dit, la plupart du temps il n'y en aura aucune. Dans ce cas, je ne veux pas d'un grand cadre vide en haut de la page qui pousse le reste vers le bas. Une petite mention « aucune demande en attente », ça suffit.

### Q73 — Impression

**[Arnaud Bidel] :**

Je retiens que les demandes d'intervention doivent apparaître en priorité sur le tableau de bord, dans une section distincte des retards, avec une présentation compacte lorsqu'aucune demande n'est en attente.

Concernant les impressions destinées aux réunions du bureau et à l'assemblée générale, nous avions convenu qu'aucun commentaire ne devait être imprimé.

**Souhaitez-vous que le nombre de demandes d'intervention en attente figure dans le résumé imprimé du tableau de bord, ou préférez-vous que ces demandes restent exclusivement consultables à l'écran ?**

**[M. Julien Payet] :**

Non, rien sur le papier, même pas le nombre. Ces demandes, c'est notre cuisine interne, et c'est souvent réglé dans la journée. La feuille du tableau de bord, je la distribue en réunion de bureau et parfois à l'assemblée générale. Si quelqu'un lit « 2 demandes en attente », on va me demander lesquelles, qui les a faites, pourquoi elles ne sont pas réglées… et on perd vingt minutes là-dessus.

Ce que je veux sur papier, c'est ce qu'on avait dit : le feu tricolore et les retards. Les demandes, je les règle à l'écran, avant la réunion. Et si une demande révèle un vrai problème, la tâche aura été rouverte et elle apparaîtra normalement dans les chiffres.

### Q74 — Versions de livraison

**[Arnaud Bidel] :**

Très bien. Les demandes d'intervention resteront exclusivement consultables à l'écran. Ni leur contenu ni leur nombre ne figureront dans les impressions.

Il reste à déterminer la priorité de cette nouvelle fonctionnalité dans notre calendrier de livraison.

**Souhaitez-vous que les demandes d'intervention soient opérationnelles dès la première mise en service de janvier 2027, ou accepteriez-vous qu'elles soient intégrées à la version prévue avant l'assemblée générale de fin juin ?**

**[M. Julien Payet] :**

J'aimerais l'avoir dès janvier. C'est au début que les bénévoles vont se tromper, le temps de prendre l'outil en main. Et dès janvier, ils pourront marquer leurs tâches terminées et laisser des commentaires. Si on ouvre cette porte-là sans que je voie leurs demandes, ça va créer exactement le problème dont on parle.

Cela dit, je ne veux pas mettre la mise en service de janvier en danger pour ça. Si vous me dites que c'est trop juste, le minimum pour janvier, c'est : la case « J'ai besoin du bureau », les tâches concernées en haut de mon tableau de bord, et le bouton « traité » pour les faire disparaître.

Le reste peut attendre juin : le nombre de relances, et l'affichage de qui a traité et quand. Mais je voudrais que l'information soit quand même enregistrée dès le départ, comme pour la dernière connexion, pour ne rien perdre en attendant.

Vous me direz ce qui est faisable.

### Q75 — Validation de la synthèse

**[Arnaud Bidel] :**

Très bien, je retiens cette distinction entre les fonctionnalités indispensables dès janvier et les améliorations qui pourront attendre juin.

Avant de terminer notre entretien, je souhaite vous soumettre une synthèse de nos décisions.

**Pour janvier 2027 — Première mise en service :**

- Une case « J'ai besoin du bureau », décochée par défaut, lors de la rédaction d'un commentaire par un bénévole.
- Une section dédiée aux demandes d'intervention, placée avant les retards sur le tableau de bord des deux administrateurs.
- Une seule ligne par tâche, même si plusieurs commentaires sollicitent le bureau.
- Une priorité accordée aux demandes concernant les tâches terminées.
- Une mention compacte « Aucune demande en attente » lorsque la section est vide.
- Une commande « Marquer comme traitée », dont l'effet s'applique aux deux administrateurs.
- La réapparition de la tâche sur le tableau de bord en cas de nouvelle sollicitation après traitement.
- L'enregistrement des sollicitations, ainsi que de l'identité de l'administrateur ayant traité la demande et de la date du traitement.

**Améliorations souhaitées dès janvier, mais reportables à juin 2027 si nécessaire :**

- L'affichage du nombre de sollicitations en attente par tâche.
- La consultation de l'identité de l'administrateur ayant traité la demande et de la date du traitement.

**Les restrictions suivantes restent applicables :** aucun e-mail automatique, aucune réouverture automatique des tâches, aucune notification particulière au contributeur après traitement et aucune information relative aux demandes d'intervention dans les impressions, y compris leur nombre.

Nous étudierons la faisabilité de l'ensemble pour janvier, sans compromettre la date de mise en service.

**Confirmez-vous que cette synthèse correspond bien à vos attentes ?**

**[M. Julien Payet] :**

Oui, c'est bien ça, je vous confirme la synthèse. J'ajoute trois petites précisions pour que ce soit noté noir sur blanc.

1. Une demande ne doit pas disparaître simplement parce qu'on a ouvert la tâche. Seul « Marquer comme traitée » la fait disparaître.
2. Quand j'ouvre la tâche, je veux voir tous les commentaires du bénévole, dans l'ordre.
3. Vous écrivez « les deux administrateurs ». Aujourd'hui c'est le trésorier et moi, mais si un jour le secrétaire a aussi un compte administrateur, il doit voir la même chose que nous. La règle, c'est tous les administrateurs.

Pour le reste, je vous laisse étudier ce qui est faisable pour janvier. Merci, c'était utile.

## 3. Synthèse des décisions validées

| Source | Décision |
|---|---|
| CR-04/Q67 | Sollicitations visibles dans l'application à la connexion, sans e-mail ni remontée systématique des commentaires ordinaires. |
| CR-04/Q68 | Case « J'ai besoin du bureau » décochée par défaut ; décision explicite du bénévole. |
| CR-04/Q69 | Traitement explicite partagé entre administrateurs ; auteur et date conservés ; pas de message particulier au contributeur. |
| CR-04/Q70 | Une ligne par tâche ; commentaires chronologiques ; traitement groupé et réapparition après nouvelle sollicitation. |
| CR-04/Q71 | Tâches actuellement terminées prioritaires, sans sélection de motif. |
| CR-04/Q72 | Section prioritaire distincte des retards ; état vide compact. |
| CR-04/Q73 | Aucune information sur les demandes dans les impressions, même agrégée. |
| CR-04/Q74 | Socle et collecte dès janvier ; affichage du nombre et de l'auteur/date du traitement reportable à juin. |
| CR-04/Q75 | Synthèse confirmée ; lecture sans effet de traitement ; tous les administrateurs disposent des mêmes droits. |

## 4. Priorités et questions

Le socle est exigé en V1 (janvier 2027). Les deux améliorations d'affichage sont souhaitées en V1 mais reportables avant l'assemblée générale de fin juin 2027 ; leurs données sont conservées dès V1. L'étude de faisabilité relève de la maîtrise d'œuvre.

QO-ACTION-04-01 est tranchée sur le plan fonctionnel (CR-04/Q67-Q75). Les modalités de persistance, de concurrence, de journalisation et de recette ne sont pas décidées par cet entretien.

La mention éventuelle du secrétaire à Q75 ne vaut pas modification de R-02 ou REQ-010. La règle d'égalité des administrateurs est confirmée ; une extension future de leur nombre requiert un arbitrage distinct.

Les questions QO-01 à QO-03 préexistantes ne sont pas arbitrées ici.

## 5. Actions à réaliser

| Action | Responsable |
|---|---|
| Actualiser le cahier des charges (v2.4) et formaliser l'analyse d'impact. | Maîtrise d'œuvre |
| Actualiser les specs ACTION et UI, la matrice RBAC et les cas de test. | Maîtrise d'œuvre |
| Réviser MOB-05 et prévoir les variantes administratives ADM-01 et ADM-09. | Maîtrise d'œuvre (#12, #13) |
| Étudier la persistance, la cohérence des écritures et les cas concurrents. | Maîtrise d'œuvre (#21, #24) |
| Actualiser le planning et le plan de tests, mesurer la faisabilité V1. | Maîtrise d'œuvre (#29, #34) |

La validation porte sur la synthèse de l'entretien simulé, et non sur une version v2.4 déjà relue ou un développement déjà réalisé.
