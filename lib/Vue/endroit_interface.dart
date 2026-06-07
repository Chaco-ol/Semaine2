import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locali/Widgets/endroit_list.dart';
import 'package:locali/Providers/endroit_provider.dart';
import 'ajout_endroit.dart';

class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final endroits = ref.watch(endroitProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes endroits préférés'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => const AjoutEndroit(),
                ),
              );
            },
          ),
        ],
      ),
      body: EndroitList(endroits: endroits),
    );
  }
}