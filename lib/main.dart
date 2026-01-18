import 'package:flutter/material.dart';
import 'ui/redacteur_interface.dart';

void main() {
  runApp(const MonAppli());
}

// --------------------------------------
// Classe principale
// --------------------------------------
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
    );
  }
}

// --------------------------------------
// PageAccueil intégrant toutes les parties
// --------------------------------------
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),

      // Utilisation de SingleChildScrollView pour permettre le défilement
      body: SingleChildScrollView(
        child: Column(
          children: const [
            // Image principale
            Image(
              image: AssetImage('assets/images/magazineInfo.jpg'),
              fit: BoxFit.cover,
            ),

            // Les différentes parties
            PartieTitre(),
            PartieTexte(),
            PartieIcone(),
            PartieRubrique(),
          ],
        ),
      ),

      // FloatingActionButton pour accéder à la page RedacteurInterface
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RedacteurInterface(),
            ),
          );
        },
        child: const Icon(Icons.person_add), // icône d'un rédacteur
      ),
    );
  }
}

// --------------------------------------
// Partie Titre
// --------------------------------------
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Titre du premier niveau",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            "Titre du second niveau",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------
// Partie Texte
// --------------------------------------
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Magazine Infos est un magazine numérique qui vous présente les dernières informations, tendances et conseils dans différents domaines comme la presse, la mode et la technologie.",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}

// --------------------------------------
// Partie Icône
// --------------------------------------
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: const [
              Icon(Icons.phone, color: Colors.pink),
              SizedBox(height: 5),
              Text("TEL", style: TextStyle(color: Colors.pink)),
            ],
          ),
          Column(
            children: const [
              Icon(Icons.email, color: Colors.pink),
              SizedBox(height: 5),
              Text("MAIL", style: TextStyle(color: Colors.pink)),
            ],
          ),
          Column(
            children: const [
              Icon(Icons.share, color: Colors.pink),
              SizedBox(height: 5),
              Text("PARTAGE", style: TextStyle(color: Colors.pink)),
            ],
          ),
        ],
      ),
    );
  }
}

// --------------------------------------
// Partie Rubrique (images côte à côte)
// --------------------------------------
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              'assets/images/presse.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              'assets/images/mode.jpg',
              width: 150,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}



