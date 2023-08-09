import 'package:ahmed_wael_photo_gallery/data%20source/photo_data_source.dart';
import 'package:ahmed_wael_photo_gallery/models/photo_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'photo_state.dart';

class PhotoCubit extends Cubit<PhotoState> {
  PhotoCubit() : super(PhotoInitial()) {
    getPhotos();
  }

  getPhotos() async {
    try {
      emit(PhotoLoading());
      List<Photo> tempPhotos = [];
      tempPhotos = await PhotoDataSource().getPhotosFromApi();
      emit(PhotoLoaded(tempPhotos));
    } catch (e) {
      emit(PhotoError(e.toString()));
    }
  }
}
