
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locali/Models/endroit.dart';

// <>

class EndroitsNotifier extends Notifier <List<Endroit>>{

  @override
  List<Endroit> build() {
    return[];
  }

 void ajouterEndroit(String nom, File image,
    {double? latitude, double? longitude, String? adresse}) {
  final nouvelEndroit = Endroit(
    nom: nom,
    image: image,
    latitude: latitude,
    longitude: longitude,
    adresse: adresse,
  );
  state = [nouvelEndroit, ...state]; // ✅ réaffectation
}

  void SupprimerEndroit(String id){
    state=state.where((endroit) => endroit.id !=id).toList();
  }
}

final endroitProvider =NotifierProvider<EndroitsNotifier,List<Endroit>>(
  EndroitsNotifier.new,
);
