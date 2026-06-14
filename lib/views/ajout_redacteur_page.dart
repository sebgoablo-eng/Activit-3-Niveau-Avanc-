import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';

class AjoutRedacteurPage extends StatefulWidget {
  final RedacteurController controller;

  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();

  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();

  final _nomFocusNode = FocusNode();

  Future<void> _ajouter() async {
    if (_formKey.currentState!.validate()) {
      try {
        await widget.controller.ajouterRedacteur(
          _nomController.text.trim(),
          _specialiteController.text.trim(),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("✅ Rédacteur enregistré avec succès"),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        // Attendre un instant pour que le message soit visible
        await Future.delayed(const Duration(seconds: 2));

        // Retour à la page précédente (PageAccueil)
        if (mounted) {
          Navigator.of(context).popUntil((route) => route.isFirst);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur : $e"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    _nomFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter un rédacteur")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomController,
                focusNode: _nomFocusNode,
                decoration: const InputDecoration(
                  labelText: "Nom",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Nom obligatoire";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _specialiteController,
                decoration: const InputDecoration(
                  labelText: "Spécialité",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Spécialité obligatoire";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _ajouter,
                  child: const Text("Enregistrer"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
