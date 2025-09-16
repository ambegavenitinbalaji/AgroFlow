import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/crop_bloc.dart';
import '../../data/model/crop_model.dart';

class UpdateCropPage extends StatefulWidget {
  final Crop crop;
  const UpdateCropPage({super.key, required this.crop});

  @override
  State<UpdateCropPage> createState() => _UpdateCropPageState();
}

class _UpdateCropPageState extends State<UpdateCropPage> {
  late TextEditingController nameController;
  late TextEditingController farmController;
  late TextEditingController notesController;
  late TextEditingController yieldController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.crop.name);
    farmController = TextEditingController(text: widget.crop.farm);
    notesController = TextEditingController(text: widget.crop.notes);
    yieldController =
        TextEditingController(text: widget.crop.expectedYield.toString());
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.green),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
      fillColor: Colors.green.shade50,
    );
  }

  void _updateCrop() {
    final updatedCrop = Crop(
      id: widget.crop.id,
      farm: farmController.text,
      name: nameController.text,
      image: widget.crop.image, // keep old image
      sowingDate: widget.crop.sowingDate,
      harvestingDate: widget.crop.harvestingDate,
      notes: notesController.text,
      expectedYield: int.tryParse(yieldController.text) ?? 0,
    );

    context.read<CropBloc>().add(UpdateCropEvent(updatedCrop));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Crop"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 8,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: _inputDecoration("Crop Name", Icons.eco),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: farmController,
                  decoration: _inputDecoration("Farm", Icons.landscape),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: notesController,
                  decoration: _inputDecoration("Notes", Icons.note_alt),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: yieldController,
                  keyboardType: TextInputType.number,
                  decoration: _inputDecoration(
                      "Expected Yield (kg)", Icons.bar_chart),
                ),
                const SizedBox(height: 30),

                // Update button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _updateCrop,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Update Crop",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
