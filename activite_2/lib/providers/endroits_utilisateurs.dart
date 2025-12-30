import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';
import 'dart:io';

class EndroitsUtilisateurs extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateurs() : super(const []);

  void ajoutEndroit(String nom, File? image) {
    final nouvelEndroit = Endroit(nom: nom, image: image);
    state = [...state, nouvelEndroit];
  }
}

final endroitsProvider = StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>>(
  (ref) => EndroitsUtilisateurs(),
);
