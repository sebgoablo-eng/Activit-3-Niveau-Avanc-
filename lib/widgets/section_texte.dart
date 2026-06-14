import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        "Magazine Infos est un magazine "
        "numérique spécialisé dans la diffusion "
        "de l'information et de l'actualité.",
        textAlign: TextAlign.justify,
      ),
    );
  }
}
