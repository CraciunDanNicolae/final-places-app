import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:improved_places_app/providers/image_provider.dart';

class LocationImage extends ConsumerStatefulWidget {
  const LocationImage({super.key, required this.function});
  final void Function(File file) function;
  @override
  ConsumerState<LocationImage> createState() => _MyWidgetState();
}

class _MyWidgetState extends ConsumerState<LocationImage> {
  File? image;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(imageProvider.notifier).resetImage();
    });
  }

  @override
  Widget build(BuildContext context) {
    image = ref.watch(imageProvider);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 250,
          height: 160,
          decoration: BoxDecoration(
            border: BoxBorder.all(color: Color(0xFFE2E0F0), width: 1),
            color: Color(0xFFE0F7F5),
          ),
          child: Center(
            child: image != null
                ? Image.file(
                    image!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    filterQuality: FilterQuality.high,
                  )
                : Opacity(
                    opacity: 0.6,
                    child: Text(
                      'Add an image',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
          ),
        ),
        isLoading == true
            ? CircularProgressIndicator()
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 13,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        isLoading = true;
                      });
                      ref.read(imageProvider.notifier).takeImage();
                      setState(() {
                        isLoading = false;
                      });
                      widget.function(image!);
                    },
                    label: Text("Add an image"),
                    icon: Icon(Icons.photo_camera),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        isLoading = true;
                      });
                      ref.read(imageProvider.notifier).chooseImage();
                      setState(() {
                        isLoading = false;
                      });
                      widget.function(image!);
                    },
                    label: Text("Select from gallery"),
                    icon: Icon(Icons.photo),
                  ),
                ],
              ),
      ],
    );
  }
}
