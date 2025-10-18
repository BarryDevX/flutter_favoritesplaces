import 'package:flutter/material.dart';
import '../models/place.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(place.title),
        backgroundColor: Colors.black87,
        elevation: 0,
      ),
      body: Center(
        child: InteractiveViewer(
          // ✅ Permet de zoomer et déplacer l’image si besoin
          child: Image.file(
            place.image,
            fit: BoxFit.contain, // ✅ Affiche l’image dans sa taille d’origine
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
      backgroundColor: Colors.black, // ✅ Fond noir pour bien mettre l’image en valeur
    );
  }
}
