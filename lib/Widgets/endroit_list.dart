import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locali/Models/endroit.dart';
import 'package:locali/Providers/endroit_provider.dart';
import 'package:locali/Vue/endroit_detail.dart';

class EndroitList extends ConsumerWidget {
  const EndroitList({super.key, required this.endroits});

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Cas 1 : liste vide
    if (endroits.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.photo_album_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucun endroit ajouté pour le moment.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    // Cas 2 : liste non vide
    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];

        return ListTile(
          // Vignette image circulaire
          leading: CircleAvatar(
            radius: 28,
            backgroundImage: FileImage(endroit.image),
          ),

          // Nom
          title: Text(
            endroit.nom,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          // Adresse si disponible
          subtitle: endroit.adresse != null
              ? Text(
                  endroit.adresse!,
                  overflow: TextOverflow.ellipsis,
                )
              : null,

          // Bouton supprimer
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              // Demander confirmation avant de supprimer
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Supprimer'),
                  content: Text(
                    'Voulez-vous supprimer "${endroit.nom}" ?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Annuler'),
                    ),
                    TextButton(
                      onPressed: () {
                        ref
                            .read(endroitProvider.notifier)
                            .SupprimerEndroit(endroit.id);
                        Navigator.of(ctx).pop();
                      },
                      child: const Text(
                        'Supprimer',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          // Navigation vers détail
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) => EndroitDetail(endroit: endroit),
              ),
            );
          },
        );
      },
    );
  }
}