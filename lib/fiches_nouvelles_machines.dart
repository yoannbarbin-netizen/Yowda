import "package:appli_muscu/fiche_modele.dart";

/// Fiches des nouvelles machines : Climber Step Pro et Machine à crunch.
const Map<String, FicheExercice> fichesNouvellesMachines = {
  "Escalier continu": FicheExercice(
    niveau: "Débutant",
    seriesReps: "10 à 30 minutes en continu",
    musclesPrincipaux: "Jambes, cardio",
    musclesSecondaires: "Fessiers, mollets",
    etapes: [
      "Règle l'intensité sur un rythme que tu peux tenir en parlant.",
      "Monte les marches naturellement, pied entier sur chaque marche.",
      "Garde le buste droit, mains légères sur les barres latérales (sans t'appuyer).",
      "Termine par 2 minutes plus lentes pour redescendre en rythme.",
    ],
    respiration: "Respiration régulière et profonde, adaptée au rythme de montée.",
    erreurs: [
      "S'appuyer lourdement sur les barres : le travail des jambes disparaît.",
      "Poser seulement l'avant du pied.",
      "Regarder ses pieds en permanence.",
    ],
    conseils: [
      "C'est le cardio le plus proche de la marche en côte : parfait pour l'endurance.",
      "Commence à intensité faible et augmente après 3 minutes.",
    ],
  ),
  "Intervalles d'escalier": FicheExercice(
    niveau: "Intermédiaire",
    seriesReps: "8 à 12 × (30 s rapide / 60 s lent)",
    musclesPrincipaux: "Jambes, cardio",
    musclesSecondaires: "Fessiers, mollets, gainage",
    etapes: [
      "Échauffe-toi 5 minutes en montée continue.",
      "Passe à 30 secondes rapides : montée dynamique, buste droit.",
      "Redescends à 60 secondes lentes pour récupérer.",
      "Répète le cycle 8 à 12 fois, puis termine par 2 minutes très lentes.",
    ],
    respiration: "Respiration courte pendant les phases rapides, ample pendant la récupération.",
    erreurs: [
      "Partir trop vite sur la première accélération.",
      "Faire des pas trop grands (perte d'équilibre).",
      "Zapper l'échauffement.",
    ],
    conseils: [
      "Les intervalles brûlent beaucoup de calories en peu de temps.",
      "Reste léger sur les marches : c'est un pas rapide, pas un saut.",
    ],
  ),
  "Double pas": FicheExercice(
    niveau: "Avancé",
    seriesReps: "6 à 10 × 45 secondes",
    musclesPrincipaux: "Jambes, explosivité",
    musclesSecondaires: "Fessiers, cardio, gainage",
    etapes: [
      "Échauffe-toi 5 minutes en montée continue.",
      "Pose un pied puis enchaîne immédiatement la marche suivante avec l'autre pied (double pas rapide).",
      "Garde le buste droit et les appuis dynamiques.",
      "Alterne 45 secondes de double pas et 60 secondes de montée normale.",
    ],
    respiration: "Rythme respiratoire soutenu : expire à chaque appui.",
    erreurs: [
      "Se pencher en avant pour accélérer.",
      "Poser le pied à moitié sur la marche.",
      "Tenter le double pas sans maîtrise du pas simple rapide.",
    ],
    conseils: [
      "Le double pas développe l'explosivité et la coordination.",
      "Maîtrise d'abord les intervalles d'escalier avant d'essayer.",
    ],
  ),
  "Crunch à la machine": FicheExercice(
    niveau: "Débutant",
    seriesReps: "3 à 4 séries de 12 à 15 répétitions",
    musclesPrincipaux: "Abdominaux",
    musclesSecondaires: "Obliques, fléchisseurs de hanches",
    etapes: [
      "Règle l'assise et le dossier pour que les coudes soient bien alignés sur les appuis.",
      "Saisis les poignées ou pose les coudes sur les appuis.",
      "Enroule le buste vers le bas en soufflant, sans tirer avec les bras.",
      "Remonte lentement en contrôlant, sans relâcher la tension.",
    ],
    respiration: "Expire en enroulant, inspire en remontant.",
    erreurs: [
      "Tirer avec les bras au lieu de contracter les abdos.",
      "Mouvement rapide et balistique.",
      "Charge trop lourde avec une amplitude partielle.",
    ],
    conseils: [
      "La machine guide le mouvement : idéale pour débuter les abdos avec charge.",
      "Contrôle la remontée : c'est là que le muscle travaille le plus.",
    ],
  ),
  "Crunch oblique à la machine": FicheExercice(
    niveau: "Intermédiaire",
    seriesReps: "3 séries de 10 à 12 répétitions par côté",
    musclesPrincipaux: "Obliques",
    musclesSecondaires: "Abdominaux, gainage",
    etapes: [
      "Place-toi sur la machine en orientant le buste d'un côté (selon la machine : rotation du siège ou des appuis).",
      "Enroule le buste en amenant l'épaule vers le bassin opposé.",
      "Contrôle le retour, puis enchaîne le nombre de répétitions d'un côté.",
      "Change de côté et refais la même série.",
    ],
    respiration: "Expire pendant la contraction, inspire au retour.",
    erreurs: [
      "Faire tourner tout le buste avec les bras au lieu des obliques.",
      "Enchaîner trop vite sans contrôle.",
      "Négliger un côté (déséquilibre).",
    ],
    conseils: [
      "Pense « côtes vers le bassin » plus que « tourner le buste ».",
      "Garde le même nombre de répétitions des deux côtés.",
    ],
  ),
};
