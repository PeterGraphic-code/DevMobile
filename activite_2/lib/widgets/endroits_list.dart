import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  const EndroitsList({super.key, required this.endroits});

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text('Pas d\'endroits favoris pour le moment.'),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return ListTile(
          leading: endroit.image != null
              ? CircleAvatar(
                  backgroundImage: FileImage(endroit.image!),
                )
              : const CircleAvatar(
                  child: Icon(Icons.place),
                ),
          title: Text(endroit.nom),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}
