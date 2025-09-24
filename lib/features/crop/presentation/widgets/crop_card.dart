import 'dart:io';

import 'package:flutter/material.dart';
import 'package:smart_farm_mgmt/features/crop/data/model/crop_model.dart';

class CropCard extends StatelessWidget {
  final Crop crop;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CropCard({
    super.key,
    required this.crop,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Crop Image
            crop.image.isNotEmpty
                ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: crop.image.startsWith('http')
                  ? Image.network(
                crop.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              )
                  : Image.file(
                File(crop.image),
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            )
                : const Icon(Icons.agriculture, size: 60, color: Colors.green),

            const SizedBox(width: 16),

            // Title + Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    crop.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis, // 👈 add this
                    maxLines: 1,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Growing Stage: ${crop.notes.isNotEmpty ? crop.notes : "N/A"}",
                    style: TextStyle(color: Colors.grey[700]),
                    overflow: TextOverflow.ellipsis, // 👈 add this
                    maxLines: 1,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Yield: ${crop.expectedYield}%",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // More Icon
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) {
                if (value == 'edit') {
                  onEdit();
                } else if (value == 'delete') {
                  onDelete();
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'edit', child: Text('Edit')),
                const PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
