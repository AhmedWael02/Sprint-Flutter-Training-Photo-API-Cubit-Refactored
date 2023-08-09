part of 'photo_cubit.dart';

// States
@immutable
abstract class PhotoState {}

class PhotoInitial extends PhotoState {}

class PhotoLoading extends PhotoState {}

class PhotoLoaded extends PhotoState {
  final List<Photo> photos;

  PhotoLoaded(this.photos);
}

class PhotoError extends PhotoState {
  final String error;

  PhotoError(this.error);
}
