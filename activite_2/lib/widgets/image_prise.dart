import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  final void Function(File image) onPhotoSelectionnee;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final imageprise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (imageprise == null) return;

    setState(() {
      _photoSelectionnee = File(imageprise.path);
    });

    widget.onPhotoSelectionnee(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_photoSelectionnee != null)
          GestureDetector(
            onTap: _prendrePhoto,
            child: Image.file(
              _photoSelectionnee!,
              height: 200,
              fit: BoxFit.cover,
            ),
          )
        else
          TextButton.icon(
            onPressed: _prendrePhoto,
            icon: const Icon(Icons.camera),
            label: const Text('Prendre photo'),
          ),
      ],
    );
  }
}
