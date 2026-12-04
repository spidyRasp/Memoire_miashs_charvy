import 'package:ades/model/question_item.dart';
import 'package:ades/model/proposition_item.dart';

final List<QuestionItem> questionItems = [
  // =========================
  // LIEU (categorieId: 1)
  // =========================
  QuestionItem(
    id: 1,
    nom: 'Q1',
    texte: "Pour choisir le site qui accueille l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Un site mal choisi peut rendre l’évènement inaccessible, et certains obstacles ne se corrigent pas avec des aménagements provisoires. L’accessibilité se décide donc d’abord au moment du choix du lieu.

Comment faire ?
- Recenser les équipements et les ressources disponibles sur place, dans le périmètre le plus restreint possible : salles utilisables, moyens de transport, hébergement, restauration…
- S’assurer que le site respecte les normes ERP (disponibles sur www.accessibilite-batiment.fr), ou auprès de la DBA.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 1,
        texte:
            "J’ai recensé les équipements et les ressources disponibles sur place : salles utilisables, moyens de transport, hébergement, restauration…",
        rep: "le recensement des équipements et des ressources du site",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 1,
        texte:
            "J’ai vérifié que le site respecte les normes d’accessibilité des établissements recevant du public (ERP) sur la plateforme d'Access Libre, ou auprès de la DBA.",
        rep: "la vérification du respect des normes ERP par le site",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 1,
        texte: "J’ai choisi le site sans me demander s’il était accessible.",
        rep: "le choix d’un site accessible dès le départ",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 1,
        texte:
            "Les ressources utiles aux visiteurs (transports, hébergement, restauration) sont éloignées les unes des autres.",
        rep: "des ressources regroupées dans un périmètre restreint",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 2,
    nom: 'Q2',
    texte: "L’entrée du lieu :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Une entrée difficile à repérer fatigue et désoriente, surtout les personnes malvoyantes, celles qui se repèrent difficilement ou qui découvrent le lieu. Les personnes qui ne peuvent pas marcher longtemps ont aussi besoin d’être déposées au plus près de l’entrée.

Comment faire ?
- Vérifier que l’entrée est facilement identifiable, ou la rendre repérable (par exemple : signalétique visible de loin, bon éclairage).
- Prévoir, à proximité des entrées, un espace de dépose pour les véhicules (taxis, navettes spécialisées, etc.).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 2,
        texte: "est facilement identifiable.",
        rep: "l’entrée identifiable",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 2,
        texte:
            "n’est pas facile à trouver : il faut prendre le temps de la chercher.",
        rep: "l’entrée rendue plus facilement identifiable",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 2,
        texte:
            "dispose, à proximité, d’un espace de dépose pour les véhicules (taxis, navettes spécialisées…).",
        rep: "l’espace de dépose pour les véhicules proche de l’entrée",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 2,
        texte: "n’a pas d’espace de dépose pour les véhicules à proximité.",
        rep:
            "l’anticipation d’un espace de dépose pour les véhicules proche de l’entrée",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 3,
    nom: 'Q3',
    texte: "S’il y a un parking pour l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Une personne en fauteuil roulant a besoin d’un espace libre à côté de son véhicule pour en sortir et s’installer. Plus la place est proche de l’entrée, moins le trajet est fatigant.

Comment faire ?
- S'assurer qu'il y a des places PMR près de l'évènement
- Prévoir 3,30 m de large et une signalisation verticale (panneau) et horizontale (marquage au sol).
- Placer l'entrée au plus près de l'entrée, reliées à celle-ci par un cheminement praticable (voir la question sur le chemin entre le parking et l’entrée).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 3,
        texte:
            "des places adaptées (3,30 m de large) sont réservées, signalées et situées au plus près de l’entrée.",
        rep:
            "les places de stationnement adaptées, signalées et proches de l’entrée",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 3,
        texte:
            "il n’y a aucune place réservée aux personnes en situation de handicap.",
        rep:
            "la réservation de places de stationnement pour les personnes en situation de handicap",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 3,
        texte:
            "il y a des places réservées, mais elles sont trop étroites, mal signalées ou éloignées de l’entrée.",
        rep: "des places réservées larges, signalées et proches de l’entrée",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 3,
        texte: "Non concerné, pas de parking pour l'événement",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 4,
    nom: 'Q4',
    texte: "Concernant le chemin entre le parking et l’entrée :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Ce chemin est le premier trajet de la visite : il doit être praticable (on peut y rouler et y marcher), détectable (on repère les obstacles) et sécurisé. Un sol meuble bloque les roues d’un fauteuil, un trou piège une canne ou une roue, une paroi vitrée non signalée est invisible pour une personne malvoyante, et une zone d’ombre cache les obstacles.

Comment faire ?
- Choisir un revêtement non glissant, non meuble, contrasté et non réfléchissant : béton, résine, dalles ou pavé plat. Éviter le gravier, le sable, la pelouse et les pavés bombés. Il est possible de d'utliser des tapis d'accès.
- Boucher tous les trous ou fentes de plus de 2 cm de diamètre et supprimer les obstacles à hauteur de visage (en dessous de 2,20 m).
- Signaler toute paroi vitrée avec des bandes de couleurs contrastées de 10 cm d’épaisseur, à 110 cm et à 160 cm de hauteur.
- Adapter l’éclairage naturel et artificiel pour éviter les zones d’ombre, y compris le soir.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [2],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 4,
        texte:
            "Le revêtement est non glissant et non meuble (béton, résine, dalles ou pavé plat).",
        rep: "le revêtement du chemin entre le parking et l’entrée",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 4,
        texte:
            "Le revêtement est glissant ou meuble (gravier, sable, pelouse, pavés bombés…).",
        rep: "un revêtement non glissant et non meuble",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 4,
        texte: "Les trous et les fentes de plus de 2 cm ont été bouchés.",
        rep: "l’absence de trous de plus de 2 cm dans le chemin",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 4,
        texte:
            "Aucun obstacle ne se trouve à hauteur de visage (en dessous de 2,20 m).",
        rep: "l’absence d’obstacles à hauteur de visage",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 4,
        texte:
            "Les parois vitrées sont signalées par des bandes contrastées de 10 cm d’épaisseur, placées à 110 cm et à 160 cm de hauteur.",
        rep: "la signalisation des parois vitrées",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 4,
        texte:
            "L’éclairage laisse des zones d’ombre et n’est pas suffisant le soir.",
        rep:
            "l’éclairage suffisamment efficace des zones d’ombre, même la nuit",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 4,
        texte: "Non concerné, pas de parking pour l'événement",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 5,
    nom: 'Q5',
    texte: "Pour entrer sur le lieu de l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Une seule marche suffit à empêcher l’entrée d’une personne en fauteuil roulant, mais aussi d’une personne avec des béquilles, un déambulateur ou une poussette. La pente (l’inclinaison dans le sens de la marche) et le dévers (l’inclinaison sur le côté du chemin) doivent rester faibles pour que l’accès soit utilisable sans effort excessif.

Comment faire ?
- Aménager un accès balisé de 1,40 m de large minimum, avec une pente inférieure à 5 % et un dévers inférieur à 2 %.
- Si l’entrée comporte des marches, prévoir cet accès aménagé à proximité de celles-ci.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 5,
        texte:
            "Il n’y a pas de marche, et le sol est plat et large d’au moins 1,40 m.",
        rep:
            "le cheminement sans marche et assez large pour accéder à l’évènement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 5,
        texte:
            "Il y a des marches, mais un accès a été aménagé : 1,40 m de large minimum, pente inférieure à 5 % et dévers inférieur à 2 %.",
        rep: "l’aménagement des chemins comportant des marches",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 5,
        texte:
            "Il y a au moins une marche, et aucune pente de 5 % maximum ne permet de la contourner.",
        rep: "une pente de 5 % maximum pour compenser les marches",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 5,
        texte: "L’accès fait moins de 1,40 m de large.",
        rep: "un accès d’au moins 1,40 m de large",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 6,
    nom: 'Q6',
    texte: "L’accueil de l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Quand l’accueil est difficile à atteindre ou que les services sont dispersés, les trajets s’allongent. C’est pénible pour les personnes à mobilité réduite ou qui se fatiguent vite, et c’est désorientant pour les personnes qui se repèrent difficilement.

Comment faire ?
- Prévoir une localisation pratique de l’accueil, à proximité de l’entrée principale.
- Regrouper les services essentiels à l’accueil, afin d’éviter de longs trajets.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 6,
        texte: "est situé à proximité de l’entrée principale.",
        rep: "la localisation de l’accueil près de l’entrée principale",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 6,
        texte: "est éloigné de l’entrée principale.",
        rep: "l’accueil situé près de l’entrée principale",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 6,
        texte:
            "regroupe les services essentiels, ce qui évite de longs trajets.",
        rep: "le regroupement des services essentiels à l’accueil",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 6,
        texte:
            "est séparé des services essentiels, qui sont dispersés dans l’évènement.",
        rep: "la non-dispersion des services essentiels de l’évènement",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 7,
    nom: 'Q7',
    texte: "À l’accueil de l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
L’accueil est l’endroit où l’on pose ses questions : chacun doit pouvoir y échanger. Le papier et le crayon aident quand la voix ne suffit pas (personnes sourdes ou malentendantes, par exemple). Une banque trop haute ou sans espace en dessous oblige une personne en fauteuil roulant à rester à distance. Un lieu calme, clair et peu fréquenté facilite la compréhension et limite la fatigue.

Comment faire ?
- Prévoir un papier et un crayon permettant à l’usager de communiquer par écrit.
- Disposer la banque d’accueil à environ 80 cm du sol, avec un espace disponible au-dessous permettant l’accès en fauteuil roulant.
- Choisir un environnement calme, non surpeuplé, avec des couleurs claires.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 7,
        texte:
            "un papier et un crayon sont disponibles pour communiquer par écrit.",
        rep: "la possibilité de communiquer par écrit",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 7,
        texte: "il n’y a ni papier ni crayon pour communiquer par écrit.",
        rep: "la mise à disposition d’un papier et d’un crayon",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 7,
        texte:
            "la banque d’accueil est à environ 80 cm du sol, avec un espace libre en dessous où peut se placer un fauteuil roulant.",
        rep:
            "une banque d’accueil à environ 80 cm du sol, avec un espace libre en dessous",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 7,
        texte:
            "la banque d’accueil est à environ 1 m du sol, sans espace libre en dessous pour un fauteuil roulant.",
        rep:
            "une banque d’accueil à environ 80 cm du sol, où un fauteuil roulant peut se placer",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 7,
        texte:
            "l’environnement est calme, non surpeuplé, avec des couleurs claires.",
        rep: "l’environnement calme et non surpeuplé de l’accueil",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 7,
        texte: "l’environnement est bruyant ou surpeuplé.",
        rep: "un environnement d’accueil calme et non surpeuplé",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 8,
    nom: 'Q8',
    texte: "Pour faciliter le repérage sur le site, mon plan :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Un plan lisible permet de s’orienter sans demander son chemin. Il est précieux pour les personnes malvoyantes, pour celles qui se repèrent difficilement, et pour tout visiteur qui découvre le lieu. Un pictogramme seul n’est pas toujours compris : le texte le complète.

Comment faire ?
- Afficher un plan de l’établissement clair, qui situe les principaux services à l’aide de pictogrammes.
- Matérialiser par une légende et des codes couleur les différents espaces utilisés pour l’évènement.
- Le rendre visible de loin et disponible à plusieurs endroits stratégiques, notamment à l’entrée du site, avec des couleurs contrastées et un bon éclairage.
- Indiquer la localisation sur le plan (« Vous êtes ici »).
- Afficher dans les lieux concernés les pictogrammes des services spécifiques (boucle magnétique, langue des signes…) et des services de l’évènement (point d’accueil, restaurant, bar, salles), toujours associés à un texte.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 8,
        texte: "est visible de loin et disponible à l’entrée du site.",
        rep: "la présence d’un plan visible à l’entrée du site",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 8,
        texte: "est contrasté et suffisamment éclairé.",
        rep: "la mise à disposition d’un plan contrasté et éclairé",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 8,
        texte: "indique la localisation avec la mention « Vous êtes ici ».",
        rep: "l’indication « Vous êtes ici » sur le plan",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 8,
        texte:
            "présente les différents espaces de l’évènement avec une légende et des codes couleur.",
        rep: "une légende et des codes couleur pour repérer les espaces",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 8,
        texte:
            "représente les services uniquement par des pictogrammes, sans texte.",
        rep:
            "la disposition de la signalétique en pictogrammes associés à un texte",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 8,
        texte: "il n'y a pas de plan disponible",
        rep: "la mise à disposition d'un plan",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 9,
    nom: 'Q9',
    texte: "Pour se déplacer sur le site, mon fléchage :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Sans indication, le visiteur hésite, revient sur ses pas ou doit demander son chemin, ce qui crée de la fatigue et du stress. Une signalétique placée dans un passage est difficile à lire : on gêne les autres, ou on est gêné par eux (dans une file d’attente, par exemple).

Comment faire ?
- Prévoir un fléchage suivi et régulier : le visiteur ne doit à aucun moment se retrouver sans indication.
- Installer la signalétique dans des zones suffisamment éclairées, en priorité à l’entrée du site, aux intersections, et aux entrées des étages ou des salles.
- La placer en dehors des zones de passage, pour que chacun puisse prendre le temps de lire sans gêner ni être gêné.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 9,
        texte:
            "est suivi et régulier : le visiteur ne se retrouve jamais sans indication.",
        rep: "le fléchage suivi et régulier",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 9,
        texte:
            "laisse certains endroits (intersections, entrées d’étage ou de salle) sans indication.",
        rep: "un fléchage présent à chaque intersection et à chaque entrée",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 9,
        texte: "est installé dans des zones suffisamment éclairées.",
        rep: "le bon éclairage du fléchage",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 9,
        texte: "est placé en dehors des zones de passage.",
        rep: "le placement du fléchage hors d’une zone de passage",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 9,
        texte: "est placé dans des zones de passage.",
        rep: "le placement du fléchage hors d’une zone de passage",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 10,
    nom: 'Q10',
    texte:
        "Pour aider les personnes avec des troubles du neurodéveloppement (TND) à s’orienter :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Les troubles du neurodéveloppement (TND) regroupent notamment l’autisme, les troubles « dys », le TDAH ou le trouble du développement intellectuel. Dans un lieu inconnu, ces personnes ont souvent besoin de repères très explicites : se perdre ou entrer par erreur dans une zone interdite peut provoquer une grande angoisse. Une règle qui paraît « évidente » pour beaucoup ne l’est pas pour tout le monde, il faut donc la rendre visible.

Comment faire ?
- Mettre à disposition dès l’accueil des documents adaptés pour que les personnes s’orientent dans la structure ou pendant la manifestation.
- Indiquer une procédure pour que la personne qui s’est perdue dans le bâtiment retrouve rapidement sa famille ou son groupe, et faire figurer ces lieux repères sur les plans.
- Identifier les zones non accessibles au public avec des pictogrammes clairs, tels que le sens interdit ou le feu rouge.""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 10,
        texte:
            "Des documents adaptés pour s’orienter (plan simplifié, par exemple) sont disponibles dès l’accueil.",
        rep:
            "la mise à disposition, dès l’accueil, de documents d’orientation adaptés",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 10,
        texte:
            "Aucun document d’orientation adapté n’est disponible à l’accueil.",
        rep: "des documents d’orientation adaptés disponibles dès l’accueil",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 10,
        texte:
            "Une procédure est prévue pour qu’une personne perdue retrouve rapidement sa famille ou son groupe, et les lieux repères figurent sur les plans.",
        rep:
            "la procédure pour retrouver sa famille ou son groupe, avec des lieux repères sur les plans",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 10,
        texte:
            "Rien n’est prévu pour une personne qui se perd dans le bâtiment.",
        rep:
            "une procédure pour qu’une personne perdue retrouve sa famille ou son groupe",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 10,
        texte:
            "Les zones non accessibles au public sont identifiées par des pictogrammes clairs (sens interdit, feu rouge…).",
        rep:
            "l’identification des zones non accessibles au public par des pictogrammes clairs",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 10,
        texte:
            "Les zones non accessibles au public ne sont pas signalées de façon explicite.",
        rep: "des pictogrammes clairs pour les zones non accessibles au public",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 10,
        texte:
            "L’évènement est de petite taille ou entièrement accessible au public : il n’y a ni accueil dédié ni zone interdite à signaler.",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 11,
    nom: 'Q11',
    texte: "Pour se déplacer sur le lieu de l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Se déplacer sur tout le site, et pas seulement jusqu’à l’entrée, permet de profiter pleinement de l’évènement. Un fauteuil roulant a besoin d’espace pour tourner, et beaucoup de visiteurs (personnes âgées, personnes qui se fatiguent vite, personnes atteintes d’une maladie chronique…) ont besoin de s’asseoir régulièrement.

Comment faire ?
- Proposer un cheminement praticable et repérable sur tout le site : accès balisé et aménagé (1,40 m de large, pente inférieure à 5 %, dévers inférieur à 2 %).
- Prévoir des espaces de manœuvre permettant de faire demi-tour en fauteuil roulant (1,50 m de large).
- Installer des bancs ou des espaces de repos pour s’asseoir le long des espaces de déambulation.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 11,
        texte:
            "Il n’y a pas de marche, et le sol est plat et large d’au moins 1,40 m.",
        rep: "un sol plat et assez large",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 11,
        texte:
            "Il y a des marches, mais un accès a été aménagé : 1,40 m de large minimum, pente inférieure à 5 % et dévers inférieur à 2 %.",
        rep: "l’aménagement du sol quand il y a des marches",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 11,
        texte:
            "Des espaces de manœuvre de 1,50 m de large permettent de faire demi-tour en fauteuil roulant.",
        rep: "des espaces de manœuvre d’au moins 1,50 m pour les fauteuils",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 11,
        texte:
            "Les espaces de manœuvre pour faire demi-tour en fauteuil roulant font moins de 1,50 m.",
        rep: "des espaces de manœuvre d’au moins 1,50 m pour les fauteuils",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 11,
        texte:
            "Il y a des bancs ou des espaces de repos le long des espaces de déambulation.",
        rep: "la présence d’espaces de repos dans les zones de déambulation",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 11,
        texte:
            "Il n’y a ni banc ni espace de repos le long des espaces de déambulation.",
        rep: "des espaces de repos dans les zones de déambulation",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 12,
    nom: 'Q12',
    texte:
        "Concernant les installations suspendues et les panneaux, à l’intérieur comme à l’extérieur :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Une personne aveugle repère les obstacles avec sa canne, qui détecte ce qui se trouve au sol ou près du sol. Une installation suspendue trop bas, ou un panneau qui laisse un vide en dessous, n’est pas détecté : la personne se heurte au visage ou au corps sans avoir pu l’éviter.

Comment faire ?
- Mettre les installations suspendues à au moins 2,20 m de hauteur.
- Faire attention aux panneaux : combler les vides en dessous pour empêcher une canne d’aveugle de passer dessous.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 12,
        texte:
            "Les installations suspendues sont à au moins 2,20 m de hauteur.",
        rep: "des installations suspendues à au moins 2,20 m de hauteur",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 12,
        texte:
            "Des installations suspendues (décors, banderoles, enseignes…) sont à moins de 2,20 m de hauteur.",
        rep: "des installations suspendues à au moins 2,20 m de hauteur",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 12,
        texte:
            "Les vides sous les panneaux sont comblés : une canne d’aveugle ne peut pas passer dessous sans détecter le panneau.",
        rep: "des panneaux sans vide en dessous",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 12,
        texte:
            "Des panneaux laissent un vide en dessous, où peut passer la canne d’une personne aveugle.",
        rep: "des vides comblés sous les panneaux",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 12,
        texte: "Non concerné, il n'y a pas d'installation ou de panneau",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 13,
    nom: 'Q13',
    texte: "À l’intérieur, le sol des salles et des couloirs :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Le sol est ce que tous les visiteurs ont en commun : un sol inadapté peut bloquer un fauteuil, faire chuter une personne qui marche difficilement, ou perturber une personne malvoyante (les reflets peuvent masquer le sol ou être pris pour des obstacles).

Comment faire ?
- Penser au revêtement : il doit être non glissant, non meuble, contrasté et non réfléchissant, sans obstacle à la roue.
- Veiller à supprimer tous les trous ou fentes de plus de 2 cm de diamètre.
- Fixer ou protéger les câbles et les tapis qui traversent un passage.
- Pour les obstacles en hauteur (installations suspendues, panneaux), voir la question dédiée.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 13,
        texte:
            "est non glissant, non meuble et sans obstacle pour les roues (câble, seuil, tapis mal fixé…).",
        rep:
            "un sol intérieur non glissant, non meuble et sans obstacle à la roue",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 13,
        texte:
            "comporte des câbles, des seuils ou des tapis qui peuvent bloquer une roue ou faire trébucher.",
        rep: "un sol intérieur sans obstacle à la roue",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 13,
        texte:
            "est contrasté par rapport aux murs et ne réfléchit pas la lumière.",
        rep: "un sol intérieur contrasté et non réfléchissant",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 13,
        texte:
            "est très brillant et renvoie des reflets (sol ciré, par exemple).",
        rep: "un sol intérieur contrasté et non réfléchissant",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 13,
        texte: "ne présente ni trou ni fente de plus de 2 cm.",
        rep: "l’absence de trous et de fentes dans le sol",
        catRep: 'Bien',
      ),
    ],
  ),
  QuestionItem(
    id: 14,
    nom: 'Q14',
    texte: "Pour les sièges et les places assises :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Un chien guide ou d’assistance reste auprès de son maître pendant tout l’évènement. S’il ne peut pas se coucher à ses pieds, il est mal installé, et la personne aussi, ce qui complique les temps assis (spectacle, atelier, repas).

Comment faire ?
- Prévoir, sous les sièges, un emplacement disponible permettant à un chien guide d’aveugle ou à un chien d’assistance de se coucher.
- Voir aussi, dans le thème « Attitudes, participation », la question sur l’autorisation des chiens d’assistance.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 14,
        texte:
            "Sous les sièges, il y a assez de place pour qu’un chien d’assistance puisse se coucher.",
        rep: "l’espace disponible sous les sièges pour un chien d’assistance",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 14,
        texte:
            "Sous les sièges, il n’y a pas assez de place pour qu’un chien d’assistance puisse se coucher.",
        rep:
            "suffisamment de place sous les sièges pour qu’un chien d’assistance puisse se coucher",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 14,
        texte: "Non concerné, pas de siège ou place assise",
        rep: "proposer des sièges ou places assises",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 15,
    nom: 'Q15',
    texte:
        "Pour accueillir les personnes lors d’un spectacle ou d’un concert :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Rester immobile longtemps, au milieu d’une rangée, serré contre des inconnus, est très difficile pour certaines personnes avec des TND : besoin de bouger, sensibilité au contact et au bruit. Pouvoir sortir facilement, avoir de l’espace autour de soi et faire des pauses évite les tensions et permet de profiter du spectacle sans déranger.

Comment faire ?
- Prévoir des sièges adaptés, proches de la sortie et peu exposés.
- Créer des zones tampons, avec de l’espace entre deux sièges : cela réduit la probabilité de conflits ou d’interférences avec d’autres spectateurs.
- Ménager des entractes ou des pauses pendant les présentations ou les spectacles longs, pour permettre aux personnes avec TND de gérer leur besoin de bouger sans déranger.
- La mission handicap a pour rôle d'être un service ressource, pour vous accompagner dans cette démarche.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [2],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 15,
        texte:
            "Des sièges adaptés sont proposés : proches de la sortie et peu exposés au regard des autres.",
        rep: "des sièges adaptés, proches de la sortie et peu exposés",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 15,
        texte: "Aucun siège proche de la sortie ou peu exposé n’est proposé.",
        rep: "des sièges adaptés, proches de la sortie et peu exposés",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 15,
        texte:
            "Des zones tampons sont créées, avec de l’espace entre deux sièges.",
        rep: "des zones tampons avec de l’espace entre deux sièges",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 15,
        texte:
            "Les sièges sont serrés : aucun espace n’est laissé entre deux spectateurs.",
        rep: "des zones tampons avec de l’espace entre deux sièges",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 15,
        texte:
            "Les spectacles et présentataions sont courtes, ou des pauses ou des entractes sont programmés pendant les présentations ou les spectacles s'il sont long.",
        rep: "des pauses programmées pendant les spectacles longs",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 15,
        texte:
            "Le spectacle est long et sans pause : les personnes doivent rester assises tout du long.",
        rep: "des pauses programmées pendant les spectacles longs",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 16,
    nom: 'Q16',
    texte: "Concernant les toilettes :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Les toilettes sont un besoin de tous, et c’est souvent là qu’un lieu « presque accessible » se révèle inaccessible. Une toilette trop étroite, sans espace pour manœuvrer ni barre d’appui, est inutilisable en fauteuil roulant.

Comment faire ?
- Prévoir au moins une toilette accessible : porte d’au moins 90 cm de large, espace de manœuvre de 1,50 m pour faire demi-tour, barre d’appui.
- La signaler clairement (pictogramme associé à un texte) et la relier aux autres espaces par un cheminement praticable.
- Si des toilettes temporaires sont installées pour l’évènement, prévoir au moins un modèle adapté aux personnes en fauteuil roulant.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 16,
        texte:
            "Au moins un sanitaire est accessible en fauteuil roulant (porte assez large, espace pour faire demi-tour, barre d’appui) et signalée.",
        rep: "un sanitaire accessible et signalée",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 16,
        texte:
            "Il n’y a pas de toilette accessible aux personnes en fauteuil roulant.",
        rep: "un sanitaire accessible aux personnes en fauteuil roulant",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 16,
        texte:
            "Les toilettes accessibles sont difficiles à trouver, ou ne sont pas signalées.",
        rep: "la signalisation de la toilette accessible",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 16,
        texte: "Non concerné, il n'y a pas de toilette sur le site",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 17,
    nom: 'Q17',
    texte: "Dans les salles et les espaces de l’évènement :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
La lumière et le bruit comptent autant que l’espace. Les personnes malvoyantes ont besoin d’un bon éclairage, les personnes sourdes ou malentendantes lisent sur les lèvres (il faut voir le visage), et certaines personnes (handicap psychique, troubles du neurodéveloppement, fatigabilité) peuvent ressentir une surcharge sensorielle : trop de bruit, de lumière ou de monde. Pouvoir se retirer quelques minutes dans un endroit calme permet de se ressourcer, et de rester à l’évènement au lieu de le quitter.

Comment faire ?
- Éclairer correctement tous les espaces, en évitant les contre-jours, les éblouissements et les zones d’ombre.
- Aménager un espace calme de repli, à l’écart du bruit et de la foule, ou un espace sensoriel. La mission handicap est amène d'organiser la mise en place d'un tel espace.
- Limiter les bruits de fond inutiles (musique d’ambiance, par exemple) dans les espaces où l’on doit échanger.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 17,
        texte:
            "L’éclairage est suffisant et homogène, sans éblouissement ni zone d’ombre.",
        rep: "un éclairage suffisant et homogène",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 17,
        texte:
            "Des zones d’ombre ou des éblouissements gênent la lecture et les déplacements.",
        rep: "un éclairage suffisant, sans zone d’ombre ni éblouissement",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 17,
        texte:
            "Un espace calme de repli est prévu pour se ressourcer à l’écart du bruit et de la foule (par exemple un espace sensoriel, avec une lumière tamisée et des objets apaisants comme des balles antistress).",
        rep: "un espace calme de repli ou un espace sensoriel",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 17,
        texte:
            "Il n’y a aucun endroit calme pour se ressourcer : le bruit de fond est constant et il est impossible de s’isoler.",
        rep: "un espace calme de repli ou un espace sensoriel",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 18,
    nom: 'Q18',
    texte: "Concernant les stands d’alimentation et la buvette :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
Pouvoir lire l’offre et s’installer pour consommer est un besoin de tous. Un panneau de menu permet de choisir sans avoir à demander (utile aux personnes sourdes ou malentendantes, par exemple), et une table trop haute est inutilisable depuis un fauteuil roulant ou pour une personne de petite taille. L’eau, enfin, est indispensable à tous (chaleur, fatigue, prise de médicaments) : elle doit être facile à trouver, sans obligation d’acheter autre chose.

Comment faire ?
- Afficher des panneaux de menu clairs, lisibles et bien éclairés.
- Prévoir des tables à une hauteur de 1,20 m maximum.
- Proposer de l’eau à la buvette, ou la mettre à disposition sur le site.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 18,
        texte: "Il y a des panneaux de menu lisibles.",
        rep: "les panneaux de menu des stands d’alimentation",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 18,
        texte: "Il n’y a pas de panneau de menu.",
        rep: "un panneau de l’offre pour les stands d’alimentation",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 18,
        texte:
            "Les tables pour consommer sur place sont à 1,20 m de hauteur maximum.",
        rep: "des tables à bonne hauteur pour consommer sur place",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 18,
        texte:
            "Les tables pour consommer sur place sont à plus de 1,20 m de hauteur.",
        rep: "des tables à bonne hauteur pour consommer sur place",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 18,
        texte:
            "Il n’y a pas de table pour consommer sur place : le stand propose uniquement de la vente à emporter.",
        rep: "la vente à emporter, sans table à adapter",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 18,
        texte:
            "L’eau fait partie des boissons proposées à la buvette ou mises à disposition sur le site.",
        rep: "de l’eau proposée à la buvette ou à disposition sur le site",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 18,
        texte: "Il n’y a pas d’eau à la buvette ni à disposition sur le site.",
        rep: "de l’eau proposée à la buvette ou à disposition sur le site",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 8,
        questionId: 18,
        texte:
            "Non concerné, pas de stand d'alimentation ni buvette sur le site",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 19,
    nom: 'Q19',
    texte: "Pour la sécurité et l’évacuation des visiteurs :",
    categorieId: 1,
    preconisation: """Pourquoi c’est important ?
L’accessibilité est une démarche de mise en sécurité des publics. En cas d’alerte, une personne sourde n’entend pas l’alarme, une personne en fauteuil roulant ne peut pas descendre un escalier, une personne aveugle ne voit pas les panneaux d’issue : ces situations doivent être anticipées avant l’évènement, pas pendant.

Comment faire ?
- Prévoir des consignes de sécurité à la fois sonores et visuelles (voir aussi, dans le thème « Communication », la question sur le double canal).
- Prévoir une alerte à la fois sonore et visuelle, et une organisation de l’évacuation pour les personnes qui ne peuvent pas utiliser les escaliers (par exemple : espace d’attente sécurisé, personnes relais identifiées). Le responsable de la sécurité doit être associé à cette démarche (voir le thème « Attitudes, participation »).
- Vérifier que les issues de secours sont accessibles, dégagées et clairement signalées.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 19,
        texte:
            "Le responsable de la sécurité a prévu l’évacuation des personnes qui ne peuvent pas utiliser les escaliers ou qui n’entendent pas l’alarme.",
        rep:
            "l’évacuation prévue pour toutes les personnes, quel que soit leur handicap",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 19,
        texte: "L’évacuation n’a été pensée que pour des personnes valides.",
        rep: "un plan d’évacuation adapté à toutes les personnes",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 19,
        texte:
            "L’alarme et les consignes de sécurité ne sont diffusées que par un message sonore.",
        rep:
            "une alarme et des consignes de sécurité à la fois sonores et visuelles",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 19,
        texte:
            "Les issues de secours sont accessibles et clairement signalées.",
        rep: "des issues de secours accessibles et signalées",
        catRep: 'Bien',
      ),
    ],
  ),
  // =========================
  // COMMUNICATION (categorieId: 2)
  // =========================
  QuestionItem(
    id: 20,
    nom: 'Q1',
    texte: "Pour s’inscrire à l’évènement, les personnes peuvent le faire :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
On ne peut pas répondre à un besoin que l’on ignore : l’inscription est le meilleur moment pour connaître son public et anticiper les adaptations nécessaires (accompagnement, place, matériel…). Et tout le monde n’est pas à l’aise avec internet : proposer plusieurs façons de s’inscrire évite d’exclure.

Comment faire ?
- Insérer dans le formulaire d’inscription la question « Avez-vous besoin d’adaptations particulières ? » et proposer un choix parmi les solutions possibles que vous exposez.
- Rendre le questionnaire clair et rapide à compléter.
- Proposer plusieurs modalités d’inscription : sur place, via le web, par téléphone, et en particulier par des bulletins-réponses à renvoyer par voie postale.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 20,
        texte: "Via un site web.",
        rep: "la possibilité de s’inscrire via un site internet",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 20,
        texte: "Par téléphone.",
        rep: "la possibilité de s’inscrire via un numéro de téléphone",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 20,
        texte:
            "Par courrier, avec un bulletin-réponse à renvoyer par voie postale.",
        rep: "la possibilité de s’inscrire par voie postale",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 20,
        texte:
            "Le formulaire ou mode d’inscription comporte un encart « Avez-vous des besoins spécifiques ? ».",
        rep:
            "la demande des besoins spécifiques dans le formulaire d’inscription",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 20,
        texte: "L'évènement est en accès libre sans inscription",
        rep:
            "un formulaire d’inscription avec un encart pour les besoins spécifiques",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 20,
        texte:
            "Une seule modalité d’inscription est proposée (le site web uniquement, par exemple).",
        rep: "des modalités d’inscription multiples",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 21,
    nom: 'Q2',
    texte:
        "En amont de l’évènement, j’ai fait la promotion auprès des visiteurs potentiels :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Le programme permet de décider de venir et de s’organiser. S’il est flou ou compliqué, certaines personnes renonceront : celles qui ont des difficultés de lecture ou de compréhension, ou qui ont besoin de préparer leur venue à l’avance.

Comment faire ?
- Rédiger un programme simple et compréhensible (horaires, lieux, déroulé, activités proposées).
- S’appuyer sur les conseils de rédaction de la question « mots et phrases » : mots faciles, phrases courtes.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 21,
        texte: "avec un programme simple et compréhensible.",
        rep: "la rédaction d’un programme simple et compréhensible",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 21,
        texte:
            "sans programme précis, ou avec un programme complexe et mal expliqué.",
        rep: "la mise à disposition d’un programme précis et clair",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 22,
    nom: 'Q3',
    texte:
        "Sur les supports de communication, j’ai placé les informations suivantes :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Une personne en situation de handicap prépare souvent sa venue à l’avance : elle veut savoir à qui s’adresser, comment arriver et ce qui lui sera accessible. Ces informations lui évitent les mauvaises surprises et lui permettent de venir en confiance.

Comment faire ?
- Préciser le nom des interlocuteurs que les personnes handicapées peuvent contacter pour être accueillies et renseignées, avec les modalités de contact (téléphone, mail, adresse, horaires de présence).
- Envoyer un plan d’accès illustré qui décrit les entrées accessibles et les itinéraires (en partant des transports en commun, par exemple).
- Préciser, sur les supports de communication communs, le détail des services et activités accessibles (tout ou partie).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 22,
        texte:
            "Le nom des interlocuteurs que les personnes en situation de handicap peuvent contacter pour se renseigner sur l’accessibilité de l’évènement.",
        rep:
            "l’indication des interlocuteurs pour les personnes en situation de handicap",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 22,
        texte:
            "Un plan d’accès illustré, avec les entrées, les sorties et les itinéraires depuis les transports en commun.",
        rep: "la présence d’un plan d’accès illustré",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 22,
        texte: "Le détail des services et des activités accessibles.",
        rep: "la liste des services et des activités accessibles",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 22,
        texte:
            "Il manque au moins une de ces informations (contact, plan d’accès illustré, détail des services accessibles).",
        rep:
            "la mise à disposition, dans la communication, d’un contact, d’un plan illustré et du détail des services et activités accessibles",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 23,
    nom: 'Q4',
    texte:
        "Pour permettre aux personnes avec TND de préparer leur venue, mes supports de communication indiquent :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Les troubles du neurodéveloppement (TND) regroupent notamment l’autisme, les troubles « dys », le TDAH ou le trouble du développement intellectuel. Pour beaucoup de ces personnes, l’imprévu est source d’angoisse. Savoir à quoi ressemble le lieu, combien de temps cela dure et quelles sont les règles permet de se préparer et de venir sereinement.

Comment faire ?
- Publier des photos de la façade, de l’accueil, de la ou des salles.
- Communiquer la durée moyenne de la visite ou de la séance, afin que les publics sachent précisément dans quoi ils s’engagent.
- Informer sur les objets interdits et les documents à présenter.
- Indiquer sur le site Internet si les sacs sont autorisés ou non, si le placement est libre ou non.""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 23,
        texte: "des photos de la façade, de l’accueil et de la ou des salles.",
        rep:
            "la publication de photos de la façade, de l’accueil et des salles",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 23,
        texte: "la durée moyenne de la visite ou de la séance.",
        rep: "la durée moyenne de la visite ou de la séance",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 23,
        texte: "les objets interdits et les documents à présenter.",
        rep:
            "l’information sur les objets interdits et les documents à présenter",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 23,
        texte:
            "si les sacs sont autorisés ou non, et si le placement est libre ou non (spectacles).",
        rep: "l’indication des règles sur les sacs et sur le placement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 23,
        texte: "Les visiteurs découvrent au moins un des éléments en arrivant.",
        rep: "des informations pratiques communiquées avant la venue",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 24,
    nom: 'Q5',
    texte: "Pour limiter la foule et l’attente :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Attendre debout, dans le bruit et la foule, est épuisant pour les personnes fragiles, et très difficile à supporter pour beaucoup de personnes avec des TND. Un moment calme ou une file prioritaire peut faire la différence entre profiter de l’évènement et y renoncer.

Comment faire ?
- Limiter les temps d’attente inconfortables et pénibles pour les personnes fragiles, par exemple en créant un accès prioritaire ou coupe-file.
- Proposer des horaires ou des jours de faible affluence, et les faire connaître.
- Organiser des visites à des moments peu fréquentés, ou des visites privées pour les personnes avec TND, pour permettre une expérience sereine, sans la pression de la foule.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 24,
        texte:
            "Des horaires ou des jours de faible affluence sont proposés et communiqués.",
        rep: "des horaires ou des jours de faible affluence",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 24,
        texte:
            "Des visites privées, ou à des moments peu fréquentés, sont organisées pour les personnes avec TND, sans la pression de la foule.",
        rep: "des visites privées ou à des moments peu fréquentés",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 24,
        texte:
            "Un accès prioritaire ou un coupe-file limite l’attente pour les personnes fragiles.",
        rep:
            "un accès prioritaire ou un coupe-file pour les personnes fragiles",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 24,
        texte:
            "Tout le monde attend dans la même file, aux mêmes horaires, quelle que soit sa fragilité.",
        rep: "des solutions pour limiter l’attente et la foule",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 25,
    nom: 'Q6',
    texte:
        "Sur les supports de communication, j’ai présenté les informations de la façon suivante :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Un texte simple profite à tous : personnes ayant un handicap mental ou cognitif, personnes dyslexiques, personnes dont le français n’est pas la langue maternelle, mais aussi toute personne pressée ou fatiguée. Quant à la couleur seule, elle n’est pas perçue par tout le monde (daltonisme, déficience visuelle).

Comment faire ?
- Utiliser des mots faciles à comprendre, en gardant un même mot pour un même objet tout au long du support.
- Faire des phrases courtes, en privilégiant les formes positives plutôt que négatives, et actives plutôt que passives.
- Ne pas se limiter à la couleur pour mettre des mots en relief, ni pour fournir une information (légendes, graphiques…) : ajouter du gras, un symbole ou un texte.
- Associer textes et images pour aider à la compréhension.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 25,
        texte:
            "J’ai utilisé des mots faciles à comprendre, et le même mot pour désigner un même objet.",
        rep: "l’utilisation de mots faciles à comprendre",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 25,
        texte: "J’ai utilisé des phrases courtes, de forme positive et active.",
        rep: "l’utilisation de phrases courtes, de forme active et positive",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 25,
        texte: "J’ai associé des images aux textes.",
        rep: "l’association d’images et de textes",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 25,
        texte:
            "J’ai utilisé uniquement la couleur pour mettre des mots en relief.",
        rep:
            "l’utilisation d’une autre technique que la couleur pour mettre un mot en relief",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 25,
        texte:
            "J’ai utilisé uniquement un code couleur pour donner une information (légende, graphique…).",
        rep: "un code couleur toujours accompagné d’une autre information",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 25,
        texte: "Non concerné, pas de support de communication déjà réalisé",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 26,
    nom: 'Q7',
    texte: "Sur les supports de communication, pour la mise en page :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Un texte justifié crée des espaces irréguliers entre les mots, qui perturbent le suivi de la ligne, notamment pour les personnes dyslexiques ou malvoyantes. Une page chargée fatigue et empêche de repérer l’information essentielle.

Comment faire ?
- Utiliser un graphisme simple, qui facilite la lecture et la compréhension.
- Aligner les textes à gauche plutôt que les justifier.
- Faire des pages simples et aérées.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 26,
        texte: "J’ai fait des pages simples et aérées.",
        rep: "la mise en page simple et aérée",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 26,
        texte:
            "J’ai utilisé un graphisme simple, pour faciliter la lecture et la compréhension.",
        rep: "un graphisme simple",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 26,
        texte: "J’ai justifié le texte (alignement à gauche et à droite).",
        rep: "l’alignement du texte à gauche",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 26,
        texte:
            "Mes pages sont chargées : beaucoup de texte, d’images et d’informations au même endroit.",
        rep: "des pages simples et aérées",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 26,
        texte: "Non concerné, pas de support de communication déjà réalisé",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 27,
    nom: 'Q8',
    texte:
        "Sur les documents écrits (programmes, menus, livrets), pour aider les personnes avec TND à se repérer :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Pour une personne avec des TND (troubles « dys », TDAH, autisme…), un long bloc de texte est décourageant. Des titres clairs, un sommaire et des repères permettent de savoir où l’on est, de trouver l’information cherchée et de ne pas se perdre dans le document.

Comment faire ?
- Prévoir des titres clairs, placer les textes longs en colonnes bien séparées.
- Détailler un menu (sommaire). La numérotation des pages (total et progression) est traitée dans la question sur les supports papier.
- Créer des en-têtes ou des pieds de page avec des informations qui fournissent des repères concernant le contenu et permettent aussi de classer l’information.""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 27,
        texte:
            "Les titres sont clairs, et les textes longs sont placés dans des colonnes bien séparées.",
        rep: "des titres clairs et des textes longs en colonnes bien séparées",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 27,
        texte: "Un sommaire (menu) détaille le contenu du document.",
        rep: "un sommaire détaillé",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 27,
        texte:
            "Des en-têtes ou des pieds de page donnent des repères sur le contenu et permettent de classer l’information.",
        rep: "des en-têtes ou des pieds de page donnant des repères",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 27,
        texte:
            "Les documents sont de longs blocs de texte continu, sans sommaire ni repère.",
        rep:
            "des documents structurés avec des titres, un sommaire et des repères",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 27,
        texte: "Non concerné, pas de document écrit déjà réalisé",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 28,
    nom: 'Q9',
    texte: "Sur les supports de communication, pour les supports papier :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Un papier brillant renvoie la lumière et gêne la lecture. Un texte petit ou serré est difficile à lire pour beaucoup de personnes (malvoyance, fatigue visuelle, âge). La numérotation « page 1 sur … » permet de vérifier qu’aucune page ne manque.

Comment faire ?
- Utiliser un papier mat, uni, facilement manipulable.
- Utiliser une taille de police de minimum 14, avec un interligne minimum de 1,5.
- Numéroter les pages en indiquant « page 1 sur … ».""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 28,
        texte: "J’ai utilisé un papier mat, uni et facilement manipulable.",
        rep: "l’utilisation d’un papier mat et uni",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 28,
        texte:
            "J’ai utilisé une taille de police de 14, avec un interligne de 1,5.",
        rep: "l’utilisation d’une taille de police 14 et d’un interligne 1,5",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 28,
        texte: "J’ai numéroté les pages en indiquant « page 1 sur … ».",
        rep: "l’utilisation d’une numérotation dans le texte",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 28,
        texte: "Je n’ai pas numéroté les pages.",
        rep: "la numérotation des pages « page 1 sur … »",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 28,
        texte: "J’ai utilisé une petite police ou un interligne serré.",
        rep: "une police de taille 14 avec un interligne 1,5",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 28,
        texte: "Non concerné, pas de document déjà réalisé",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 29,
    nom: 'Q10',
    texte: "Sur les supports de communication, pour les supports numériques :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Beaucoup de personnes utilisent des outils d’assistance, comme un lecteur d’écran qui lit le contenu à voix haute. Une page mal structurée, un PDF non balisé (sans structure de titres et de listes), une image sans description ou une page qui oblige à défiler sur le côté rendent l’information inaccessible ou très pénible à lire.

Comment faire ?
- Indiquer où l’on se situe dans l’architecture du site, en n’utilisant pas plus de 8 titres.
- Éviter le besoin de faire défiler les pages horizontalement.
- En cas de transmission informatique ou de téléchargement, proposer le document en .doc/.txt et en PDF.
- Baliser les PDF, soit avec Acrobat Pro, soit avec un logiciel d’édition PAO (dans Word, utiliser les styles de titres).
- Donner des alternatives aux éléments non textuels (description des images, transcription des vidéos…).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 29,
        texte:
            "J’ai indiqué où l’on se situe dans l’architecture du site, avec un maximum de 8 titres.",
        rep: "l’indication de la localisation sur le support numérique",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 29,
        texte:
            "J’ai donné des alternatives aux éléments non textuels (images, vidéos, schémas…).",
        rep: "des alternatives aux éléments non textuels",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 29,
        texte: "Je propose les documents en .doc ou .txt et en PDF balisé.",
        rep: "l’utilisation de documents PDF balisés",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 29,
        texte:
            "Il faut faire défiler la page horizontalement pour avoir accès à toutes les informations.",
        rep: "l’absence de défilement horizontal d’une page",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 29,
        texte:
            "Mes documents sont uniquement des images ou des PDF non balisés.",
        rep: "des documents proposés en .doc ou .txt et en PDF balisé",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 29,
        texte: "Non concerné, pas de support déjà réalisé",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 30,
    nom: 'Q11',
    texte:
        "Sur les supports de communication, pour les supports audio et vidéo :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Les personnes sourdes ou malentendantes suivent grâce aux sous-titres et à la lecture sur les lèvres ; les personnes qui ont des difficultés de compréhension ont besoin de temps pour intégrer chaque idée. Une voix claire, un rythme régulier et un son de qualité profitent à tous.

Comment faire ?
- Avoir une élocution claire et un débit de parole mesuré, avec une seule personne qui parle à la fois.
- Laisser un certain laps de temps entre les phrases et les enchaînements d’idées.
- Éviter les ralentis ou les accélérés, et les interruptions par une publicité.
- Contrôler la qualité du son (volume ni trop fort, ni trop faible).
- Prévoir le sous-titrage incrusté, en utilisant une couleur claire sur fond sombre. Référence : charte relative à la qualité du sous-titrage à destination des personnes sourdes ou malentendantes (CSA, décembre 2011) : www.csa.fr/Television/Le-suivi-des-programmes/L-accessibilite-des-programmes/Charte-relative-a-la-qualite-du-sous-titrage-a-destination-des-personnes-sourdes-ou-malentendantes-Decembre-2011""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 30,
        texte:
            "Une seule personne intervient à la fois, son débit de parole est mesuré et son élocution est claire.",
        rep: "l’organisation de la prise de parole",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 30,
        texte: "J’ai prévu un sous-titrage incrusté.",
        rep: "un sous-titrage incrusté pour les supports audio et vidéo",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 30,
        texte:
            "J’ai laissé un certain laps de temps entre les phrases et les enchaînements d’idées.",
        rep: "des pauses entre les phrases dans les supports audio et vidéo",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 30,
        texte: "Il y a des ralentis et des accélérés.",
        rep: "un support audio et vidéo sans changement de rythme",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 30,
        texte:
            "Le volume est trop fort ou trop faible, ou le contenu est interrompu par une publicité.",
        rep: "un son de qualité, sans interruption publicitaire",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 30,
        texte: "Non concerné, pas de support audio ou vidéo déjà réalisé",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 31,
    nom: 'Q12',
    texte:
        "Pour permettre aux personnes empêchées de lire d’accéder aux informations détaillées sur les œuvres :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Lire de longs textes devant une œuvre est difficile, voire impossible, pour certaines personnes (troubles « dys », difficultés visuelles ou de concentration). Un contenu à écouter leur donne accès aux mêmes informations que les autres visiteurs.

Comment faire ?
- Proposer une alternative sonore (QR codes et audioguides) afin que les personnes empêchées de lire accèdent à des informations détaillées sur les œuvres.""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 31,
        texte: "Une alternative sonore est proposée (QR codes, audioguides).",
        rep: "une alternative sonore aux textes écrits (QR codes, audioguides)",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 31,
        texte:
            "Les informations détaillées sur les œuvres ne sont disponibles que par écrit.",
        rep: "une alternative sonore aux textes écrits (QR codes, audioguides)",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 31,
        texte: "Non concerné, pas d'œuvre",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 32,
    nom: 'Q13',
    texte: "Concernant les pictogrammes :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Un pictogramme de service dit ce que l’on propose à tous (« boucle magnétique à disposition »). Un pictogramme de handicap désigne les personnes et peut les stigmatiser. Mieux vaut montrer ce que l’on offre que qui l’on imagine servir.

Comment faire ?
- Utiliser des pictogrammes indiquant des services plutôt que des handicaps, ce qui serait stigmatisant, et toujours les associer à un texte.
- Des pictogrammes libres de droit sont disponibles sur le site du ministère de la Culture (taper « pictogrammes » dans le moteur de recherche de www.culturecommunication.gouv.fr). Ils peuvent aussi être créés par l’organisateur de l’évènement.""",
    conditionHandicapIds: [4, 6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 32,
        texte:
            "J’utilise des pictogrammes qui indiquent des services (boucle magnétique, accueil, restaurant…).",
        rep: "l’utilisation de pictogrammes indiquant des services",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 32,
        texte:
            "J’utilise des pictogrammes qui désignent des handicaps plutôt que des services.",
        rep:
            "l’utilisation de pictogrammes indiquant des services plutôt que des handicaps",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 32,
        texte:
            "J’utilise des pictogrammes libres de droit, ou créés par mes soins pour l’évènement.",
        rep:
            "l’utilisation de pictogrammes libres de droit ou créés pour l’évènement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 32,
        texte:
            "J’ai pris des images sur internet sans vérifier si elles sont libres de droit.",
        rep: "l’utilisation de pictogrammes libres de droit",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 32,
        texte: "Non concerné, je n'utilise pas de pictrogramme.",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 33,
    nom: 'Q14',
    texte:
        "Pendant l’évènement, pour diffuser les informations importantes (annonces, changements de programme) :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Une information donnée par un seul sens exclut une partie du public : les personnes sourdes ou malentendantes n’entendent pas l’annonce, les personnes aveugles ou malvoyantes ne lisent pas l’écran. Doubler chaque information (oral + écrit) est ce qu’on appelle le « double canal » : cela aide aussi tout le monde quand il y a du bruit.

Comment faire ?
- Afficher ou projeter à l’écrit toute annonce faite à l’oral (horaires, changements, consignes).
- Lire à voix haute les informations importantes affichées.
- Pour les consignes de sécurité, voir la question sur l’évacuation dans le thème « Lieu ».""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 33,
        texte: "Chaque annonce orale est aussi affichée ou projetée à l’écrit.",
        rep: "une information donnée à la fois à l’oral et à l’écrit",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 33,
        texte: "Certaines annonces ne sont données qu’à l’oral.",
        rep: "une information donnée à la fois à l’oral et à l’écrit",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 33,
        texte:
            "Ce qui est affiché à l’écran est aussi lu à voix haute pour les personnes qui ne le voient pas.",
        rep: "la lecture à voix haute des informations affichées",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 33,
        texte: "Non concerné, il n'y a paq d'annonce d'information importante",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 34,
    nom: 'Q15',
    texte:
        "Pour permettre aux personnes sourdes ou malentendantes d’accéder aux contenus audio :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Dans une salle, le bruit et l’écho gênent beaucoup les personnes appareillées. La boucle magnétique envoie directement le son de la sonorisation vers leur appareil auditif, sans bruit parasite. Mais elle n’aide que si elle est installée, branchée et connue de l’équipe.

Comment faire ?
- Équiper le lieu d’une boucle magnétique : un système d’ondes électromagnétiques diffusées dans le lieu, relié à la sonorisation.
- Savoir l’utiliser et la tester avant l’évènement. Les personnes équipées d’un appareil de correction auditive doivent le mettre sur la position T pour capter le champ magnétique.
- Pour les personnes non équipées, des casques récepteurs sont prêtés dans la Handibox (disponible à la mission Handicap et Inclusion de la commune nouvelle de Saint-Denis, qui donne aussi des informations sur son utilisation).
- S’appuyer sur le référentiel qualité des installations de boucles magnétiques diffusé par l’UNISDA : www.unisda.org/IMG/pdf/UNISDA_-_Referentiel_qualite_BM.pdf""",
    conditionHandicapIds: [3],
    conditionLieuIds: [1],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 34,
        texte:
            "Le lieu est équipé d’une boucle magnétique fonctionnelle, et je sais l’utiliser.",
        rep: "l’équipement du lieu avec une boucle magnétique",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 34,
        texte:
            "Le lieu n’est pas équipé d’une boucle magnétique, ou je ne sais pas s’il l’est.",
        rep: "l’installation d’une boucle magnétique dans le lieu",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 34,
        texte:
            "Le lieu est équipé d’une boucle magnétique, mais elle ne fonctionne pas.",
        rep:
            "le renouvellement ou le branchement correct de la boucle magnétique",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 34,
        texte:
            "Le lieu est équipé d’une boucle magnétique, mais je ne sais pas l’utiliser.",
        rep: "la formation à l’utilisation de la boucle magnétique",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 35,
    nom: 'Q16',
    texte:
        "Pour préparer le cadre d’intervention des participants lors d’un atelier :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Savoir à l’avance comment l’atelier se déroule rassure et permet à chacun de se préparer, notamment les personnes qui ont besoin de repères (handicap psychique ou cognitif) ou d’outils particuliers. Des règles de parole simples permettent à tous de suivre et de s’exprimer.

Comment faire ?
- Communiquer avec précision en direction des participants : cadre et déroulé de l’atelier, horaires, modalités de participation, outils mis à disposition.
- Exprimer votre propre démarche, vos objectifs, les étapes (voir aussi la question « se repérer dans le temps » pour le rythme et le planning visuel).
- Demander aux participants de respecter quelques règles : parler simplement, lentement, et répéter régulièrement si nécessaire.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 35,
        texte:
            "J’ai demandé aux participants de parler simplement, lentement, et de répéter si nécessaire.",
        rep: "des règles simples pour la prise de parole en atelier",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 35,
        texte:
            "J’ai communiqué le cadre de l’atelier : horaires, modalités de participation et outils mis à disposition.",
        rep: "la communication du cadre pour la participation à un atelier",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 35,
        texte:
            "J’ai exprimé ma propre démarche, mes objectifs et les étapes de l’atelier.",
        rep:
            "l’explication de la démarche, des objectifs et des étapes de l’atelier",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 35,
        texte:
            "J’ai communiqué le cadre avec l’horaire, mais je n’ai pas donné plus d’informations.",
        rep: "toutes les informations sur le cadre d’un atelier",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 35,
        texte:
            "Je n’ai communiqué aucun cadre (modalités de participation, outils mis à disposition…).",
        rep: "des informations sur le cadre et le déroulé d’un atelier",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 36,
    nom: 'Q17',
    texte: "Pour préparer le matériel et les supports d’un atelier :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Sur grand écran, tout le groupe suit au même rythme et le texte est agrandi ; un document papier oblige à le tenir, à tourner les pages, à chercher où l’on en est. Un support sobre et homogène permet de se concentrer sur le contenu plutôt que sur la forme.

Comment faire ?
- Utiliser un matériel et des supports adaptés : privilégier les présentations (PowerPoint) sur grand écran, préférables aux documents papier, sauf demande des participants.
- Respecter les règles de base : police sans empattement facile à lire (de type Arial, par exemple), mise en page et design allégés, homogénéité des couleurs et des styles.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 36,
        texte:
            "Je privilégie les présentations numériques (PowerPoint, par exemple) projetées sur grand écran.",
        rep:
            "la préférence pour les documents numériques plutôt que papier, sauf demande des participants",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 36,
        texte:
            "J’utilise surtout des documents papier, sans présentation sur grand écran.",
        rep:
            "la préférence pour les documents numériques plutôt que papier lors des ateliers",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 36,
        texte:
            "J’utilise une police sans empattement facile à lire, une mise en page allégée, et des couleurs et des styles homogènes.",
        rep: "le respect d’une mise en page allégée et facile à lire",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 36,
        texte:
            "La mise en page est chargée, ou la police est difficile à lire.",
        rep:
            "l’importance de respecter une mise en page allégée et facile à lire",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 37,
    nom: 'Q18',
    texte:
        "Pour aider les participants à se repérer dans le temps lors d’un atelier :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Le temps est une notion abstraite : ne pas savoir ce qui va se passer, ni combien de temps cela va durer, est source d’angoisse pour beaucoup de personnes avec des TND. Montrer le déroulé et le rythme donne des repères à tout le monde, y compris à celles et ceux qui n’ont pas de difficulté particulière.

Comment faire ?
- Préciser le rythme de l’activité que vous allez animer : repérage dans le temps, gestion de l’attention, de l’énergie et de la variété des compétences de chacun.
- Rythmer l’activité par un découpage très clair et partageable des objectifs, du parcours lui-même et des séquences, pour que chacun puisse se repérer dans le temps (fil d’Ariane).
- Présenter un planning visuel avec toutes les étapes de l’activité, de façon à fixer des repères dans le temps pour tout le monde, et s’y référer à la fin de chaque étape.
- Utiliser un minuteur pour aider les personnes à se repérer dans le temps.""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 37,
        texte:
            "J’ai précisé le rythme de l’activité (repérage dans le temps, gestion de l’attention et de l’énergie, variété des compétences de chacun).",
        rep: "l’indication du rythme de l’activité",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 37,
        texte:
            "J’ai découpé l’activité de façon très claire et partageable (objectifs, parcours, séquences), comme un fil d’Ariane.",
        rep: "un découpage clair et partageable de l’activité",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 37,
        texte:
            "Je présente un planning visuel avec toutes les étapes, et je m’y réfère à la fin de chaque étape.",
        rep: "un planning visuel des étapes de l’activité",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 37,
        texte:
            "J’utilise un minuteur pour aider les participants à se repérer dans le temps.",
        rep: "l’utilisation d’un minuteur",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 37,
        texte:
            "Les participants découvrent les étapes au fur et à mesure, sans repère sur la durée ni sur la suite.",
        rep: "des repères dans le temps pour tous les participants",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 38,
    nom: 'Q19',
    texte:
        "Pour m’assurer de la bonne compréhension d’une personne en situation de handicap mental ou cognitif :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Une personne peut répondre « oui » par politesse, par crainte de déranger ou pour ne pas se sentir en difficulté, sans avoir compris. La question « Qu’est-ce que vous avez compris ? » l’invite à reformuler avec ses mots : on vérifie alors vraiment la compréhension.

Comment faire ?
- Avec les personnes en situation de handicap mental, s’assurer de la bonne compréhension en demandant « Qu’est-ce que vous avez compris ? » plutôt que « Est-ce que vous avez compris ? ».
- Si la reformulation montre une incompréhension, reprendre l’explication avec d’autres mots, plus simples.""",
    conditionHandicapIds: [4, 6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 38,
        texte: "Je demande « Qu’est-ce que vous avez compris ? ».",
        rep:
            "s’assurer de la compréhension des personnes en situation de handicap mental ou cognitif",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 38,
        texte: "Je demande « Est-ce que vous avez compris ? ».",
        rep:
            "s’assurer de la compréhension des personnes en situation de handicap mental ou cognitif",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 38,
        texte:
            "Je considère que la personne a compris si elle hoche la tête ou répond « oui ».",
        rep:
            "une vérification réelle de la compréhension, et pas seulement un « oui »",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 39,
    nom: 'Q20',
    texte: "Après le déroulement de l’évènement :",
    categorieId: 2,
    preconisation: """Pourquoi c’est important ?
Les visiteurs sont les mieux placés pour dire ce qui a fonctionné ou non. Leurs retours, chiffrés et détaillés, permettent d’améliorer l’évènement suivant, et la mission Handicap et Inclusion peut aider à enrichir et adapter l’offre.

Comment faire ?
- Évaluer la satisfaction des visiteurs de manière quantitative (questionnaire chiffré) et qualitative (commentaires, échanges), en posant une question précise sur l’accessibilité. Contacter la mission handicap pour créer et envoyer le questionnaire aux personnes concernées.
- Prendre ponctuellement contact avec la mission Handicap et Inclusion de la commune nouvelle de Saint-Denis pour enrichir et adapter l’offre à destination des personnes en situation de handicap.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 39,
        texte:
            "J’ai évalué le degré de satisfaction des usagers, de manière quantitative et qualitative.",
        rep: "l’évaluation de la satisfaction des visiteurs",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 39,
        texte:
            "Je prends ponctuellement contact avec la mission Handicap et Inclusion de la commune nouvelle de Saint-Denis pour enrichir et adapter mon offre.",
        rep:
            "la prise de contact avec la mission Handicap et Inclusion de la commune nouvelle de Saint-Denis",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 39,
        texte:
            "Je n’ai pas demandé de retour aux visiteurs sur l’accessibilité de l’évènement.",
        rep:
            "la demande d’un retour des visiteurs sur l’accessibilité de l’évènement",
        catRep: 'Pas bien',
      ),
    ],
  ),
  // =========================
  // ATTITUDES, PARTICIPATION (categorieId: 3)
  // =========================
  QuestionItem(
    id: 40,
    nom: 'Q1',
    texte:
        "Au niveau des personnes impliquées dans l’accessibilité du projet :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Sans personne qui porte le sujet, l’accessibilité devient « l’affaire de tous », donc de personne. Un référent coordonne et suit la démarche. Le responsable de la sécurité doit y être associé, car l’accessibilité est aussi une démarche de mise en sécurité des publics. Enfin, les équipes de terrain sont le visage de l’évènement : formées, elles savent réagir simplement et sans gêne.

Comment faire ?
- Nommer au sein de l’équipe un chef de projet accessibilité pour coordonner la démarche et suivre la méthodologie.
- Associer le responsable de la sécurité à la démarche d’accessibilité, sur toutes les étapes de la chaîne de l’évènement.
- Prévoir une formation sur l’accessibilité universelle pour les employés et les bénévoles.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 40,
        texte: "J’ai nommé un référent accessibilité pour l’évènement.",
        rep: "la nomination d’un référent accessibilité pour l’évènement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 40,
        texte: "Je n’ai pas nommé de référent accessibilité.",
        rep: "la nomination d’un référent accessibilité",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 40,
        texte:
            "J’ai associé le responsable de la sécurité à la démarche d’accessibilité, à toutes les étapes.",
        rep:
            "l’association du responsable de la sécurité à la démarche d’accessibilité",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 40,
        texte:
            "Le responsable de la sécurité n’est pas associé à la démarche d’accessibilité.",
        rep:
            "l’association du responsable de la sécurité à la démarche d’accessibilité",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 40,
        texte:
            "J’ai prévu une formation à l’accessibilité universelle pour les employés et les bénévoles.",
        rep:
            "la formation des employés et des bénévoles à l’accessibilité universelle",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 40,
        texte:
            "Les employés et les bénévoles n’ont reçu aucune formation à l’accessibilité.",
        rep:
            "la formation des employés et des bénévoles à l’accessibilité universelle",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 41,
    nom: 'Q2',
    texte: "Lors de la démarche de mise en accessibilité de mon évènement :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Les personnes concernées sont les mieux placées pour connaître leurs besoins. Les consulter permet de vérifier que vos choix d’aménagement sont pertinents, et d’éviter des aménagements coûteux qui ne répondent pas aux besoins réels.

Comment faire ?
- Intégrer à la démarche des personnes en situation de handicap et, éventuellement, des représentants associatifs et professionnels du handicap ou des pôles ressources, afin de nourrir votre réflexion et de vérifier la pertinence de vos choix.
- Contacter les associations pour obtenir leurs avis et leurs conseils, par exemple : APF France handicap (www.apf-francehandicap.org) ; UNAFAM, pour le handicap psychique (www.unafam.org, infos@unafam.org, 01 53 06 30 43) ; UNAPEI, pour le handicap mental (www.unapei.org, public@unapei.org, 01 44 85 50 50) ; UNISDA, pour la déficience auditive (www.unisda.org, contact@unisda.org, 01 44 07 22 59) ; AVH – Association Valentin Haüy, pour la déficience visuelle (www.avh.asso.fr).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 41,
        texte:
            "J’ai consulté des personnes en situation de handicap, par exemple via des collectifs ou des associations.",
        rep:
            "la consultation de personnes en situation de handicap lors de l’organisation de l’évènement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 41,
        texte:
            "J’ai contacté des associations de personnes en situation de handicap pour obtenir leurs avis et leurs conseils.",
        rep:
            "le contact des associations de personnes en situation de handicap pour avoir leurs avis",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 41,
        texte: "Je n’ai pas fait d’analyse des besoins.",
        rep: "la réalisation d’une analyse des besoins",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 41,
        texte:
            "J’ai réalisé une analyse des besoins sans prendre l’avis de personnes en situation de handicap.",
        rep:
            "la réalisation d’une analyse des besoins avec l’avis de personnes en situation de handicap",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 41,
        texte:
            "Je n’ai contacté aucune association de personnes en situation de handicap.",
        rep:
            "le contact des associations de personnes en situation de handicap pour avoir leurs avis",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 42,
    nom: 'Q3',
    texte:
        "Pour communiquer et interagir avec les visiteurs en situation de handicap :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Un handicap ne se voit pas toujours, et on ne sait pas comment l’autre reçoit ce que l’on dit. Une attitude respectueuse, patiente et simple met tout le monde à l’aise, et profite à tous les visiteurs, avec ou sans handicap.

Comment faire ?
- Réserver un accueil respectueux : discours clair, pas trop rapide, non condescendant, avec de la patience. Vouvoyer sans infantiliser.
- Prendre le temps d’écouter le besoin sans interrompre le visiteur ; parler lentement, répéter ou faire répéter si nécessaire, et poser des questions précises plutôt qu’ouvertes.
- Être attentif aux expressions et aux signes émis par chacun.
- Rendre le personnel d’accueil identifiable et repérable (pictogramme sur un vêtement, par exemple).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 42,
        texte: "J’adopte une attitude respectueuse et non condescendante.",
        rep: "l’attitude respectueuse et non condescendante",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 42,
        texte:
            "Je parle lentement, et je répète ou je fais répéter si nécessaire.",
        rep: "répéter ou faire répéter",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 42,
        texte: "Je pose des questions précises, pas trop ouvertes.",
        rep: "poser des questions précises plutôt qu’ouvertes",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 42,
        texte:
            "Je prends le temps d’écouter le besoin du visiteur, sans lui couper la parole.",
        rep: "écouter le besoin du visiteur sans l’interrompre",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 42,
        texte:
            "Je suis pressé : je parle trop vite, je ne suis pas patient et je n’ai pas le temps de vérifier que mon discours est clair.",
        rep: "une attitude patiente et un discours clair",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 42,
        texte:
            "Je n’ai pas le temps d’être attentif aux expressions et aux signes émis par chacun.",
        rep: "l’attention portée aux expressions et aux signes de chacun",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 42,
        texte:
            "Le personnel d’accueil est identifiable (pictogramme sur un vêtement, par exemple).",
        rep: "un personnel d’accueil identifiable et repérable",
        catRep: 'Bien',
      ),
    ],
  ),
  QuestionItem(
    id: 43,
    nom: 'Q4',
    texte:
        "Pour adopter une attitude discrète, non envahissante et non infantilisante :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Les personnes en situation de handicap n’ont pas toujours envie d’être le centre de l’attention. Proposer son aide, c’est respectueux ; l’imposer ou parler à la place de la personne, c’est l’infantiliser. La bonne attitude : offrir son aide, laisser la personne décider, lui parler comme à n’importe quel autre visiteur.

Comment faire ?
- Proposer une aide concrète ; si la personne ne la souhaite pas, ne pas insister.
- Ne pas regarder avec attendrissement, ne pas dévisager, ne pas poser de question personnelle, limiter le contact physique (ne pas se sentir autorisé à toucher la personne) et ne pas la prendre en photo.
- Ne pas crier à la cantonade, par exemple « Attention, poussez-vous, une personne handicapée veut passer, elle est prioritaire ! ».
- Si la personne est accompagnée, s’adresser à elle pour tout ce qui la concerne (pas à son accompagnant, ni au chien guide à ses côtés), même si cela paraît plus compliqué ou plus lent, par exemple en cas de problème d’élocution.
- Si la personne émet un choix, le respecter sans le discuter.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 43,
        texte:
            "Je propose une aide concrète, mais je n’insiste pas en cas de refus.",
        rep: "proposer une aide en restant non envahissant",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 43,
        texte:
            "Je m’adresse à la personne en situation de handicap pour tout ce qui la concerne, et non à son accompagnant.",
        rep: "s’adresser directement à la personne concernée",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 43,
        texte:
            "Je respecte les choix exprimés par la personne, sans les discuter.",
        rep: "respecter les choix de la personne",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 43,
        texte:
            "Je ne pose pas de question personnelle, je limite le contact physique et je ne photographie pas la personne.",
        rep: "rester respectueux de l’intimité de la personne",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 43,
        texte:
            "Je ne regarde pas la personne avec attendrissement, et je ne la dévisage pas.",
        rep: "ne pas regarder avec attendrissement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 43,
        texte:
            "Je m’adresse à l’accompagnant (ou, au moins en partie, à lui) parce que c’est plus simple.",
        rep: "s’adresser directement à la personne concernée",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 43,
        texte:
            "J’attire l’attention du public sur la personne (par exemple en criant « Poussez-vous, une personne handicapée veut passer, elle est prioritaire ! »).",
        rep:
            "ne pas attirer l’attention sur la personne en situation de handicap",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 44,
    nom: 'Q5',
    texte:
        "Particulièrement pour communiquer avec les visiteurs sourds ou malentendants :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Beaucoup de personnes sourdes ou malentendantes s’aident de la lecture labiale (lire sur les lèvres) et des expressions du visage. Exagérer l’articulation déforme les mots et complique la lecture : mieux vaut parler normalement, face à la personne.

Comment faire ?
- Bien parler face à la personne, le visage correctement éclairé, sans exagérer l’articulation.
- Se munir d’un papier et d’un crayon pour préciser certaines indications.""",
    conditionHandicapIds: [3],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 44,
        texte:
            "Je parle face à la personne, et mon visage est correctement éclairé.",
        rep: "se placer face à la personne sourde ou malentendante",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 44,
        texte:
            "Je parle sans regarder la personne, ou mon visage est dans l’ombre.",
        rep: "se placer face à la personne, le visage éclairé",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 44,
        texte:
            "J’utilise un papier et un crayon pour préciser certaines indications.",
        rep:
            "la mise à disposition de papier et de crayon pour communiquer avec les personnes sourdes ou malentendantes",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 44,
        texte: "J’exagère mon articulation.",
        rep:
            "l’absence d’exagération de l’articulation avec les personnes sourdes ou malentendantes",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 45,
    nom: 'Q6',
    texte:
        "Particulièrement pour communiquer avec les visiteurs en situation de handicap psychique :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Pour une personne en situation de handicap psychique, l’inconnu peut générer de l’angoisse. Savoir à l’avance comment l’évènement se déroule, où sont les sorties et les secours, et à qui s’adresser en cas de difficulté permet de rester à l’aise et de participer.

Comment faire ?
- Préciser les conditions de déroulement de l’évènement.
- Mentionner où sont les entrées, les sorties et les postes de secours.
- Préciser qui sont les personnes relais sur place.""",
    conditionHandicapIds: [5],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 45,
        texte: "J’indique les conditions de déroulement de l’évènement.",
        rep: "l’indication du déroulé de l’évènement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 45,
        texte:
            "Je mentionne où sont les entrées, les sorties et les postes de secours.",
        rep: "l’indication des entrées, des sorties et des postes de secours",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 45,
        texte: "Je précise qui sont les personnes relais sur place.",
        rep: "l’indication des personnes relais lors de l’évènement",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 45,
        texte: "Je ne précise pas qui sont les personnes relais sur place.",
        rep:
            "la présentation des personnes relais aux personnes en situation de handicap psychique",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 46,
    nom: 'Q7',
    texte:
        "Particulièrement pour communiquer avec les visiteurs en situation de handicap mental :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Les personnes en situation de handicap mental ont besoin de temps pour comprendre. Les phrases longues, les tournures négatives et les mots abstraits compliquent la compréhension ; un exemple concret ou une image l’aide.

Comment faire ?
- Prendre son temps et être disponible, ne pas hésiter à répéter les phrases.
- Donner des explications concrètes et imagées, avec des phrases simples, sur un ton affirmatif.""",
    conditionHandicapIds: [4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 46,
        texte:
            "Je prends mon temps et je me montre disponible, et je n’hésite pas à répéter mes phrases.",
        rep:
            "l’attitude patiente avec les visiteurs en situation de handicap mental",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 46,
        texte: "Je donne des explications concrètes et imagées.",
        rep:
            "l’utilisation d’explications concrètes et imagées avec les personnes en situation de handicap mental",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 46,
        texte: "J’utilise des phrases complexes, avec des tournures négatives.",
        rep:
            "l’utilisation de phrases simples, de forme affirmative, avec les personnes en situation de handicap mental",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 47,
    nom: 'Q8',
    texte:
        "Particulièrement pour communiquer et interagir avec les visiteurs à mobilité réduite :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Parler debout à une personne assise l’oblige à lever la tête, ce qui est inconfortable et peut être vécu comme une posture de supériorité. De plus, un fauteuil, une canne ou des béquilles prennent de la place : un passage encombré peut gêner, voire faire tomber.

Comment faire ?
- Se mettre à leur hauteur avant de leur adresser la parole.
- Veiller à ne pas gêner leur déambulation, ni à les blesser.""",
    conditionHandicapIds: [1],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 47,
        texte: "Je me place à leur hauteur avant de leur adresser la parole.",
        rep:
            "se placer à la hauteur des personnes en situation de handicap moteur pour leur parler",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 47,
        texte: "Je me place debout face à eux, sans me mettre à leur hauteur.",
        rep:
            "éviter la posture debout face aux personnes en situation de handicap moteur",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 47,
        texte:
            "Je fais attention à ne pas gêner leur déambulation, ni à les blesser.",
        rep:
            "l’adaptation de l’espace pour ne pas gêner la déambulation des personnes en situation de handicap moteur",
        catRep: 'Bien',
      ),
    ],
  ),
  QuestionItem(
    id: 48,
    nom: 'Q9',
    texte:
        "Particulièrement pour communiquer avec les visiteurs ayant une déficience visuelle :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Une personne aveugle ou malvoyante ne voit pas toujours qui lui parle, ni quand on s’éloigne : elle peut continuer à parler seule. Être saisie par le bras sans prévenir est aussi déstabilisant. Se présenter, demander et prévenir sont des gestes simples qui rassurent.

Comment faire ?
- Se présenter et décliner son identité.
- Proposer son bras pour un accompagnement, mais ne pas le faire sans autorisation.
- Prévenir la personne lorsqu’on la quitte.""",
    conditionHandicapIds: [2],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 48,
        texte: "Je me présente et je décline mon identité.",
        rep:
            "la déclinaison de son identité face à une personne aveugle ou malvoyante",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 48,
        texte: "Je préviens la personne quand je la quitte.",
        rep:
            "le fait de prévenir une personne aveugle ou malvoyante quand on la quitte",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 48,
        texte:
            "Je propose mon bras pour accompagner la personne, et seulement si elle est d’accord.",
        rep:
            "la demande d’autorisation avant de guider une personne aveugle ou malvoyante",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 48,
        texte:
            "Je lui prends le bras pour la guider, sans forcément lui demander son autorisation.",
        rep:
            "la demande d’autorisation d’une personne aveugle ou malvoyante avant de la guider",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 49,
    nom: 'Q10',
    texte:
        "Particulièrement pour communiquer avec les visiteurs avec des troubles du neurodéveloppement (TND) :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Les troubles du neurodéveloppement (TND) regroupent notamment l’autisme, les troubles « dys », le TDAH ou le trouble du développement intellectuel. Certaines personnes ont des troubles de la communication (dysphasie, par exemple) : leur parole est difficile à comprendre, à produire ou très fatigante. D’autres moyens que la parole existent pour échanger, et il suffit parfois de les proposer.

Comment faire ?
- Utiliser, avec les personnes avec des troubles de la communication (dysphasiques), la Communication Alternative Améliorée (CAA) : un système de communication, de stratégies et d’outils (pictogrammes, images…) qui remplace ou complète la parole naturelle.
- Pour l’écoute sans interruption et la limitation du contact physique, voir les questions « communiquer et interagir » et « attitude discrète ».""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 49,
        texte:
            "Avec les personnes qui ont des troubles de la communication (dysphasie), j’utilise la Communication Alternative Améliorée (CAA).",
        rep:
            "l’utilisation de la CAA avec les personnes ayant des troubles de la communication",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 49,
        texte:
            "Je ne propose aucun outil de communication alternative aux personnes qui ont des troubles de la communication.",
        rep: "l’utilisation de la Communication Alternative Améliorée",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 50,
    nom: 'Q11',
    texte:
        "Dans les différents lieux de l’évènement (dont les stands de nourriture) :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Un chien d’assistance n’est pas un animal de compagnie : il prolonge l’autonomie de son maître. Il peut aider une personne aveugle (chien guide), mais aussi une personne en fauteuil roulant ou sourde. Un refus d’accès, ou des participants qui le sollicitent ou s’en effraient, prive la personne de son aide.

Comment faire ?
- Autoriser les chiens guides et d’assistance dans tous les lieux de l’évènement, y compris les stands d’alimentation, quel que soit le handicap de leur propriétaire (la loi l’autorise dans les lieux ouverts au public).
- Sensibiliser les participants : ne pas caresser le chien, ne pas le distraire, ne pas lui donner à manger, car il travaille.
- Prévoir de la place pour le chien (voir, dans le thème « Lieu », la question sur les sièges).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 50,
        texte:
            "J’autorise les chiens d’assistance, quel que soit le handicap de leur propriétaire, et j’ai sensibilisé les participants.",
        rep:
            "la sensibilisation des participants à l’autorisation des chiens d’assistance",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 50,
        texte:
            "J’autorise les chiens d’assistance, quel que soit le handicap de leur propriétaire, mais je n’ai pas sensibilisé les participants.",
        rep:
            "l’importance de sensibiliser les participants à l’autorisation des chiens d’assistance",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 50,
        texte:
            "J’autorise uniquement les chiens d’assistance qui accompagnent des personnes aveugles ou malvoyantes.",
        rep:
            "l’autorisation des chiens d’assistance pour tous les types de handicap",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 50,
        texte: "Je n’autorise pas les chiens d’assistance.",
        rep:
            "l’autorisation des chiens d’assistance, même dans les stands de nourriture",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 51,
    nom: 'Q12',
    texte:
        "J’ai donné des consignes aux animateurs et aux intervenants, dont :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Les personnes sourdes ou malentendantes suivent grâce à la lecture sur les lèvres : si plusieurs personnes parlent en même temps, ou si un micro cache la bouche, elles perdent le fil. Un texte ou un plan affiché aide aussi les personnes qui ont besoin de temps pour comprendre.

Comment faire ?
- Demander aux intervenants de prendre la parole les uns après les autres, sans interférence, face à la salle, sans cacher le mouvement de leurs lèvres derrière un micro.
- Demander aux intervenants qui sont dans le public de se placer face à celui-ci avant d’intervenir.
- Pour les manifestations dont le contenu peut être maîtrisé en amont (interventions préparées à l’avance), prévoir l’affichage à l’écran du texte des interventions ou du plan le plus détaillé possible, et/ou une distribution sur papier.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 51,
        texte:
            "Les intervenants prennent la parole les uns après les autres, sans parler en même temps.",
        rep:
            "donner la consigne aux intervenants de ne pas parler en même temps qu’un autre",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 51,
        texte: "Les intervenants peuvent parler en même temps.",
        rep:
            "donner la consigne aux intervenants de ne pas parler en même temps qu’un autre",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 51,
        texte:
            "Les intervenants parlent face à la salle, sans cacher le mouvement de leurs lèvres derrière le micro.",
        rep:
            "donner la consigne aux animateurs de ne pas cacher le mouvement des lèvres avec le micro",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 51,
        texte:
            "Quand la prise de parole est préparée en amont, le texte des interventions ou un plan détaillé est affiché à l’écran et/ou distribué sur papier.",
        rep:
            "la prévision d’un affichage ou d’un plan détaillé pour l’intervenant",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 51,
        texte:
            "Quand la prise de parole est préparée en amont, rien n’est affiché ni distribué.",
        rep: "la prévision, si possible, d’un affichage pour l’intervenant",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 51,
        texte: "Non concerné, il n'y a ni intervenant, ni animateur",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 52,
    nom: 'Q13',
    texte:
        "Pour garantir l’accès aux estrades et aux podiums aux participants en situation de handicap :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Un intervenant en situation de handicap doit pouvoir monter sur scène comme les autres. Un accès par un autre côté, souvent à l’arrière, l’isole et le désigne comme un cas à part. Un bord de scène bien contrasté évite les chutes aux personnes malvoyantes.

Comment faire ?
- Contraster visuellement à 70 % le bord de la scène sur une largeur d’au moins 15 cm (avec un scotch de couleur, par exemple).
- Proposer un cheminement praticable et repérable sur le parcours d’accès : accès balisé et aménagé (1,40 m de large, pente inférieure à 5 %, dévers inférieur à 2 %), avec des espaces de manœuvre permettant de faire demi-tour en fauteuil roulant (1,50 m de large).
- Permettre l’accès à la scène du même côté que les personnes valides.
- Faciliter l’accès aux scènes ou aux estrades à l’aide de rampes d’accès ou de plateformes élévatrices.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [2],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 52,
        texte:
            "Le bord de la scène est contrasté visuellement à 70 % sur une largeur d’au moins 15 cm.",
        rep: "le contraste visuel du bord de scène",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 52,
        texte: "Le bord de la scène n’est pas contrasté visuellement.",
        rep: "le contraste visuel du bord de scène",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 52,
        texte:
            "Le chemin jusqu’aux estrades est balisé, avec une pente inférieure à 5 % et des espaces de manœuvre de 1,50 m minimum.",
        rep: "un cheminement praticable et repérable pour accéder aux estrades",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 52,
        texte:
            "L’accès à la scène, pour tout ou partie des intervenants en situation de handicap, ne se fait pas du même côté que pour les autres.",
        rep:
            "un accès aux estrades du même côté pour les personnes en situation de handicap et les autres",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 52,
        texte:
            "Certains intervenants en situation de handicap ne peuvent pas accéder aux estrades et aux podiums.",
        rep:
            "un accès possible à l’estrade pour tous les intervenants en situation de handicap",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 52,
        texte:
            "Des rampes d’accès ou des plateformes élévatrices facilitent l’accès aux scènes ou aux estrades.",
        rep:
            "des rampes d’accès ou des plateformes élévatrices pour accéder aux scènes",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 52,
        texte:
            "Quand la prise de parole est préparée en amont, rien n’est affiché ni distribué.",
        rep: "la prévision, si possible, d’un affichage pour l’intervenant",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 8,
        questionId: 52,
        texte: "Non concerné, il n'y a ni estrade ni podium",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 53,
    nom: 'Q14',
    texte:
        "Au niveau des équipements informatiques de médiation et d’expression :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Un poste informatique n’est pas évident pour tous : certaines personnes ont besoin d’aide pour le prendre en main (handicap moteur, visuel, cognitif, ou simple manque d’habitude). Sans assistance, l’équipement existe mais n’est pas utilisable.

Comment faire ?
- Proposer un accompagnement personnalisé sur le poste informatique.
- Prévoir qu’un animateur soit disponible pour assister les personnes pendant l’utilisation.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 53,
        texte: "Il n’y a pas d’équipement informatique à disposition.",
        rep: "",
        catRep: 'Neutre',
      ),
      PropositionItem(
        id: 2,
        questionId: 53,
        texte:
            "Il y a un équipement informatique à disposition, et un animateur peut proposer une assistance lors de son utilisation.",
        rep: "une assistance pour l’utilisation d’un équipement informatique",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 53,
        texte:
            "Il y a un équipement informatique à disposition, mais aucun animateur ne peut proposer une assistance.",
        rep:
            "l’importance de proposer une assistance pour l’utilisation d’un équipement informatique",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 54,
    nom: 'Q15',
    texte:
        "Lors d’un atelier, pour limiter les risques d’autocensure et favoriser les conditions d’expression :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Quand on se sent mal à l’aise, on se tait : c’est l’autocensure. Un lieu calme, des règles de parole connues de tous et des participants qui savent qui est qui mettent chacun en confiance et rendent les échanges plus équitables.

Comment faire ?
- Contrôler l’environnement : un lieu de réunion calme, pour ne pas perturber les différentes perceptions, et aux couleurs apaisantes.
- Avant le début de la réunion, fixer avec les participants en situation de handicap les règles de prise de parole, et expliquer ces modalités aux autres participants.
- Présenter l’objet de la réunion en expliquant la place et le rôle de chacun.
- Inviter chaque participant à placer un écriteau avec son prénom, son nom et sa fonction, et/ou distribuer un listing.
- Ne pas omettre le tour de table pour se présenter les uns aux autres.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 54,
        texte:
            "Le lieu de l’atelier est plutôt calme, et les couleurs sont apaisantes.",
        rep: "le contrôle de l’environnement de l’atelier",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 54,
        texte:
            "J’ai fixé en amont, avec les participants en situation de handicap, les règles de prise de parole, et je les ai expliquées aux autres participants.",
        rep: "fixer les règles de prise de parole pour l’atelier en amont",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 54,
        texte: "Je n’ai pas fixé les règles de prise de parole en amont.",
        rep: "fixer les règles de prise de parole pour l’atelier en amont",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 54,
        texte:
            "J’ai présenté l’objet de la réunion en expliquant la place et le rôle de chacun.",
        rep: "la présentation de l’objet de la réunion",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 54,
        texte:
            "J’ai proposé un tour de table pour que chacun se présente (nom, prénom, fonction).",
        rep: "proposer un tour de table pour se présenter",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 54,
        texte:
            "Chaque participant a un écriteau, ou je distribue un listing avec prénom, nom et fonction.",
        rep: "des écriteaux ou un listing pour identifier les participants",
        catRep: 'Bien',
      ),
    ],
  ),
  QuestionItem(
    id: 55,
    nom: 'Q16',
    texte: "Pour animer un atelier avec des participants avec TND :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Les personnes avec des TND participent mieux quand l’activité est courte, variée, concrète et qu’on leur laisse la main : « faire à leur place » prive de l’expérience et de la confiance en soi. Pouvoir s’éloigner un peu du groupe permet de souffler sans quitter l’atelier.

Comment faire ?
- Privilégier des activités courtes et variées sur plusieurs séances, avec les accompagnants, pour créer du lien (coconstruction).
- Malgré les éventuelles difficultés, ne pas faire à la place des participants.
- Prévoir des assises un peu à l’écart du groupe.
- Pour présenter le déroulé et le rythme de l’atelier, voir la question « se repérer dans le temps » du thème « Communication ».
- Pour les mallettes multisensorielles, voir la question sur les dispositifs de médiation.""",
    conditionHandicapIds: [6],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 55,
        texte:
            "Je privilégie des activités courtes et variées sur plusieurs séances, avec les accompagnants, pour créer du lien (coconstruction).",
        rep:
            "des activités courtes et variées sur plusieurs séances, avec les accompagnants",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 55,
        texte:
            "Malgré les difficultés éventuelles, je ne fais pas à la place des participants.",
        rep: "ne pas faire à la place des participants",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 55,
        texte:
            "Pour aller plus vite, je fais à la place des participants quand ils sont en difficulté.",
        rep: "ne pas faire à la place des participants",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 55,
        texte: "Des assises sont prévues un peu à l’écart du groupe.",
        rep: "des assises un peu à l’écart du groupe",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 55,
        texte:
            "Tous les participants sont installés au même endroit, sans possibilité de s’éloigner du groupe.",
        rep: "des assises un peu à l’écart du groupe",
        catRep: 'Pas bien',
      ),
    ],
  ),
  QuestionItem(
    id: 56,
    nom: 'Q17',
    texte: "Parmi les dispositifs de médiation utilisés :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Toucher, écouter, échanger : plusieurs sens permettent à chacun de découvrir une œuvre par le canal qui lui convient (personnes aveugles ou malvoyantes, personnes qui comprennent mieux en manipulant…). Ces approches enrichissent aussi l’expérience de tous les visiteurs.

Comment faire ?
- Faire découvrir l’œuvre en faisant appel aux différents sens : toucher les costumes, la matière d’une œuvre d’art…
- Multiplier les objets à toucher (objets originaux, reproductions, maquettes) et les images en relief.
- Développer des mallettes multisensorielles : utiliser images, musiques, sons, objets à toucher pour faire des liens avec votre propos et amener des questionnements, dans le but de favoriser l’expression de soi.
- Proposer des rencontres avec l’équipe artistique.
- Prévoir des gants en vinyle ou autre matière pour toucher les œuvres : cela protège les œuvres et fait accepter ce « privilège » aux autres visiteurs, qui n’ont pas ce droit.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [1, 2],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 56,
        texte:
            "Je fais découvrir l’œuvre en faisant appel à différents sens (toucher, écoute…).",
        rep: "faire découvrir l’œuvre via différents sens",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 56,
        texte: "La découverte de l’œuvre passe uniquement par la vue.",
        rep: "faire découvrir l’œuvre via différents sens",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 56,
        texte:
            "Je multiplie les objets à toucher (originaux, reproductions, maquettes) et les images en relief.",
        rep: "la multiplication des objets à toucher et des images en relief",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 56,
        texte:
            "Je développe des mallettes multisensorielles (images, musiques, sons, objets à toucher) pour faire des liens avec mon propos et favoriser l’expression de soi.",
        rep:
            "des mallettes multisensorielles pour favoriser l’expression de soi",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 56,
        texte: "Je propose des rencontres avec l’équipe artistique.",
        rep: "les rencontres avec l’équipe artistique",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 56,
        texte:
            "Je prévois des gants en vinyle ou en autre matière pour toucher les œuvres.",
        rep: "prévoir des gants pour toucher les œuvres",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 56,
        texte: "Non concerné, pas de dispositif de médiation prévu",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 57,
    nom: 'Q18',
    texte:
        "Pour rendre une scénographie accessible au niveau sonore (expositions, spectacles, concerts, etc.) :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Une personne sourde ou malentendante perçoit une partie de la musique et du spectacle grâce aux vibrations : plus elle est proche de la scène ou des enceintes, mieux elle les ressent.

Comment faire ?
- Contrôler l’environnement sonore : proposer un placement à un niveau suffisant par rapport à la scène, afin de permettre la perception des vibrations des instruments (par exemple près de l’orchestre, pas trop éloigné des enceintes).""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 57,
        texte:
            "Je place la personne assez près de la scène et des enceintes, si elle le souhaite.",
        rep: "le placement de la personne près de la scène et des enceintes",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 57,
        texte:
            "Je place la personne face à la scène, sans me soucier de sa distance par rapport à la scène et aux enceintes.",
        rep: "le placement de la personne près de la scène et des enceintes",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 57,
        texte: "Non concerné, pas d'exposision ou de scénographie",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 58,
    nom: 'Q19',
    texte:
        "Pour rendre une scénographie accessible au niveau visuel (expositions, spectacles, concerts, etc.) :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Beaucoup de visiteurs malvoyants voient une partie de ce qui les entoure : un éclairage suffisant, des contrastes nets et peu de couleurs leur permettent de repérer, d’identifier et de lire. Du recul permet d’utiliser son champ visuel ou des aides optiques (jumelles, monoculaires).

Comment faire ?
- Contrôler l’environnement visuel : utiliser des couleurs contrastées, en nombre restreint.
- Éclairer les œuvres et les textes présentés.
- Donner toujours la possibilité d’un recul suffisant pour permettre l’utilisation du champ visuel, de jumelles ou de monoculaires.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 58,
        texte: "J’utilise un petit nombre de couleurs contrastées.",
        rep:
            "l’utilisation d’un petit nombre de couleurs contrastées pour la scénographie",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 58,
        texte: "Les œuvres et les textes présentés sont éclairés.",
        rep: "l’éclairage des œuvres et des textes présentés",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 58,
        texte: "Ma scénographie n’a pas besoin d’éclairage particulier.",
        rep: "l’éclairage des œuvres et des textes présentés",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 58,
        texte:
            "Le spectateur peut prendre un recul suffisant pour utiliser son champ visuel, des jumelles ou un monoculaire.",
        rep: "un recul possible dans le champ visuel de la scénographie",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 58,
        texte:
            "Le spectateur ne peut pas prendre de recul pour voir l’ensemble.",
        rep: "un recul possible dans le champ visuel de la scénographie",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 58,
        texte: "Non concerné, pas d'exposision ou de scénographie",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
  QuestionItem(
    id: 59,
    nom: 'Q20',
    texte:
        "Pour rendre la scénographie accessible, j’adopte des présentations adaptées :",
    categorieId: 3,
    preconisation: """Pourquoi c’est important ?
Un panneau trop haut est illisible pour une personne assise ou de petite taille ; trop bas, il est difficile à lire pour une personne qui ne peut pas se pencher. Une rambarde ou un fil au sol devant un tableau empêche de s’approcher, ce qui compte beaucoup pour les personnes malvoyantes.

Comment faire ?
- Placer les objets ou les panneaux de façon ordonnée, ni trop haut, ni trop bas, et de façon aérée.
- Éviter que la sécurisation des œuvres n’empêche l’accès à celles-ci (par exemple : éviter les rambardes ou les fils au sol devant les tableaux).
- S’il y a une salle d’exposition : installer les œuvres à une hauteur accessible pour les personnes assises ou de petite taille.""",
    conditionHandicapIds: [1, 2, 3, 4],
    conditionLieuIds: [1, 2, 3, 4],
    conditionEvIds: [2, 3],
    propositions: [
      PropositionItem(
        id: 1,
        questionId: 59,
        texte:
            "Je place les objets ou les panneaux de façon ordonnée et aérée, ni trop haut ni trop bas.",
        rep: "placer les panneaux de manière ordonnée dans la scénographie",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 2,
        questionId: 59,
        texte:
            "Les objets et les panneaux sont en désordre, trop serrés, trop hauts ou trop bas.",
        rep:
            "placer les panneaux de manière ordonnée, aérée et à bonne hauteur",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 3,
        questionId: 59,
        texte: "La sécurisation des œuvres n’empêche pas d’y accéder.",
        rep: "l’accès aux œuvres malgré leur sécurisation",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 4,
        questionId: 59,
        texte:
            "La sécurisation des œuvres empêche d’y accéder (rambardes, fils au sol devant les tableaux…).",
        rep: "l’accès aux œuvres malgré leur sécurisation",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 5,
        questionId: 59,
        texte:
            "S’il y a une salle d’exposition, les œuvres sont installées à une hauteur accessible pour les personnes assises ou de petite taille.",
        rep: "des œuvres installées à une hauteur accessible",
        catRep: 'Bien',
      ),
      PropositionItem(
        id: 6,
        questionId: 59,
        texte:
            "S’il y a une salle d’exposition, les œuvres sont accrochées à une hauteur standard, difficile à voir assis ou pour une personne de petite taille.",
        rep:
            "des œuvres installées à une hauteur accessible pour les personnes assises ou de petite taille",
        catRep: 'Pas bien',
      ),
      PropositionItem(
        id: 7,
        questionId: 59,
        texte: "Non concerné, pas d'exposision ou de scénographie",
        rep: "",
        catRep: 'Neutre',
      ),
    ],
  ),
];
