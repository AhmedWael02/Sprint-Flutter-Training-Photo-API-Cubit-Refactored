import 'package:ahmed_wael_photo_gallery/views/cubit/photo_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhotosListByCubit extends StatelessWidget {
  const PhotosListByCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text(
            'Ahmed Wael Photo Gallery',
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
        body: BlocProvider(
          create: (context) => PhotoCubit(),
          child: BlocConsumer<PhotoCubit, PhotoState>(
            listener: (context, state) {
              if (state is PhotoError) {
                SnackBar snackBar = SnackBar(content: Text(state.error));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
            },
            builder: (context, state) {
              if (state is PhotoLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is PhotoLoaded) {
                return ListView.builder(
                  itemCount: state.photos.length,
                  itemBuilder: (context, index) {
                    final photo = state.photos[index];
                    return Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.network(
                            photo.imageUrl,
                            width: 200.0,
                            height: 200.0,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              photo.title,
                              style: const TextStyle(
                                fontSize: 17.0,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              } else {
                return Container();
              }
            },
          ),
        ));
  }
}
