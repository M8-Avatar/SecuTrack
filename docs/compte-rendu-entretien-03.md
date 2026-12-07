# Compte rendu d'entretien n° 03 — Validation fonctionnelle finale

**Projet :** SecuTrack
**Commanditaire de référence :** Association Réunion Nautique Jeunesse
**Interlocuteur :** M. Julien Payet, président de l'association
**Maîtrise d'œuvre :** Arnaud BIDEL
**Date de l'entretien :** 7 décembre 2026
**Statut :** entretien réalisé — synthèse validée
**Documents de référence :** cahier des charges v2.2, CR-01, CR-02, guide d'entretien n° 03 et spécifications fonctionnelles des domaines ASSET, RISK, ACTION, AUTH et UI.

> Précision méthodologique : SecuTrack est un projet réalisé dans le cadre de la formation Concepteur Développeur d'Applications, sans commanditaire réel. L'entretien est réalisé avec un assistant IA tenant le rôle d'un profil-type représentatif du public cible. Les réponses consignées dans ce document sont issues de cette simulation. Elles ne constituent pas les déclarations d'un commanditaire réel.

## 1. Contexte et objectifs

À la suite des deux premiers entretiens, le cahier des charges a été actualisé en version 2.2 et les spécifications fonctionnelles ont été rédigées.

Plusieurs questions restaient ouvertes concernant les priorités de réalisation, les interactions des contributeurs, les informations affichées aux administrateurs et la gestion des comptes.

Ce troisième entretien a pour objectif de lever ces ambiguïtés avant la finalisation des maquettes et le lancement de la conception technique.

Les objectifs sont les suivants :

- confirmer les priorités fonctionnelles au regard de l'échéance de janvier 2027 ;
- préciser les interactions autorisées aux contributeurs ;
- confirmer les informations attendues sur les interfaces administratives ;
- clarifier les modalités de gestion des comptes utilisateurs ;
- préciser le périmètre de l'impression des écrans ;
- vérifier l'avancement de la validation du budget par le bureau.

Les questions QO-01, QO-02 et QO-03, qui concernent respectivement la reprise de la main administrative, la durée de conservation des données et les obligations d'accessibilité, relèvent des études de la maîtrise d'œuvre.

Le présent entretien ne vise pas à déterminer leurs solutions techniques ou réglementaires.

## 2. Déroulement de l'entretien

L'entretien suit le guide `docs/guide-entretien-03.md`.

Les questions sont numérotées de Q57 à Q66, dans la continuité du CR-02.

Les relances sont rattachées au numéro de leur question principale. Elles permettent de préciser les réponses sans introduire de nouveaux identifiants de question.

Les réponses de M. Payet sont retranscrites telles qu'elles ont été formulées pendant la simulation, sans correction de fond ni reformulation.

### Introduction

**[Arnaud Bidel] :**

Bonjour M. Payet,

Lors de notre dernier entretien, nous avons précisé le fonctionnement de SecuTrack, notamment les accès des bénévoles, les échéances des tâches, la gestion des départs et l'utilisation sur téléphone.

J'ai depuis repris le cahier des charges et détaillé le fonctionnement des différentes parties de l'application.

Avant de poursuivre la conception des écrans et de commencer le développement, j'aimerais revenir avec vous sur quelques situations concrètes qui n'ont pas encore été complètement définies.

## 3. Questions et réponses

### Q57 — Priorités de la première version

**Question ouverte concernée :** QO-04.

**Exigences concernées :** REQ-009, REQ-010, REQ-013, REQ-014, REQ-015, REQ-016, REQ-017, REQ-018.

**Q57 — [Arnaud Bidel] :**

Pour que nous puissions tenir l'échéance de janvier, j'aimerais vérifier avec vous les priorités de la première version.

Parmi les fonctionnalités suivantes, lesquelles doivent absolument être disponibles dès la mise en service, et lesquelles pourraient attendre une prochaine version ?

1. Créer les comptes des utilisateurs et modifier leurs droits, en gardant une trace de ces opérations.
2. Limiter à deux le nombre de personnes disposant de tous les droits.
3. Retrouver qui a modifié les droits d'un utilisateur ou désactivé son compte, et à quelle date.
4. Retirer les accès des personnes qui quittent le bureau ou l'association, sans perdre leur historique.
5. Confier à un autre bénévole les tâches d'une personne qui quitte l'association, en conservant la trace de l'ancien responsable.
6. Permettre au nouveau bureau de reprendre la main si les deux administrateurs quittent leurs fonctions en même temps.
7. Voir la date à laquelle chaque bénévole s'est connecté pour la dernière fois.
8. Permettre à un bénévole de consulter l'historique autorisé de ses propres tâches.

**[M. Payet]** : Bonjour Arnaud. Je reprends votre liste dans l'ordre, ça ira plus vite.

Le 1, évidemment. Sans comptes, personne n'entre, donc il n'y a pas de logiciel.

Le 2 aussi. Je vous l'ai dit deux fois déjà : deux, pas plus. Je ne veux pas commencer en janvier avec une règle qu'on mettra « plus tard ».

Le 3, je fais une différence. Que ce soit *noté* dès le premier jour, oui, c'est indispensable : si le trésorier retire les droits de quelqu'un en février, je veux pouvoir le retrouver dans un an. Par contre, l'endroit où on le relit, s'il n'est pas parfait en janvier, ce n'est pas grave. Ce qui compte, c'est que rien ne se perde entre-temps.

Le 4, indispensable. Des bénévoles qui partent, on en a tout le temps.

Le 5 va avec le 4. Si je retire l'accès de quelqu'un et que ses tâches restent à son nom sans que je puisse les donner à un autre, j'ai un problème. Donc les deux ensemble.

Le 6… Le bureau ne change qu'à l'assemblée générale, et la prochaine est fin juin. Entre janvier et juin, on ne partira pas tous les deux. Donc pour janvier, ça peut attendre. Mais il faut que ce soit prêt avant l'assemblée, je ne veux pas découvrir le problème le soir de l'élection.

Le 7, ça peut attendre. Ça m'intéresse, mais je ne suis pas pressé.

Le 8, pareil. Je vous avais dit que ça ne me dérangeait pas qu'il voie son historique, pas que j'en avais besoin. Thomas, lui, il veut voir ses tâches et cocher. Le reste viendra après.

**Q57 — relance — [Arnaud Bidel] :**

Merci pour ces précisions, M. Payet.

Concernant le point 3, je comprends que l'enregistrement des changements de droits et des désactivations doit impérativement fonctionner dès janvier.

Souhaitez-vous également pouvoir consulter ces informations dès janvier, même avec une présentation très simple, ou leur consultation peut-elle être entièrement reportée à une version ultérieure, à condition que toutes les opérations soient enregistrées dès le premier jour ?

**[M. Payet]** : Non, pas entièrement. Si c'est enregistré mais que personne ne peut le lire, à quoi ça me sert ? Le jour où un ancien bénévole vient me dire « on m'a retiré mon accès sans raison », je dois pouvoir regarder tout de suite qui l'a fait et quand. Je ne vais pas attendre la version suivante, et je ne vais pas vous appeler pour que vous alliez le chercher dans la machine.

Donc dès janvier, il me faut de quoi le lire. Quelque chose de tout simple me suffit : une liste avec la date, qui a fait quoi, sur qui. Pas besoin de couleurs ni de recherche. Le joli, ça peut venir après.

---

### Q58 — Consultation de l'historique des comptes

**Question ouverte concernée :** QO-05.

**Exigence concernée :** REQ-013.

**Spécification concernée :** SPEC-AUTH-06.

**Q58 — [Arnaud Bidel] :**

Imaginons que vous souhaitiez retrouver qui a retiré les droits d'un ancien membre du bureau, ou qui a désactivé le compte d'un bénévole.

À quel endroit de l'application vous attendriez-vous à retrouver ces informations ?

**[M. Payet]** : Là où je gère les comptes, logiquement. Si c'est Pierre qui se plaint, je vais chercher Pierre dans la liste des utilisateurs, je clique sur son nom, et sur sa page je vois ce qui lui est arrivé : quand son compte a été créé, quand on a changé ses droits, quand on l'a désactivé, et par qui. Je n'irais pas chercher ça ailleurs.

Il y a un seul cas où je me poserais la question : après l'assemblée générale, quand le nouveau bureau voudra savoir qui a eu quels droits pendant l'année. Mais ça n'arrive qu'une fois par an, et on peut toujours ouvrir les fiches une par une. On n'a pas trente comptes.

---

### Q59 — Validation du budget par le bureau

**Question ouverte concernée :** QO-06.

**Contrainte concernée :** CT-04.

**Exigence liée :** REQ-111.

**Q59 — [Arnaud Bidel] :**

Lors de notre dernier entretien, vous m'aviez indiqué qu'un budget de dix à quinze euros par mois au maximum devait être soumis au bureau.

Où en êtes-vous aujourd'hui concernant cette validation ?

**[M. Payet]** : C'est fait. Le bureau s'est réuni fin novembre et a voté. Mais pas exactement ce que je vous avais dit : le plafond, c'est douze euros par mois, tout compris. Le trésorier a fait ses comptes et n'a pas voulu monter à quinze.

Il y a deux conditions. D'abord, avant de souscrire quoi que ce soit, vous me montrez l'offre précise, avec le prix et ce qu'il y a dedans, et c'est le trésorier qui paie, pas vous. Ensuite, pas d'engagement sur plusieurs années : si dans un an on arrête, on arrête. Si votre solution coûte moins, tant mieux, personne ne se plaindra.

---

### Q60 — Actions autorisées au contributeur

**Question ouverte concernée :** QO-ACTION-01-01.

**Exigences concernées :** REQ-004, REQ-005, REQ-012.

**Spécification concernée :** SPEC-ACTION-01.

**Q60 — [Arnaud Bidel] :**

Merci, je note le plafond de douze euros par mois, tous frais compris, ainsi que les deux conditions fixées par le bureau.

Revenons maintenant au fonctionnement des tâches.

Lorsqu'une tâche est confiée à Thomas, comment souhaitez-vous qu'il puisse indiquer l'avancement de son travail dans SecuTrack ?

**[M. Payet]** : Comme je vous l'ai dit : il coche quand c'est fait, et il peut laisser un petit mot.

Cela dit, maintenant que vous me posez la question… Certaines tâches prennent du temps. Faire les sauvegardes du PC de l'accueil, c'est dix minutes. Mais changer tous les mots de passe des comptes du club, il va le faire en plusieurs fois, sur deux ou trois semaines. Pendant ce temps-là, si je regarde, je vois « pas fait », et je ne sais pas s'il a commencé ou s'il a oublié. Alors je l'appelle. Si lui pouvait mettre « j'ai commencé », ça m'éviterait un coup de téléphone.

Mais il ne faut pas que ça devienne compliqué pour lui. Deux boutons, pas dix.

**Q60 — relance — [Arnaud Bidel] :**

Très bien, je retiens la possibilité d'indiquer qu'une tâche est « En cours », tout en conservant une interface simple.

Si Thomas marque une tâche comme faite par erreur, souhaitez-vous qu'il puisse revenir lui-même sur cette décision, ou préférez-vous que seul le trésorier ou vous puissiez rouvrir la tâche ?

**[M. Payet]** : Non, c'est le trésorier ou moi. Quand une tâche est marquée faite, je la considère comme faite. Si je l'ai montrée au bureau comme terminée et qu'elle se rouvre toute seule le lendemain sans que je le sache, ça ne va pas.

S'il s'est trompé, il me le dit. Un coup de fil, ou un mot sur la tâche si c'est possible, et je la rouvre. Ça n'arrivera pas souvent. Et si ça arrive, je préfère être au courant.

**Q60 — relance — [Arnaud Bidel] :**

Et si Thomas a marqué une tâche « En cours », mais qu'il doit finalement interrompre son travail, souhaitez-vous qu'il puisse la remettre lui-même « À faire », ou cette modification doit-elle également être réservée aux administrateurs ?

**[M. Payet]** : Là, oui, il peut le faire lui-même. Ce n'est pas pareil que pour une tâche faite. Si elle repasse à « à faire », rien n'est perdu, et ça me dit la vérité : il a commencé, il a dû s'arrêter. Je préfère ça à une tâche qui reste « en cours » pendant deux mois alors que plus personne n'y touche.

S'il laisse un mot pour dire pourquoi, par exemple « il me manque le mot de passe de la box », c'est encore mieux. Mais je ne veux pas l'y obliger : sinon il ne touchera plus à rien.

---

### Q61 — Échéances sur le tableau de bord administrateur

**Question ouverte concernée :** QO-ACTION-02-01.

**Exigences concernées :** REQ-007, REQ-011.

**Spécification concernée :** SPEC-ACTION-02.

**Q61 — [Arnaud Bidel] :**

Très bien, je retiens ces règles. Le commentaire restera facultatif et la réouverture d'une tâche terminée sera réservée aux administrateurs.

Lorsque vous ou le trésorier ouvrez SecuTrack, quelles informations concernant les dates d'échéance des tâches souhaitez-vous retrouver sur votre tableau de bord ?

**[M. Payet]** : D'abord ce qui est en retard, en premier, qu'on ne puisse pas le rater. Ça, je vous l'avais déjà dit.

Ensuite ce qui arrive dans la semaine, comme je vous l'avais dit aussi : je veux le voir de mon côté, pas seulement Thomas. Si une tâche tombe vendredi et que personne n'y a touché, je préfère le savoir lundi.

« Aujourd'hui » à part, je n'en ai pas besoin. Thomas oui, parce que c'est lui qui doit le faire dans la journée. Moi, si c'est dans la semaine, je le vois. Que ce soit marqué d'une façon ou d'une autre, pourquoi pas, mais je n'ai pas besoin d'une rubrique en plus.

Et pour chaque tâche, je veux le nom de la personne à côté. C'est ça qui m'intéresse : savoir qui appeler. Ce qui est prévu dans un mois, pas besoin de l'avoir sous le nez en arrivant. Je le trouverai dans la liste des actions.

**Q61 — relance — [Arnaud Bidel] :**

Quand vous parlez des tâches de la semaine, souhaitez-vous voir celles dont l'échéance tombe avant la fin de la semaine en cours, ou toutes celles qui arrivent à échéance dans les sept prochains jours, aujourd'hui compris ?

**[M. Payet]** : Les sept prochains jours. Si je me connecte un vendredi et qu'on s'arrête à la fin de la semaine, je ne vois presque rien, alors qu'une tâche prévue mardi, il faut peut-être que j'appelle quelqu'un dès maintenant. Sept jours, aujourd'hui compris, comme pour Thomas. Comme ça, on voit la même chose tous les deux, et je ne me demande pas pourquoi il a une tâche que je n'ai pas.

**Q61 — relance — [Arnaud Bidel] :**

Juste une précision pour que les deux affichages restent cohérents : si vous vous connectez le lundi 7 décembre, souhaitez-vous voir les tâches prévues jusqu'au lundi 14 décembre inclus, comme Thomas lorsqu'on regroupe ses rubriques « Aujourd'hui » et « Cette semaine » ?

**[M. Payet]** : Du lundi 7 au lundi 14… ça fait huit jours, si je compte bien, pas sept. Mais ça ne me gêne pas, au contraire : le lundi, je vois aussi le lundi suivant, c'est pratique. L'essentiel, c'est que ce soit exactement la même chose que Thomas. Si chez lui ça va jusqu'au 14, chez moi aussi. Je ne veux pas qu'on ait deux règles différentes et qu'on se dispute pour un jour.

---

### Q62 — Visibilité des commentaires après réassignation

**Question ouverte concernée :** QO-ACTION-03-01.

**Exigences concernées :** REQ-005, REQ-006, REQ-018, REQ-102.

**Spécification concernée :** SPEC-ACTION-03.

**Q62 — [Arnaud Bidel] :**

Très bien, nous conserverons donc les mêmes bornes d'échéance pour les administrateurs et les contributeurs, avec une présentation adaptée à chacun.

Abordons maintenant l'historique des tâches.

Imaginons que Thomas ait commencé une tâche et laissé plusieurs commentaires avant que vous décidiez de la réassigner à Marc.

Quand la tâche passe de Thomas à Marc, que doit voir Marc des commentaires laissés avant lui ?

**[M. Payet]** : Tout ce que Thomas a écrit, évidemment. C'est même pour ça qu'on laisse des mots. Si Thomas a noté « j'ai changé les mots de passe de la messagerie et du site, il reste celui de la box », Marc doit le lire. Sinon il recommence tout depuis le début, ou pire, il croit que rien n'a été fait.

Et Thomas n'écrit pas de secrets, il écrit ce qu'il a fait. Ce n'est pas la liste des points faibles du club, c'est le suivi de la tâche. Donc Marc reprend la tâche avec tout son historique, comme si on lui passait le dossier.

**Q62 — relance — [Arnaud Bidel] :**

Et concernant les commentaires que vous ou le trésorier laissez sur une tâche, souhaitez-vous qu'ils soient également visibles par le bénévole qui en est responsable, ou souhaitez-vous pouvoir réserver certains commentaires aux administrateurs uniquement ?

**[M. Payet]** : En général, quand j'écris sur une tâche, c'est pour celui qui la fait : « attention, le mot de passe est chez le trésorier », ou « commence par le PC de l'accueil ». Ça, il doit le voir, sinon ça ne sert à rien.

Mais il m'arrive d'écrire des choses qui ne le regardent pas. Pourquoi on fait cette tâche, par exemple : « le PC de l'accueil n'a plus de mises à jour depuis un an, n'importe qui pourrait… ». Ça, c'est exactement le genre de chose que je ne veux pas voir circuler. Ou alors une remarque entre le trésorier et moi, du genre « Thomas traîne, à surveiller ». Ce n'est pas méchant, mais il n'a pas à le lire.

Donc, en temps normal, visible par le bénévole. Et quand j'écris, une petite case à cocher, « réservé au bureau » ou quelque chose comme ça, pour les fois où ça ne le regarde pas. C'est moi qui décide au moment où j'écris.

**Q62 — relance — [Arnaud Bidel] :**

Vous m'avez indiqué en début d'entretien que la consultation de l'historique complet par les bénévoles pouvait attendre une prochaine version.

En revanche, souhaitez-vous que le bénévole puisse consulter les commentaires laissés par ses prédécesseurs ainsi que ceux que vous lui rendez visibles dès janvier, même si le reste de l'historique n'est pas encore accessible ?

**[M. Payet]** : Oui, dès janvier. Pour moi, les mots laissés sur une tâche, ce n'est pas de « l'historique », ça fait partie de la tâche. Quand je vous ai dit que ça pouvait attendre, je pensais à la liste du genre « créée par Julien le 3, confiée à Thomas le 5, passée en cours le 10 ». Ça, Thomas peut s'en passer en janvier.

Mais si Marc reprend une tâche sans voir ce que Thomas a écrit, la réassignation ne sert à rien. Et mes consignes, il doit les lire aussi.

Du coup, la petite case « réservé au bureau » doit être là dès janvier également. Sinon, soit je n'écris plus rien par prudence, soit j'écris quelque chose que le bénévole n'aurait pas dû lire. Les deux vont ensemble.

---

### Q63 — Remise et récupération des accès utilisateurs

**Question ouverte concernée :** QO-AUTH-04-01.

**Exigences liées :** REQ-009, REQ-103, REQ-104.

**Spécification concernée :** SPEC-AUTH-04.

**Contraintes concernées :** CT-03, CT-10.

**Q63 — [Arnaud Bidel] :**

Je comprends la distinction. Les commentaires nécessaires au suivi et à la transmission des tâches seront disponibles dès janvier, avec la possibilité pour les administrateurs de réserver certains commentaires au bureau. La consultation de l'historique détaillé des opérations par les contributeurs pourra attendre.

Passons maintenant à la gestion des accès.

Lorsque vous créez un compte pour un nouveau bénévole, comment souhaitez-vous lui remettre les informations nécessaires pour qu'il puisse se connecter ?

Et si ce bénévole oublie ensuite son mot de passe, comment souhaitez-vous que cela se passe ?

**[M. Payet]** : La plupart du temps, je le vois au local. Je crée son compte sur l'ordinateur, je lui dis « ton identifiant, c'est ton e-mail, et voilà ton mot de passe », et il se connecte devant moi. Comme ça je vois que ça marche. La première fois, il le change pour en mettre un à lui, comme sur tous les sites.

S'il n'est pas là, je lui envoie par SMS ou sur WhatsApp, comme le reste. On a un groupe WhatsApp du club, mais ça, je l'enverrais en message privé, quand même.

S'il oublie son mot de passe, il m'appelle ou il appelle le trésorier, et on lui en refait un. Pareil : de vive voix ou par message. On n'a pas de secrétariat, il n'y a pas d'autre moyen.

Je me doute que vous allez me dire que WhatsApp, ce n'est pas l'idéal. Si vous avez plus simple et plus sûr, je vous écoute, mais ça doit rester faisable par moi ou par le trésorier, sans vous appeler.

**Q63 — relance — [Arnaud Bidel] :**

Je retiens que vous et le trésorier devez pouvoir gérer ces situations de manière autonome.

Lorsqu'un bénévole vous contacte à distance parce qu'il a oublié son mot de passe, comment vous assurez-vous que c'est bien lui qui demande le rétablissement de son accès ?

**[M. Payet]** : Je les connais tous. On est une quinzaine de bénévoles, je reconnais leur voix au téléphone. S'il m'appelle, c'est lui.

Par message, c'est vrai que je n'y avais pas pensé… Si je reçois « c'est Thomas, j'ai perdu mon mot de passe » d'un numéro que je ne connais pas, je ne réponds pas avec un mot de passe, quand même. Je rappelle Thomas sur le numéro que j'ai dans mon téléphone. Mais si le message vient de son numéro habituel, honnêtement, je ne me poserais pas la question.

Si on lui a volé son téléphone, là, je ne vois pas comment je le saurais. C'est plutôt votre domaine. Ce que je vous demande, c'est que le mot de passe que je lui envoie ne serve pas à n'importe qui pendant des semaines s'il tombe entre de mauvaises mains.

---

### Q64 — Retour d'un ancien bénévole

**Question ouverte concernée :** QO-AUTH-05-01.

**Exigences liées :** REQ-009, REQ-014.

**Spécification concernée :** SPEC-AUTH-05.

**Q64 — [Arnaud Bidel] :**

Je retiens que l'accès provisoire devra avoir une durée de validité limitée. Les mesures de sécurité adaptées seront définies lors de la conception technique.

Imaginons maintenant que Thomas quitte l'association pendant plusieurs mois. Son accès à SecuTrack est retiré.

Lorsqu'il revient et que vous souhaitez lui confier de nouvelles tâches, comment voulez-vous que son accès à l'application soit rétabli ?

**[M. Payet]** : On rallume son ancien compte, tout simplement. C'est le même Thomas. Je ne veux pas deux Thomas dans la liste, un ancien et un nouveau, avec ses tâches d'avant d'un côté et celles d'après de l'autre. Quand je regarde ce qu'il a fait pour le club, je veux tout voir au même endroit.

Mais il repart comme un simple bénévole, même s'il était au bureau avant. Ses anciens droits ne reviennent pas tout seuls. S'il est réélu un jour, on lui redonnera, mais ça se décide à l'assemblée, pas dans le logiciel.

Ses anciennes tâches, on les a données à d'autres quand il est parti : elles restent chez eux. On ne va pas tout lui rendre. Il recommence avec ce qu'on lui confie à partir de son retour.

Et pour le mot de passe, comme pour un nouveau : je lui en donne un provisoire et il le change. L'ancien ne doit plus marcher, ça fait des mois.

Pour décider, comme pour le reste : c'est le trésorier ou moi.

---

### Q65 — Périmètre de l'impression des écrans

**Question ouverte concernée :** QO-UI-02-01.

**Exigence concernée :** REQ-019.

**Spécification concernée :** SPEC-UI-02.

**Q65 — [Arnaud Bidel] :**

Très bien. Je retiens la réactivation du compte existant, avec des droits de simple contributeur, un nouveau mot de passe provisoire et la conservation de son historique, sans récupération automatique de ses anciennes tâches.

Pour terminer, revenons sur les impressions dont vous aviez exprimé le besoin lors de notre précédent entretien.

Lorsque vous imprimez la liste des actions pour une réunion du bureau ou une assemblée générale, quelles informations souhaitez-vous retrouver sur papier ?

**[M. Payet]** : Pour chaque action : ce qu'il y a à faire, qui s'en occupe, pour quand, et où on en est. Et que les retards se voient, même imprimé en noir et blanc. La photocopieuse du club ne fait pas la couleur.

Pour le bureau, en général je montre deux choses : ce qui est en retard, et ce qui a été fait depuis la dernière réunion. Pour l'assemblée générale, c'est le bilan de l'année : tout ce qu'on a fait, et ce qui reste.

Ce que j'imprime, c'est ce que j'ai choisi d'afficher. Si j'ai trié pour ne garder que les retards, j'imprime les retards. Mais tous, du premier au dernier, pas seulement ce qui rentre sur l'écran.

Et attention à l'assemblée générale : il y a des adhérents, des parents. Les commentaires « réservé au bureau », ça ne doit jamais sortir sur papier. Le mieux serait même qu'aucun commentaire ne soit imprimé. Sur la feuille, la tâche, la personne, la date et l'état, ça suffit.

**Q65 — relance — [Arnaud Bidel] :**

Je retiens que l'impression doit reprendre toutes les actions correspondant aux filtres sélectionnés, même si la liste s'étend sur plusieurs pages, et qu'aucun commentaire ne doit être imprimé.

Pour préparer le bilan d'une réunion du bureau ou de l'assemblée générale, souhaitez-vous pouvoir sélectionner une période et afficher uniquement les actions terminées pendant cette période, par exemple depuis la dernière réunion ou depuis le début de l'année ?

**[M. Payet]** : Oui, ce serait pratique : « tout ce qui a été terminé depuis le 15 mars », par exemple. Aujourd'hui, je le fais à la main dans le fichier Excel, et j'en oublie toujours.

Mais pour janvier, ce n'est pas indispensable. À la première réunion de bureau après la mise en service, il n'y aura pas grand-chose de terminé, je le verrai bien dans la liste. Là où j'en aurai vraiment besoin, c'est pour l'assemblée générale de fin juin, pour le bilan de l'année. Donc il faut que ce soit prêt pour juin, comme la reprise de la main dont on parlait tout à l'heure.

Une chose quand même : pour que ça marche en juin, il faut que le logiciel ait retenu dès janvier la date à laquelle chaque tâche a été terminée. Sinon, en juin, on ne pourra rien trier. Je ne suis pas technicien, mais ça, je vous le signale.

**Q65 — relance — [Arnaud Bidel] :**

Je note que les dates de clôture devront être enregistrées dès janvier et que le filtre par période devra être disponible avant l'assemblée générale de fin juin.

Concernant les deux autres écrans prévus pour l'impression, à savoir le tableau de bord et la liste des actifs, y a-t-il des informations que vous souhaitez absolument retrouver sur papier, ou au contraire des informations qui ne doivent jamais être imprimées ?

**[M. Payet]** : Le tableau de bord, oui, je l'imprimerai pour le bureau : le feu tricolore, combien de risques sont dans le rouge, l'orange, le vert, et combien d'actions sont en retard. C'est un bon résumé en une page. Mais comme pour les actions, il faut que ça se lise en noir et blanc. Si le rouge et le vert sortent dans le même gris, ça ne sert à rien.

La liste des actifs, oui aussi. C'est l'inventaire de ce qu'on a, et l'assureur nous le demande parfois.

Ce qui ne doit jamais sortir sur papier, c'est le détail des risques : la description de ce qui pourrait nous arriver et pourquoi. Un papier, ça traîne sur une table, ça part à la poubelle. Les chiffres du tableau de bord, d'accord, mais pas le texte qui explique nos points faibles. Si un jour j'en ai besoin pour le bureau, je le montrerai à l'écran.

---

### Q66 — Synthèse et validation des décisions

**Objectif :** confirmer la compréhension des décisions prises au cours de l'entretien.

**Q66 — [Arnaud Bidel] :**

Merci, M. Payet. Avant de terminer cet entretien, je souhaiterais vérifier que j'ai correctement compris l'ensemble de vos décisions.

#### 1. Priorités pour janvier

Dès la première mise en service, vous souhaitez pouvoir :

- Créer les comptes et modifier les droits des utilisateurs.
- Limiter à deux le nombre d'administrateurs.
- Enregistrer et consulter les changements de droits et les désactivations directement dans les fiches des utilisateurs.
- Retirer les accès des personnes qui quittent l'association.
- Réassigner leurs tâches sans perdre leur historique.
- Consulter les commentaires nécessaires au suivi des tâches et réserver certains commentaires au bureau.

La date de dernière connexion et la consultation de l'historique détaillé des opérations par les contributeurs pourront attendre une version ultérieure.

La reprise de la main administrative et le filtre des actions terminées par période devront être disponibles **avant l'assemblée générale de fin juin 2027**.

#### 2. Budget

Le bureau a validé un plafond de **12 € par mois, tous frais compris**.

L'offre devra vous être présentée avant toute souscription. Le règlement sera effectué par le trésorier, sans engagement pluriannuel.

#### 3. Gestion des tâches

Les bénévoles pourront indiquer qu'une tâche est à faire, en cours ou terminée. Ils pourront également interrompre une tâche en cours et la remettre à faire.

Seuls le trésorier et vous pourrez rouvrir une tâche terminée. Les commentaires resteront facultatifs.

#### 4. Tableau de bord

Votre tableau de bord présentera en priorité les retards, puis les tâches arrivant à échéance entre aujourd'hui et les sept jours suivants inclus.

Chaque tâche indiquera son responsable. Les dates retenues seront identiques à celles utilisées pour les bénévoles, sans rubrique « Aujourd'hui » séparée pour les administrateurs.

#### 5. Commentaires

Le bénévole actuellement responsable d'une tâche pourra consulter les commentaires laissés par ses prédécesseurs ainsi que les consignes des administrateurs.

Le trésorier et vous disposerez d'une case « Réservé au bureau » permettant de rendre certains commentaires visibles uniquement par les administrateurs.

#### 6. Gestion des accès

Les accès seront remis et réinitialisés par le trésorier ou vous, sans intervention du développeur.

Le mot de passe provisoire aura une durée de validité limitée et devra être changé lors de la première connexion suivant sa remise.

Lorsqu'un ancien bénévole revient, son compte existant sera réactivé avec des droits de contributeur et un nouveau mot de passe provisoire. Son historique sera conservé, sans récupération automatique de ses anciens droits ni de ses anciennes tâches.

#### 7. Impression

| Document | Contenu attendu |
|---|---|
| Tableau de bord | Nombre de risques par niveau de criticité et nombre d'actions en retard. |
| Liste des actifs | Inventaire du matériel et des autres actifs. |
| Liste des actions | Toutes les actions correspondant aux filtres sélectionnés, avec leur libellé, leur responsable, leur échéance, leur statut et l'indication des retards. |

Les impressions devront rester lisibles en noir et blanc. Aucun commentaire ni aucune description détaillée des risques ou des points faibles du club ne devra figurer dans les impressions prévues par l'application.

Les dates de réalisation des actions seront enregistrées dès janvier afin de permettre les futurs bilans par période.

---

Cette synthèse correspond-elle fidèlement à vos décisions, ou souhaitez-vous apporter une dernière précision avant que nous clôturions l'entretien ?

**[M. Payet]** : Oui, c'est bien ça. J'ajoute deux petites précisions.

Sur le point 5 : la case « réservé au bureau » n'est pas cochée par défaut. En temps normal, ce que j'écris, le bénévole le lit. Je coche seulement quand ça ne le regarde pas.

Sur le point 6 : rallumer le compte d'un ancien bénévole, c'est le trésorier ou moi qui le décidons, comme le reste. Ça ne se fait pas tout seul parce qu'il revient au club.

Pour le reste, je valide. Et si vous me tenez janvier pour le principal et juin pour la reprise de la main et le bilan, on est bons.

### Clôture de l'entretien

**[Arnaud Bidel] :**

Merci, M. Payet. Je prends note de vos deux dernières précisions :

- Les commentaires des administrateurs seront visibles par défaut par le contributeur assigné. La case « Réservé au bureau » devra être cochée volontairement.
- La réactivation d'un ancien compte nécessitera une décision explicite de votre part ou du trésorier. Elle ne sera jamais automatique.

Je vais intégrer l'ensemble de vos décisions au cahier des charges et aux spécifications, puis adapter la planification pour respecter les deux échéances de janvier et de juin 2027.

Merci pour votre disponibilité et pour vos réponses.

**Fin de l'entretien.**

---

## 4. Synthèse des décisions

Cette section constitue une synthèse rédigée par la maîtrise d'œuvre à partir des réponses précédentes et de la validation exprimée en Q66.

Elle ne constitue pas une transcription supplémentaire des propos du client.

### 4.1. Priorités fonctionnelles

Les priorités précédemment déduites sont désormais arbitrées par le client.

| Exigence | Priorité avant entretien | Décision du client | Source |
|---|---|---|---|
| REQ-009 | Must (déduit) | Indispensable dès janvier. | CR-03/Q57 |
| REQ-010 | Must (déduit) | Indispensable dès janvier. La limite de deux administrateurs ne peut pas être reportée. | CR-03/Q57 |
| REQ-013 | Must (déduit) | Enregistrement et consultation des traces indispensables dès janvier. Une présentation simple suffit. | CR-03/Q57, CR-03/Q58 |
| REQ-014 | Must (déduit) | Indispensable dès janvier. | CR-03/Q57 |
| REQ-015 | Must (déduit) | Indispensable dès janvier, conjointement à la désactivation des comptes. | CR-03/Q57 |
| REQ-016 | Must (déduit) | Peut être reportée après janvier, mais doit être disponible avant l'assemblée générale de fin juin 2027. | CR-03/Q57, CR-03/Q66 |
| REQ-017 | Should (déduit) | Peut être reportée après janvier. Aucune échéance précise n'a été fixée. | CR-03/Q57 |
| REQ-018 | Should (déduit) | La consultation de l'historique détaillé des opérations par les contributeurs peut être reportée. Les commentaires autorisés sont toutefois indispensables dès janvier. | CR-03/Q57, CR-03/Q62 |

Les deux échéances explicitement retenues sont :

- janvier 2027 : première mise en service ;
- avant l'assemblée générale de fin juin 2027 : disponibilité de la reprise de la main administrative et du filtre des actions terminées par période.

La distinction entre ces échéances devra être intégrée au cahier des charges et à la planification.

La date exacte de l'assemblée générale n'a pas été communiquée.

### 4.2. Historique des comptes

Le client confirme la consultation des traces administratives dans la fiche de chaque utilisateur.

Cette présentation doit être disponible dès janvier, même sous la forme d'une liste simple.

Les informations attendues comprennent notamment la création du compte, les changements de droits, les désactivations, leur auteur et leur date.

Aucun écran d'audit global ou mécanisme de recherche avancée n'est demandé.

**Sources :** CR-03/Q57, CR-03/Q58, CR-03/Q66.

### 4.3. Budget d'hébergement

Le bureau a voté un plafond de 12 € par mois, tous frais compris.

Ce montant remplace le plafond indicatif de 10 à 15 € évoqué dans le CR-02.

Les conditions suivantes sont validées :

- présentation de l'offre précise et de son prix avant souscription ;
- règlement effectué par le trésorier ;
- absence d'engagement pluriannuel ;
- préférence pour une offre moins coûteuse lorsque cela reste compatible avec les besoins.

La validation de l'enveloppe ne constitue pas encore une autorisation de souscrire une offre particulière.

**Sources :** CR-03/Q59, CR-03/Q66.

### 4.4. Transitions de statut des actions

Le contributeur peut désormais :

- passer une action à faire au statut en cours ;
- marquer une action à faire comme terminée ;
- marquer une action en cours comme terminée ;
- remettre une action en cours au statut à faire.

La réouverture d'une action terminée reste réservée aux administrateurs.

Les commentaires demeurent facultatifs, y compris lorsqu'une action en cours repasse au statut à faire.

L'interface du contributeur doit rester simple.

Le client a évoqué la possibilité de laisser un commentaire pour signaler une clôture effectuée par erreur. Les modalités précises de cette interaction devront être examinées lors de l'analyse d'impact.

**Sources :** CR-03/Q60, CR-03/Q66.

### 4.5. Échéances sur le tableau de bord

Le tableau de bord administrateur doit afficher :

- en priorité, les actions en retard ;
- ensuite, les actions actives dont l'échéance se situe entre la date du jour et sept jours après cette date, bornes incluses ;
- le nom du responsable de chaque action.

Les administrateurs ne nécessitent pas de rubrique « Aujourd'hui » séparée.

Le contributeur conserve ses rubriques distinctes pour le jour même et les échéances suivantes.

Les deux interfaces utilisent des bornes d'échéance cohérentes.

Si J désigne la date du jour :

| Catégorie | Borne retenue |
|---|---|
| En retard | Échéance antérieure à J |
| Aujourd'hui | Échéance égale à J |
| Cette semaine, côté contributeur | De J+1 à J+7 inclus |
| Échéances à venir, côté administrateur | De J à J+7 inclus |
| Échéance éloignée | Échéance postérieure à J+7 |

La période de J à J+7 inclus contient huit dates calendaires. Cette borne a été explicitement validée par l'exemple du 7 au 14 décembre inclus.

Elle ne correspond pas à une semaine civile.

Les actions terminées restent exclues des sections d'échéances actives.

**Sources :** CR-03/Q61, CR-03/Q66.

### 4.6. Commentaires et transmission des tâches

Le client distingue deux besoins :

- les commentaires utiles au suivi et à la transmission de la tâche ;
- l'historique détaillé des opérations métier effectuées sur cette tâche.

Les commentaires autorisés doivent être consultables par le contributeur actuellement assigné dès janvier, y compris lorsqu'ils ont été rédigés avant son assignation.

Les administrateurs peuvent rédiger des commentaires destinés au suivi de la tâche ou des commentaires réservés au bureau.

Le choix de réserver un commentaire au bureau est effectué par l'administrateur au moment de sa rédaction.

La case « Réservé au bureau » est décochée par défaut.

Les commentaires réservés au bureau ne sont pas accessibles aux contributeurs.

Aucun commentaire ne doit figurer dans les impressions prévues par l'application, quelle que soit sa visibilité.

La consultation de l'historique détaillé des opérations par le contributeur peut être reportée après janvier.

L'enregistrement des opérations nécessaires à cet historique doit toutefois permettre sa restitution ultérieure, conformément aux autres besoins de traçabilité.

Le cloisonnement des informations relatives aux risques reste applicable.

**Sources :** CR-03/Q57, CR-03/Q62, CR-03/Q65, CR-03/Q66.

### 4.7. Remise et récupération des accès

Le client souhaite que la création et la récupération des accès soient réalisables de manière autonome par les administrateurs.

Le fonctionnement souhaité est le suivant :

- remise de l'accès en présence du bénévole lorsque cela est possible ;
- recours éventuel à une communication à distance, notamment par SMS ou message privé WhatsApp ;
- demande de réinitialisation adressée au président ou au trésorier ;
- changement obligatoire du mot de passe provisoire lors de la première connexion suivant sa remise ;
- durée de validité limitée du mot de passe provisoire.

Le client indique qu'en cas de demande provenant d'un numéro inconnu, il rappelle le bénévole sur le numéro qu'il possède déjà.

Il reconnaît ne pas disposer de solution spécifique en cas de vol du téléphone.

Ces pratiques décrivent le fonctionnement actuel de l'association et les modalités souhaitées. Elles ne constituent pas, à elles seules, une validation de leur sécurité technique.

La maîtrise d'œuvre doit définir et justifier les mesures de vérification d'identité, de transmission et de limitation de validité adaptées.

Aucun service d'e-mail transactionnel n'est introduit par cette décision.

**Sources :** CR-03/Q63, CR-03/Q66.

### 4.8. Réactivation d'un ancien compte

Le retour d'un bénévole doit permettre la réutilisation de son compte existant.

La réactivation respecte les conditions suivantes :

- décision explicite prise par un administrateur ;
- aucune réactivation automatique ;
- conservation de l'identité et de l'historique du compte, sous réserve de la politique de conservation applicable ;
- attribution du rôle contributeur, même si l'utilisateur disposait auparavant de droits administratifs ;
- absence de récupération automatique des anciennes assignations ;
- génération d'un nouveau mot de passe provisoire ;
- invalidation de l'ancien mot de passe ;
- changement obligatoire du mot de passe provisoire.

Une nouvelle attribution de droits administratifs relève d'une décision distincte.

L'opération de réactivation devra être intégrée aux règles de traçabilité des comptes lors de l'analyse d'impact.

**Sources :** CR-03/Q64, CR-03/Q66.

### 4.9. Impression des écrans

Le client confirme son besoin d'une impression lisible des écrans principaux, sans réintroduire de mécanisme dédié d'export CSV ou PDF.

#### Tableau de bord

Les impressions doivent permettre de retrouver :

- le nombre de risques par niveau de criticité ;
- le nombre d'actions en retard ;
- une présentation synthétique, destinée notamment aux réunions du bureau.

#### Liste des actifs

L'impression doit permettre de présenter l'inventaire du matériel et des autres actifs, notamment à l'assureur.

#### Liste des actions

Pour chaque action imprimée, les informations attendues sont :

- le libellé ;
- le responsable ;
- la date d'échéance ;
- le statut ;
- l'indication éventuelle du retard.

L'impression doit inclure toutes les actions correspondant aux filtres sélectionnés, y compris lorsque leur nombre dépasse la capacité d'affichage d'une page de l'interface.

La limitation à la seule page consultée, actuellement prévue dans SPEC-UI-02, est infirmée.

#### Confidentialité et lisibilité

Les impressions prévues par l'application doivent exclure :

- les commentaires, qu'ils soient réservés au bureau ou non ;
- les descriptions détaillées des risques ;
- les informations textuelles exposant les points faibles de l'association.

Les niveaux de criticité, les statuts et les retards doivent rester compréhensibles en noir et blanc.

Ces restrictions concernent les impressions fournies par l'application. Elles ne constituent pas une garantie technique empêchant toute copie externe d'une information affichée à un utilisateur autorisé.

**Sources :** CR-03/Q65, CR-03/Q66.

### 4.10. Bilan des actions terminées par période

Le client exprime un nouveau besoin : sélectionner une période afin de retrouver les actions terminées pendant celle-ci.

Les usages identifiés sont :

- le bilan des actions réalisées depuis la dernière réunion du bureau ;
- le bilan annuel présenté à l'assemblée générale.

Le filtre n'est pas indispensable à la première mise en service de janvier.

Il doit être disponible avant l'assemblée générale de fin juin 2027.

En revanche, la date de clôture des actions doit être enregistrée dès janvier, afin que les données nécessaires aux bilans ultérieurs soient disponibles.

Le client n'impose pas de mécanisme technique de stockage.

Le choix entre une donnée dédiée dans le modèle relationnel et une exploitation du journal des opérations relève de la maîtrise d'œuvre.

Les règles de filtrage applicables aux actions ayant connu plusieurs clôtures et réouvertures devront être précisées pendant la conception.

**Sources :** CR-03/Q65, CR-03/Q66.

---

## 5. État des questions ouvertes

### 5.1. Questions arbitrées pendant l'entretien

| Question ouverte | Décision | État après entretien | Source |
|---|---|---|---|
| QO-04 | Priorités confirmées, avec distinction entre janvier, juin et les reports sans échéance fixée. | Arbitrée | CR-03/Q57, CR-03/Q62, CR-03/Q66 |
| QO-05 | Historique consultable dans la fiche de compte dès janvier, sans écran global. | Arbitrée | CR-03/Q57, CR-03/Q58 |
| QO-06 | Plafond de 12 € par mois voté, sous conditions de souscription. | Arbitrée | CR-03/Q59 |
| QO-ACTION-01-01 | Transitions intermédiaires autorisées au contributeur ; réouverture réservée aux administrateurs. | Arbitrée | CR-03/Q60 |
| QO-ACTION-02-01 | Retards prioritaires, puis échéances de J à J+7 inclus côté administrateur. | Arbitrée | CR-03/Q61 |
| QO-ACTION-03-01 | Commentaires accessibles lors de la passation, avec possibilité de commentaires réservés au bureau dès janvier. | Arbitrée | CR-03/Q62, CR-03/Q66 |
| QO-AUTH-04-01 | Gestion autonome par les administrateurs, remise provisoire et durée de validité limitée. | Arbitrée sur le plan fonctionnel | CR-03/Q63 |
| QO-AUTH-05-01 | Réactivation explicite du compte existant avec le rôle contributeur et renouvellement de l'accès. | Arbitrée | CR-03/Q64, CR-03/Q66 |
| QO-UI-02-01 | Impression de toutes les lignes filtrées, sans commentaires ni détails des risques. | Arbitrée | CR-03/Q65 |

Les questions sont arbitrées au regard des réponses du client.

Leur clôture documentaire dans le cahier des charges et les spécifications sera effectuée lors de l'analyse d'impact.

Pour QO-04, cette clôture nécessite notamment de formaliser les échéances de réalisation dans le cahier des charges.

Pour QO-AUTH-04-01, les mesures techniques de sécurité restent à définir.

Pour QO-06, la sélection de l'offre et sa validation avant souscription restent à effectuer.

QO-UI-02-01 est actuellement consignée dans le guide d'entretien. Son intégration dans SPEC-UI-02 sera réalisée lors de l'analyse d'impact, en conservant la trace de la décision obtenue.

### 5.2. Questions restant ouvertes — maîtrise d'œuvre

| Question ouverte | Sujet | Travail restant |
|---|---|---|
| QO-01 | Reprise de la main administrative — REQ-016 | Étudier et justifier le mécanisme de reprise dans une décision d'architecture. |
| QO-02 | Conservation des données nominatives — REQ-109 | Déterminer et justifier la durée applicable ainsi que les modalités de purge. |
| QO-03 | Accessibilité — REQ-106 | Vérifier les obligations applicables et déterminer les critères de conception et de validation. |

Le report de REQ-016 après janvier ne supprime pas le besoin.

La solution devra être opérationnelle avant l'assemblée générale de fin juin 2027.

---

## 6. Nouveaux besoins identifiés

Deux besoins nécessitent une formalisation supplémentaire dans le cahier des charges.

| Besoin | Échéance | Source |
|---|---|---|
| Permettre aux administrateurs de distinguer les commentaires accessibles au contributeur des commentaires réservés au bureau, avec une visibilité partagée par défaut. | Janvier 2027 | CR-03/Q62, CR-03/Q66 |
| Permettre de retrouver les actions terminées pendant une période sélectionnée. | Avant l'assemblée générale de fin juin 2027 | CR-03/Q65, CR-03/Q66 |

Ces besoins ne disposent pas encore d'identifiants d'exigence propres.

Leur numérotation sera déterminée lors de l'analyse d'impact, après vérification des autres besoins non formalisés et des identifiants existants.

Le besoin de conserver les dates de clôture dès janvier constitue une condition nécessaire à la réalisation ultérieure du bilan par période.

Les modifications du modèle de données et des mécanismes de journalisation ne sont pas décidées dans le présent compte rendu.

## 7. Actions à réaliser après l'entretien

| Action | Responsable | Référence |
|---|---|---|
| Consigner le présent compte rendu dans le dépôt. | Maîtrise d'œuvre | Issue #10 |
| Actualiser le cahier des charges et les priorités fonctionnelles. | Maîtrise d'œuvre | Issue #11 |
| Formaliser les nouveaux besoins et leurs identifiants d'exigence. | Maîtrise d'œuvre | Issue #11 |
| Actualiser les spécifications, les cas de test et la matrice RBAC concernés. | Maîtrise d'œuvre | Issue #11 |
| Intégrer les décisions aux travaux de conception des maquettes. | Maîtrise d'œuvre | Issues #12 à #17 |
| Définir les modalités de stockage des commentaires, des informations de clôture et des événements de compte. | Maîtrise d'œuvre | Étape 5 |
| Définir les mesures de sécurité associées aux accès provisoires. | Maîtrise d'œuvre | ADR-005 |
| Étudier la reprise de la main administrative. | Maîtrise d'œuvre | ADR-006 |
| Comparer les offres d'hébergement compatibles avec le plafond voté. | Maîtrise d'œuvre | Étape 5 |
| Présenter l'offre d'hébergement précise avant souscription. | Maîtrise d'œuvre | CR-03/Q59 |
| Valider l'offre présentée avant engagement. | M. Payet / bureau, dans le cadre du scénario | CR-03/Q59 |
| Procéder au règlement de l'hébergement après validation. | Trésorier, dans le cadre du scénario | CR-03/Q59 |
| Intégrer les échéances de janvier et de juin au planning. | Maîtrise d'œuvre | Issue #29 |

Les travaux d'analyse d'impact constituent une intervention distincte de la rédaction du compte rendu.

Le présent document consigne les décisions obtenues sans modifier directement le cahier des charges, les spécifications ou les décisions d'architecture.

## 8. Bilan de l'entretien

Le troisième entretien a permis d'obtenir des réponses exploitables pour les neuf points de validation identifiés dans le guide.

La synthèse finale a été validée en Q66, avec deux précisions supplémentaires concernant la visibilité par défaut des commentaires administratifs et le caractère explicitement décidé de la réactivation des comptes.

Les priorités fonctionnelles initialement déduites ont été arbitrées.

Deux nouveaux besoins ont été identifiés.

Le budget d'hébergement a été précisé à 12 € par mois, tous frais compris.

Les trois questions relevant des études de la maîtrise d'œuvre restent ouvertes.

La prochaine étape consiste à analyser les conséquences de ces décisions sur le cahier des charges, les spécifications, les cas de test, la conception technique et la planification.

## 9. Références documentaires

- docs/cahier-des-charges.md — version 2.2.
- docs/compte-rendu-entretien-01.md.
- docs/compte-rendu-entretien-02.md.
- docs/guide-entretien-03.md.
- specs/action.md.
- specs/auth.md.
- specs/ui.md.
- docs/matrice-rbac.md.
- docs/adr/ADR-003-persistance-polyglotte.md.

Le guide d'entretien a été intégré à la branche main dans le commit `bd0587e`.

## 10. Historique du document

| Version | Date | Modification | Auteur |
|---|---|---|---|
| 1.0 | 07/12/2026 | Transcription de l'entretien n° 03 et synthèse des décisions validées | Arnaud BIDEL |
