import 'package:flutter/material.dart';
import '../database/database_manager.dart';
import '../modele/redacteur.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  RedacteurInterfaceState createState() => RedacteurInterfaceState();
}

class RedacteurInterfaceState extends State<RedacteurInterface> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();

  List<Redacteur> redacteurs = [];

  @override
  void initState() {
    super.initState();
    chargerRedacteurs();
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void chargerRedacteurs() async {
    final data = await DatabaseManager.instance.getAllRedacteurs();

    if (!mounted) return; // Vérifie que le widget est encore monté
    setState(() {
      redacteurs = data;
    });
  }

  void ajouterRedacteur() async {
    if (_nomController.text.isEmpty || _prenomController.text.isEmpty) return;

    final r = Redacteur.sansId(
      nom: _nomController.text,
      prenom: _prenomController.text,
      email: _emailController.text,
    );

    await DatabaseManager.instance.insertRedacteur(r);

    if (!mounted) return; // Vérifie que le widget est encore monté

    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();
    chargerRedacteurs();
  }

  void supprimer(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirmation"),
        content: const Text("Supprimer ce rédacteur ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Non")),
          TextButton(
            onPressed: () async {
              await DatabaseManager.instance.deleteRedacteur(id);

              if (!mounted) return;

              Navigator.pop(context);
              chargerRedacteurs();
            },
            child: const Text("Oui"),
          ),
        ],
      ),
    );
  }

  void modifier(Redacteur r) {
    final nomCtrl = TextEditingController(text: r.nom);
    final prenomCtrl = TextEditingController(text: r.prenom);
    final emailCtrl = TextEditingController(text: r.email);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Modifier"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: "Nom")),
            TextField(controller: prenomCtrl, decoration: const InputDecoration(labelText: "Prénom")),
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Email")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () async {
              final updated = Redacteur(
                id: r.id,
                nom: nomCtrl.text,
                prenom: prenomCtrl.text,
                email: emailCtrl.text,
              );

              await DatabaseManager.instance.updateRedacteur(updated);

              if (!mounted) return;

              Navigator.pop(context);
              chargerRedacteurs();
            },
            child: const Text("Sauver"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des Rédacteurs"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(controller: _nomController, decoration: const InputDecoration(labelText: "Nom")),
            TextField(controller: _prenomController, decoration: const InputDecoration(labelText: "Prénom")),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: ajouterRedacteur,
              icon: const Icon(Icons.add),
              label: const Text("Ajouter un rédacteur"),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: redacteurs.length,
                itemBuilder: (context, i) {
                  final r = redacteurs[i];
                  return Card(
                    child: ListTile(
                      title: Text("${r.nom} ${r.prenom}"),
                      subtitle: Text(r.email),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit), onPressed: () => modifier(r)),
                          IconButton(icon: const Icon(Icons.delete), onPressed: () => supprimer(r.id!)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

