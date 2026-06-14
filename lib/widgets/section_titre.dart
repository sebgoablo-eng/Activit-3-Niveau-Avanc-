import 'package:flutter/material.dart';

class SectionTitre extends StatelessWidget {
  const SectionTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          "Magazine Infos",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text("Magazine numérique d'information"),
      ],
    );
  }
}
