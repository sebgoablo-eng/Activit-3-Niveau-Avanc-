import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: [
          Image.asset("assets/politique.jpg", width: 100),

          Image.asset("assets/sport.jpg", width: 100),

          Image.asset("assets/economie.jpg", width: 100),
        ],
      ),
    );
  }
}
