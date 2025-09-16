import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/crop_model.dart';
import '../data/repository/crop_repository.dart';

// Events
abstract class CropEvent {}

class LoadCrops extends CropEvent {}

class AddCropEvent extends CropEvent {
  final Crop crop;
  AddCropEvent(this.crop);
}

class UpdateCropEvent extends CropEvent {
  final Crop crop;
  UpdateCropEvent(this.crop);
}

class DeleteCropEvent extends CropEvent {
  final String id;
  DeleteCropEvent(this.id);
}

// States
abstract class CropState {}

class CropInitial extends CropState {}

class CropLoading extends CropState {}

class CropLoaded extends CropState {
  final List<Crop> crops;
  CropLoaded(this.crops);
}

class CropError extends CropState {
  final String message;
  CropError(this.message);
}

// Bloc
class CropBloc extends Bloc<CropEvent, CropState> {
  final CropRepository repository;

  CropBloc(this.repository) : super(CropInitial()) {
    // Load crops
    on<LoadCrops>((event, emit) async {
      emit(CropLoading());
      try {
        final crops = await repository.fetchCrops();
        emit(CropLoaded(crops));
      } catch (e) {
        emit(CropError(e.toString()));
      }
    });

    // Add crop
    on<AddCropEvent>((event, emit) async {
      try {
        await repository.addCrop(event.crop);
        final crops = await repository.fetchCrops();
        emit(CropLoaded(crops));
      } catch (e) {
        emit(CropError(e.toString()));
      }
    });

    // Update crop
    on<UpdateCropEvent>((event, emit) async {
      try {
        await repository.updateCrop(event.crop.id, event.crop.toJson());
        final crops = await repository.fetchCrops();
        emit(CropLoaded(crops));
      } catch (e) {
        emit(CropError("Failed to update crop: $e"));
      }
    });

    // Delete crop
    on<DeleteCropEvent>((event, emit) async {
      try {
        await repository.deleteCrop(event.id);
        final crops = await repository.fetchCrops(); // refresh crops
        emit(CropLoaded(crops));
      } catch (e) {
        emit(CropError(e.toString()));
      }
    });
  }
}
