import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:riverpod/legacy.dart';

class PlacesListProvider extends StateNotifier<List<Place>> {
  PlacesListProvider() : super([]);
  Future<void> initializePlaces() async {
    String user = FirebaseAuth.instance.currentUser!.uid;
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('$user-places')
          .get();
      if (snapshot.docs.isEmpty) {
        return;
      }

      List<QueryDocumentSnapshot<Map<String, dynamic>>> documente =
          snapshot.docs;
      List<Place> list = documente.map((item) {
        PlaceLocation location = PlaceLocation(
          latitude: item.data()['latitude'],
          longitude: item.data()['longitude'],
          address: item.data()['address'],
          id: item.data()['locationID'],
        );
        return Place(
          id: item.data()['id'],
          image: item.data()['imageURL'],
          title: item.data()['title'],
          location: location,
        );
      }).toList();
      state = list;
    } catch (eroare) {
      print(eroare);
    }
  }

  void addPlace(Place place, File image) async {
    String user = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection('$user-places')
        .doc('${place.id}-place')
        .set({
          'id': place.id,
          'title': place.title,
          'imageURL': place.image,
          'latitude': place.location.latitude,
          'longitude': place.location.longitude,
          'address': place.location.address,
          'locationID': place.location.id,
          'favorite': false,
        });

    if (state == []) {
      state = [place];
    } else {
      state = [...state, place];
    }
  }

  void removePlace(Place place, BuildContext context, bool raspuns) async {
    if (raspuns == true) {
      String user = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection('$user-places')
          .doc('${place.id}-place')
          .delete();
      await FirebaseStorage.instance
          .ref()
          .child('$user-images')
          .child('${place.location.id}.jpg')
          .delete();
      List<Place> list = state.where((item) => item.id != place.id).toList();
      state = list;
    }
  }

}

final placeList = StateNotifierProvider<PlacesListProvider, List<Place>>(
  (ref) => PlacesListProvider(),
);
