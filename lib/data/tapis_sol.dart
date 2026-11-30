/// Tapis de sol : exercices au sol, sans poids ou avec poids.
/// Chaque exercice a son type de saisie : « reps » (répétitions) ou
/// « temps » (durée en secondes) — utilisé par la séance active.
class ExerciceSol {
  final String nom;
  final String duree;
  final String zone;
  final String consigne;
  final String conseil;
  final String type; // "reps" ou "temps"
  const ExerciceSol({
    required this.nom,
    required this.duree,
    required this.zone,
    required this.consigne,
    required this.conseil,
    required this.type,
  });
}

/// Noms des exercices au sol à saisir en répétitions.
Set<String> get nomsTapisSolReps =>
    {for (final e in [...tapisSolSansPoids, ...tapisSolAvecPoids]) if (e.type == "reps") e.nom};

/// Noms des exercices au sol à saisir en durée (secondes).
Set<String> get nomsTapisSolTemps =>
    {for (final e in [...tapisSolSansPoids, ...tapisSolAvecPoids]) if (e.type == "temps") e.nom};

const List<ExerciceSol> tapisSolSansPoids = [
  ExerciceSol(
    nom: "Crunch vélo",
    duree: "3 séries de 20 (10 par côté)",
    zone: "Abdominaux, obliques",
    consigne:
        "Allongé sur le dos, mains derrière la tête sans tirer. Monte le buste et amène le coude droit vers le genou gauche en tendant la jambe droite, puis alterne.",
    conseil: "Va lentement : c'est la rotation du buste qui travaille les obliques, pas la vitesse.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Relevés de jambes tendues",
    duree: "3 séries de 12",
    zone: "Abdominaux",
    consigne:
        "Allongé sur le dos, mains sous les fesses, jambes tendues. Monte les jambes à 90° en gardant le bas du dos plaqué, puis redescends sans poser les talons.",
    conseil: "Si le dos se creuse, plie légèrement les genoux ou réduis l'amplitude.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Ciseaux de jambes",
    duree: "3 séries de 20",
    zone: "Abdominaux, fléchisseurs de hanches",
    consigne:
        "Allongé sur le dos, jambes tendues à 30 cm du sol. Croise alternativement une jambe au-dessus de l'autre, sans poser les talons.",
    conseil: "Bas du dos plaqué au sol en permanence : c'est le vrai travail.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Crunch bras tendus",
    duree: "3 séries de 15",
    zone: "Abdominaux",
    consigne:
        "Allongé sur le dos, bras tendus au-dessus des épaules. Enroule le buste pour amener les mains vers les genoux, puis redescends lentement.",
    conseil: "Pense « côtes vers le bassin » plutôt que « monter le plus haut possible ».",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Russian twist",
    duree: "3 séries de 20 (10 par côté)",
    zone: "Obliques",
    consigne:
        "Assis au sol, genoux fléchis, buste incliné en arrière. Tourne le buste d'un côté puis de l'autre en touchant le sol avec les mains à chaque rotation.",
    conseil: "Garde la poitrine haute : ne t'effondre pas vers l'arrière.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Scorpion au sol",
    duree: "3 séries de 10 par côté",
    zone: "Mobilité, lombaires",
    consigne:
        "Allongé sur le ventre, bras en croix. Amène le pied droit vers la main gauche en tournant le bassin, puis reviens et change de côté.",
    conseil: "Mouvement lent : cherche la mobilité, pas la performance.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Pont fessier pause",
    duree: "3 séries de 15",
    zone: "Fessiers, lombaires",
    consigne:
        "Allongé sur le dos, pieds au sol près des fesses. Monte le bassin, tiens 2 secondes en serrant les fessiers, puis redescends sans poser.",
    conseil: "Ne cambre pas : la montée vient des fessiers, menton légèrement rentré.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Planche inversée",
    duree: "3 séries de 30 secondes",
    zone: "Abdos profonds, dos, épaules",
    consigne:
        "Assis, mains derrière toi doigts vers l'avant. Pousse dans les mains pour décoller le bassin : corps aligné des épaules aux talons.",
    conseil: "Tête dans l'axe, ne laisse pas les hanches descendre.",
    type: "temps",
  ),
  ExerciceSol(
    nom: "Gainage latéral étoile",
    duree: "3 séries de 20 secondes par côté",
    zone: "Obliques, gainage",
    consigne:
        "En planche latérale sur l'avant-bras, jambes écartées en étoile. Tiens la position sans laisser les hanches descendre.",
    conseil: "Pousse le sol avec l'avant-bras : l'épaule doit rester stable.",
    type: "temps",
  ),
  ExerciceSol(
    nom: "Superman alterné",
    duree: "3 séries de 12 par côté",
    zone: "Lombaires, fessiers",
    consigne:
        "Allongé sur le ventre, tends le bras droit et la jambe gauche, tiens 2 secondes, puis alterne avec le bras gauche et la jambe droite.",
    conseil: "Garde le regard vers le sol et ne lève pas trop haut : la qualité avant tout.",
    type: "reps",
  ),
];

const List<ExerciceSol> tapisSolAvecPoids = [
  ExerciceSol(
    nom: "Russian twist avec charge",
    duree: "3 séries de 20 (10 par côté)",
    zone: "Obliques",
    consigne:
        "Assis au sol, tiens une charge (haltère, bouteille, bidon) à deux mains devant toi. Tourne le buste d'un côté puis de l'autre en frôlant le sol.",
    conseil: "La charge reste proche du buste : plus le bras est tendu, plus c'est dur.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Crunch au sol lesté",
    duree: "3 séries de 12",
    zone: "Abdominaux",
    consigne:
        "Allongé sur le dos, charge tenue contre la poitrine ou au-dessus du front. Enroule le buste en contrôlant, puis redescends lentement.",
    conseil: "Commence léger : la charge au-dessus du front augmente vite la difficulté.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Relevés de jambes avec haltère",
    duree: "3 séries de 10",
    zone: "Abdominaux, fléchisseurs de hanches",
    consigne:
        "Allongé sur le dos, tiens une charge entre les pieds ou les mains. Monte les jambes tendues à 90°, puis redescends sans poser.",
    conseil: "Maîtrise d'abord la version sans poids avant d'ajouter la charge.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Pull-over au sol",
    duree: "3 séries de 12",
    zone: "Pectoraux, dorsaux",
    consigne:
        "Allongé sur le dos, charge tenue à deux mains au-dessus de la poitrine. Descends les bras tendus derrière la tête, puis reviens en contrôlant.",
    conseil: "Coudes légèrement fléchis, ne creuse pas le bas du dos.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Développé au sol (floor press)",
    duree: "3 séries de 10",
    zone: "Pectoraux, triceps",
    consigne:
        "Allongé sur le dos, charges au-dessus de la poitrine. Descends les coudes jusqu'à frôler le sol, marque un temps, puis repousse.",
    conseil: "Le sol limite l'amplitude : c'est parfait pour protéger les épaules.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Rowing au sol unilatéral",
    duree: "3 séries de 10 par bras",
    zone: "Dos, biceps",
    consigne:
        "Allongé sur le ventre, une charge dans une main. Tire le coude vers le plafond en serrant l'omoplate, puis redescends lentement.",
    conseil: "Tourne légèrement le buste pour laisser le coude monter haut.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Skull crusher au sol",
    duree: "3 séries de 12",
    zone: "Triceps",
    consigne:
        "Allongé sur le dos, charge tenue à deux mains au-dessus du front. Plie les coudes pour descendre la charge vers le crâne, puis tends les bras.",
    conseil: "Les coudes restent pointés vers le plafond, ne s'écartent pas.",
    type: "reps",
  ),
  ExerciceSol(
    nom: "Hip thrust lesté au sol",
    duree: "3 séries de 12",
    zone: "Fessiers, ischio-jambiers",
    consigne:
        "Allongé sur le dos, charge posée sur le bassin, pieds au sol. Monte le bassin, tiens 2 secondes en serrant les fessiers, puis redescends.",
    conseil: "Maintiens la charge avec les mains et garde le menton rentré.",
    type: "reps",
  ),
];
