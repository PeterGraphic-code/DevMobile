import 'dart:io';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final File? image;

  Endroit({required this.nom, this.image}) : id = uuid.v4();

  @override
  String toString() => 'Endroit(id: $id, nom: $nom, image: $image)';
}
