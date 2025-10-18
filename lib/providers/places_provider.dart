import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/place.dart';
import 'dart:io';


class PlacesNotifier extends StateNotifier<List<Place>> {
  PlacesNotifier() : super([]);

  void addPlace(String title, String description, File image) {
    final newPlace = Place(
      id: DateTime.now().toString(),
      title: title,
      description: description,
      image: image,
    );
    state = [...state, newPlace];
  }
}

final placesProvider =
StateNotifierProvider<PlacesNotifier, List<Place>>((ref) {
  return PlacesNotifier();
});
