import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocalisationPrise extends StatefulWidget {
  const LocalisationPrise({super.key, required this.onLocalisationSelectionnee});
  final void Function(double lat, double lng, String adresse)
      onLocalisationSelectionnee;

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _chargement = false;

  Future<void> _obtenirLocalisation() async {
    // 1. Vérifier si GPS activé
    final serviceActif = await Geolocator.isLocationServiceEnabled();
    if (!serviceActif) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Activez le GPS de votre appareil.')),
        );
      }
      return;
    }

    // 2. Vérifier permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) return;

    if (mounted) setState(() => _chargement = true);

    try {
      // 3. Obtenir position
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 15),
        ),
      );

      // 4. Convertir en adresse
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final lieu = placemarks.first;
      final adresse = '${lieu.locality}, ${lieu.country}';

      if (mounted) {
        setState(() {
          _latitude = position.latitude;
          _longitude = position.longitude;
          _adresse = adresse;
          _chargement = false;
        });

        widget.onLocalisationSelectionnee(_latitude!, _longitude!, _adresse!);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _chargement = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur GPS : $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Cas 1 : chargement
    if (_chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    // Cas 2 : position obtenue — afficher adresse (PAS de GoogleMap ici)
    if (_latitude != null && _longitude != null) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.teal),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _adresse ?? 'Position obtenue',
                style: const TextStyle(fontSize: 14),
              ),
            ),
            // Bouton pour changer la localisation
            TextButton(
              onPressed: _obtenirLocalisation,
              child: const Text('Changer'),
            ),
          ],
        ),
      );
    }

    // Cas 3 : bouton initial
    return TextButton.icon(
      onPressed: _obtenirLocalisation,
      icon: const Icon(Icons.location_on),
      label: const Text('Obtenir ma localisation'),
    );
  }
}