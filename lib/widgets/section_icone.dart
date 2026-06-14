import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  Widget buildIcon(IconData icon, String texte) {
    return Column(
      children: [Icon(icon, size: 40), const SizedBox(height: 5), Text(texte)],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [
        buildIcon(Icons.phone, "Téléphone"),

        buildIcon(Icons.mail, "Email"),

        buildIcon(Icons.share, "Partager"),
      ],
    );
  }
}
