import "package:flutter/material.dart";

import "../data/tapis_sol.dart";
import "../theme/app_theme.dart";
import "session_active_page.dart";

/// Tapis de sol : exercices au sol, sans poids ou avec poids (2 onglets).
class TapisSolPage extends StatelessWidget {
  const TapisSolPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Tapis de sol"),
          bottom: const TabBar(
            tabs: [
              Tab(
                  icon: Icon(Icons.accessibility_new_rounded),
                  text: "Sans poids"),
              Tab(icon: Icon(Icons.fitness_center_rounded), text: "Avec poids"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ListeSol(exercices: tapisSolSansPoids),
            _ListeSol(exercices: tapisSolAvecPoids),
          ],
        ),
      ),
    );
  }
}

class _ListeSol extends StatelessWidget {
  final List<ExerciceSol> exercices;
  const _ListeSol({required this.exercices});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(Sp.lg),
      children: [
        for (final e in exercices)
          Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Icon(
                  e.type == "temps"
                      ? Icons.timer_outlined
                      : Icons.repeat_rounded,
                  size: 20,
                ),
              ),
              title: Text(e.nom,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${e.duree} · ${e.zone}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.fitness_center,
                        color: Colors.deepOrange),
                    tooltip: "Ajouter à l'entraînement actif",
                    onPressed: () =>
                        SessionActivePage.ajouterEtOuvrir(context, e.nom),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => _ExerciceSolDetailPage(exercice: e),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Détail d'un exercice au sol : zone, format, consigne, conseil.
class _ExerciceSolDetailPage extends StatelessWidget {
  final ExerciceSol exercice;
  const _ExerciceSolDetailPage({required this.exercice});

  @override
  Widget build(BuildContext context) {
    final titre = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(
        title: Text(exercice.nom),
        actions: [
          IconButton(
            icon: const Icon(Icons.fitness_center, color: Colors.deepOrange),
            tooltip: "Ajouter à l'entraînement actif",
            onPressed: () =>
                SessionActivePage.ajouterEtOuvrir(context, exercice.nom),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Sp.lg),
        children: [
          Text('Zone : ${exercice.zone}', style: titre),
          const SizedBox(height: 8),
          Text('Format : ${exercice.duree}', style: titre),
          const SizedBox(height: 16),
          Text('Comment faire', style: titre),
          const SizedBox(height: 4),
          Text(exercice.consigne),
          const SizedBox(height: 16),
          Text('Conseil', style: titre),
          const SizedBox(height: 4),
          Text(exercice.conseil),
          const SizedBox(height: Sp.xl),
        ],
      ),
    );
  }
}
