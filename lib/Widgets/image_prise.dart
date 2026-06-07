import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key,required this.onPhotoSelectionnee});
  final void Function(File image) onPhotoSelectionnee;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSlectionnee;
  //ouvre la camera et capture une photo
  Future<void> _prendrePhoto() async{
    final picker= ImagePicker();
    final photoCapture=await picker.pickImage(
      source: ImageSource.camera,
      maxHeight: 600,
    );
    if(photoCapture==null)return;// verifier si l'utilisateur a bel et bien pris la photo

    setState(() {
      _photoSlectionnee=File(photoCapture.path);
    });
    widget.onPhotoSelectionnee(_photoSlectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    if(_photoSlectionnee==null){
      return TextButton.icon(
        onPressed: _prendrePhoto, 
        icon: Icon(Icons.camera_alt),
        label: Text("Prendre une photo"),
      );
    }
    return GestureDetector(
      onTap: _prendrePhoto,
      child: Image.file(
        _photoSlectionnee!,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}
// <>