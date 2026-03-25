import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:riverpod/legacy.dart';

class FavoritePlacesProvider extends StateNotifier<List<Place?>> {
  FavoritePlacesProvider() : super([]);
  Future<void> loadFavorites() async {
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
      List<Place?> list = documente.map((item) {
        if (item.data()['favorite'] == true) {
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
        } else {
          return null;
        }
      }).toList();

      state = list;
    } catch (eroare) {
      print(eroare);
    }
  }

  Future<bool> getStatus(Place place) async {
    String user = FirebaseAuth.instance.currentUser!.uid;
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('$user-places')
          .doc('${place.id}-place')
          .get();
      if (snapshot.data() != null) {
        Map<String, dynamic> placeData =
            snapshot.data() as Map<String, dynamic>;
        return placeData['favorite'];
      } else {
        return false;
      }
    } catch (error) {
      return false;
    }
  }

  Future<bool> addToFavorites(Place place) async {
    String user = FirebaseAuth.instance.currentUser!.uid;
    bool favroite = false;
    try {
      favroite = await getStatus(place);
      await FirebaseFirestore.instance
          .collection('$user-places')
          .doc('${place.id}-place')
          .update({
            'id': place.id,
            'title': place.title,
            'imageURL': place.image,
            'latitude': place.location.latitude,
            'longitude': place.location.longitude,
            'address': place.location.address,
            'locationID': place.location.id,
            'favorite': !favroite,
          });
      if (!favroite) {
        state = [...state, place];
      } else {
        if (state.isNotEmpty) {
          List<Place?> list = state
              .where((item) => item!.id != place.id)
              .toList();
          state = list;
        }
      }
      return !favroite;
    } catch (error) {
      return false;
    }
  }

  void removeFavorites(Place place, bool raspuns) {
    if (raspuns == true) {
      if (state.isNotEmpty) {
        state = state.where((item) => item?.id != place.id).toList();
      }
    }
  }
}

final favoritePlaces =
    StateNotifierProvider<FavoritePlacesProvider, List<Place?>>(
      (ref) => FavoritePlacesProvider(),
    );
