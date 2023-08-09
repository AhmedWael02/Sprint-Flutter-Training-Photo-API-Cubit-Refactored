import 'package:ahmed_wael_photo_gallery/models/photo_model.dart';
import 'package:ahmed_wael_photo_gallery/services/photo_service.dart';

class PhotoDataSource {
  final PhotoService photoService = PhotoService();
  getPhotosFromApi() async {
    List<Photo> photos = [];

    photos = await photoService.getPhotos();
    return photos;
  }
}
