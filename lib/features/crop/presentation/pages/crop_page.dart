import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_farm_mgmt/features/crop/presentation/pages/update_crop_page.dart';
import '../../bloc/crop_bloc.dart';
import '../../data/repository/crop_repository.dart';
import '../widgets/crop_card.dart';
import 'add_crop_page.dart'; // <-- import new page

class CropPage extends StatelessWidget {
  const CropPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CropBloc(CropRepository())..add(LoadCrops()),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("Crops"),
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () async {
                final added = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<CropBloc>(),
                      child: const AddCropPage(),
                    ),
                  ),
                );
                if (added == true) {
                  context.read<CropBloc>().add(LoadCrops());
                }
              },
            ),
          ],
        ),
        body: BlocBuilder<CropBloc, CropState>(
          builder: (context, state) {
            if (state is CropLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CropLoaded) {
              if (state.crops.isEmpty) {
                return const Center(child: Text("No crops found"));
              }
              return ListView.builder(
                itemCount: state.crops.length,
                itemBuilder: (context, index) {
                  final crop = state.crops[index];
                  return CropCard(
                    crop: crop,
                    onEdit: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateCropPage(crop: crop)));
                    },
                    onDelete: () {
                      context.read<CropBloc>().add(DeleteCropEvent(crop.id));
                    },
                  );
                },
              );
            } else if (state is CropError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text("No crops found"));
          },
        ),
      ),
    );
  }
}
