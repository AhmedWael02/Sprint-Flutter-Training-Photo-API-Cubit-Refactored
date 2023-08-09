import 'package:ahmed_wael_photo_gallery/views/photos_list_by_cubit.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ahmed Wael Photo Gallery',
      home: PhotosListByCubit(),
    );
  }
}
