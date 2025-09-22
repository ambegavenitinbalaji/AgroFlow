import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../utils/date_formatter.dart';
import '../../data/model/crop_model.dart';

class CropForm extends StatefulWidget {
  final Crop? crop;
  final Function(Crop) onSubmit;

  const CropForm({super.key, this.crop, required this.onSubmit});

  @override
  State<CropForm> createState() => _CropFormState();
}

class _CropFormState extends State<CropForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _notesController;
  late TextEditingController _expectedYieldController;
  late TextEditingController _farmController;

  DateTime? _sowingDate;
  DateTime? _harvestingDate;
  File? _imageFile;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.crop?.name ?? "");
    _notesController = TextEditingController(text: widget.crop?.notes ?? "");
    _expectedYieldController = TextEditingController(
      text: widget.crop?.expectedYield.toString() ?? "",
    );
    _farmController = TextEditingController(text: widget.crop?.farm ?? "");
    _sowingDate = widget.crop?.sowingDate;
    _harvestingDate = widget.crop?.harvestingDate;

    if (widget.crop?.image != null && widget.crop!.image!.isNotEmpty) {
      _imageFile = File(widget.crop!.image!);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    _expectedYieldController.dispose();
    _farmController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context, bool isSowing) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: (isSowing ? _sowingDate : _harvestingDate) ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (isSowing) {
          _sowingDate = picked;
        } else {
          _harvestingDate = picked;
        }
      });
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() &&
        _sowingDate != null &&
        _harvestingDate != null &&
        _imageFile != null) {
      final crop =
          widget.crop?.copyWith(
            name: _nameController.text,
            notes: _notesController.text,
            expectedYield: int.tryParse(_expectedYieldController.text) ?? 0,
            sowingDate: _sowingDate,
            harvestingDate: _harvestingDate,
            farm: _farmController.text,
            image: _imageFile!.path,
          ) ??
          Crop(
            id: "",
            farm: _farmController.text,
            name: _nameController.text,
            image: _imageFile!.path,
            sowingDate: _sowingDate!,
            harvestingDate: _harvestingDate!,
            notes: _notesController.text,
            expectedYield: int.tryParse(_expectedYieldController.text) ?? 0,
          );

      widget.onSubmit(crop);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all fields including image"),
        ),
      );
    }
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

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.white,
        elevation: 8,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Crop Image
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.green.shade100,
                      backgroundImage: _imageFile != null
                          ? FileImage(_imageFile!)
                          : null,
                      child: _imageFile == null
                          ? const Icon(
                              Icons.agriculture,
                              size: 40,
                              color: Colors.green,
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: InkWell(
                        onTap: _pickImage,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _nameController,
                  decoration: _inputDecoration("Crop Name", Icons.eco),
                  validator: (v) =>
                      v!.isEmpty ? "Please enter crop name" : null,
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _farmController,
                  decoration: _inputDecoration("Farm", Icons.landscape),
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _notesController,
                  decoration: _inputDecoration("Notes", Icons.note_alt),
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _expectedYieldController,
                  keyboardType: TextInputType.number,
                  decoration: _inputDecoration(
                    "Expected Yield (kg)",
                    Icons.bar_chart,
                  ),
                ),
                const SizedBox(height: 20),

                // Dates
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _sowingDate == null
                            ? "No sowing date"
                            : "Sowing: ${DateFormatter.format(_sowingDate!)}",
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _pickDate(context, true),
                      icon: const Icon(Icons.date_range, size: 18),
                      // smaller icon
                      label: const Text(
                        "Sowing Date",
                        style: TextStyle(fontSize: 14), // smaller font
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ), // reduce padding
                        minimumSize: const Size(0, 30), // shrink height
                        tapTargetSize: MaterialTapTargetSize
                            .shrinkWrap, // removes extra touch padding
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _harvestingDate == null
                            ? "No harvesting date"
                            : "Harvesting: ${DateFormatter.format(_harvestingDate!)}",
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _pickDate(context, false),
                      icon: const Icon(Icons.event_available, size: 18),
                      label: const Text(
                        "Harvest Date",
                        style: TextStyle(fontSize: 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        minimumSize: const Size(0, 30),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      widget.crop == null ? "Add Crop" : "Update Crop",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
