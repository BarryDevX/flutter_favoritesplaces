import 'package:flutter/material.dart';
import '../models/place.dart';
import '../screens/place_detail_screen.dart';

class PlaceItem extends StatelessWidget {
  final Place place;

  const PlaceItem({super.key, required this.place});

  void _selectPlace(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => PlaceDetailScreen(place: place),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: FileImage(place.image),
          radius: 30,
        ),
        title: Text(place.title),
        subtitle: Text(place.description),
        onTap: () => _selectPlace(context), // ✅ Rend la carte cliquable
      ),
    );
  }
}
