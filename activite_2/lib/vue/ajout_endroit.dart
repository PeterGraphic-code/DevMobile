import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/image_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _photoSelectionnee;

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  void _onPhotoSelectionnee(File image) {
    setState(() {
      _photoSelectionnee = image;
    });
  }

  void _enregistreEndroit() {
    final nomSaisi = _nomController.text;
    if (nomSaisi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer un nom pour l\'endroit.')),
      );
      return;
    }

    ref.read(endroitsProvider.notifier).ajoutEndroit(nomSaisi, _photoSelectionnee);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajout d\'un nouveau endroit'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: 'Nom d\'endroit',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ImagePrise(onPhotoSelectionnee: _onPhotoSelectionnee),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _enregistreEndroit,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un nouveau endroit'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
