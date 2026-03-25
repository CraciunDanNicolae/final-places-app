import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:improved_places_app/providers/current_location_provider.dart';
import 'package:improved_places_app/providers/image_provider.dart';
import 'package:improved_places_app/providers/places_list.dart';
import 'package:improved_places_app/widgets/location_image.dart';
import 'package:improved_places_app/widgets/location_map.dart';

class AddPlace extends ConsumerStatefulWidget {
  const AddPlace({super.key});

  @override
  ConsumerState<AddPlace> createState() => _AddPlaceState();
}

class _AddPlaceState extends ConsumerState<AddPlace> {
  var _form = GlobalKey<FormState>();
  String? enteredTitle;
  File? image;
  PlaceLocation? location;
  bool isLoading = false;
  void setImage(File file) {
    image = file;
  }

  void setLocation(PlaceLocation item) {
    location = item;
  }

  void savePlace() async {
    if (_form.currentState!.validate() == false) {
      return;
    }
    if (image == null) {
      return;
    }
    if (location == null) {
      return;
    }
    _form.currentState?.save();
    setState(() {
      isLoading = true;
    });
    String user = FirebaseAuth.instance.currentUser!.uid;
    var storage = FirebaseStorage.instance
        .ref()
        .child('$user-images')
        .child('${location!.id}.jpg');
    await storage.putFile(image!);
    final imageURL = await storage.getDownloadURL();
    Place place = Place(
      image: imageURL,
      title: enteredTitle!,
      location: location!,
    );
    ref.read(placeList.notifier).addPlace(place, image!);
    setState(() {
      isLoading = false;
    });
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    image = ref.watch(imageProvider);
    location = ref.watch(currentLocationProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Add a location', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF4A3F8F),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 15),
          child: Form(
            key: _form,
            child: SingleChildScrollView(
              child: Column(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TextFormField(
                    decoration: InputDecoration(label: Text('Title')),
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.length < 4 ||
                          value.trim().length < 4) {
                        return 'The title must be at least 4 characters long';
                      }
                      return null;
                    },
                    onSaved: (newValue) => enteredTitle = newValue,
                  ),
                  LocationImage(function: setImage),
                  LocationMap(function: setLocation),
                  isLoading
                      ? CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: savePlace,
                          style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF2EC4B6)),
                          child: Text('Save place',style: TextStyle(color: Color(0xFF1C1B33)),),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
