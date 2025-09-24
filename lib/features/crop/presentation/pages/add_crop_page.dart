import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/crop_bloc.dart';
import '../widgets/crop_form.dart';

class AddCropPage extends StatelessWidget {
  const AddCropPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
          title: const Text("Add Crop"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CropForm(
          onSubmit: (crop) {
            context.read<CropBloc>().add(AddCropEvent(crop));
            Navigator.of(context).pop(true); // go back to CropPage
          },
        ),
      ),
    );
  }
}
