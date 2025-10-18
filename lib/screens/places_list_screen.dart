import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/places_provider.dart';
import '../widgets/place_item.dart';
import 'add_place_screen.dart';

class PlacesListScreen extends ConsumerWidget {
  const PlacesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final places = ref.watch(placesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Endroits Favoris'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => const AddPlaceScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: places.isEmpty
          ? const Center(child: Text('Aucun endroit ajouté encore.'))
          : ListView.builder(
        itemCount: places.length,
        itemBuilder: (ctx, i) => PlaceItem(place: places[i]),
      ),
    );
  }
}
