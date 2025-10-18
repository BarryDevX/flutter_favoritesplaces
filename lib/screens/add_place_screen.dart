import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/places_provider.dart';
import '../widgets/image_input.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  File? _selectedImage;

  void _selectImage(File image) {
    _selectedImage = image;
  }

  void _savePlace() {
    if (_titleController.text.isEmpty ||
        _descController.text.isEmpty ||
        _selectedImage == null) {
      return;
    }

    ref
        .read(placesProvider.notifier)
        .addPlace(_titleController.text, _descController.text, _selectedImage!);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un endroit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Titre'),
              controller: _titleController,
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(labelText: 'Description'),
              controller: _descController,
              maxLines: 3,
            ),
            const SizedBox(height: 10),
            ImageInput(onSelectImage: _selectImage),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Ajouter'),
              onPressed: _savePlace,
            ),
          ],
        ),
      ),
    );
  }
}
