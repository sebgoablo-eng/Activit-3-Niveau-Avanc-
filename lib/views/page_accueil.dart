import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RedacteurController();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Magazine Infos',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pinkAccent),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_book, color: Colors.white, size: 60),
                  SizedBox(height: 10),
                  Text(
                    'Magazine Infos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text("Ajouter un rédacteur"),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: controller),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("Liste des rédacteurs"),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: ListView(
        children: const [
          Image(
            image: AssetImage('assets/images/magazineInfo.jpg'),
            fit: BoxFit.cover,
          ),

          PartieTitre(),

          PartieTexte(),

          PartieIcone(),

          SizedBox(height: 10),

          PartieRubrique(),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            'Votre magazine numérique, votre source d’inspiration',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        'Magazine Infos est bien plus qu’un simple magazine d’informations. '
        'C’est votre passerelle vers le monde, une source de connaissances '
        'et d’actualités soigneusement sélectionnées pour vous éclairer sur '
        'les enjeux mondiaux, la culture, la science et le divertissement.',
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  Widget buildIcon(IconData icon, String texte) {
    return Column(
      children: [
        Icon(icon, color: Colors.pinkAccent, size: 35),
        const SizedBox(height: 5),
        Text(
          texte,
          style: const TextStyle(
            color: Colors.pinkAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildIcon(Icons.phone, "TEL"),
          buildIcon(Icons.mail, "MAIL"),
          buildIcon(Icons.share, "PARTAGE"),
        ],
      ),
    );
  }
}

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/design.jpg', fit: BoxFit.cover),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/images/presse.jpg', fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}
