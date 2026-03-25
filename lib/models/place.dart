import 'package:uuid/uuid.dart';

var uuid = Uuid();

class PlaceLocation {
  PlaceLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    this.id,
  }) {
    id ??= id = uuid.v4();
  }
  String? id;
  final double latitude;
  final double longitude;
  final String address;
}

class Place {
  Place({
    required this.image,
    required this.title,
    required this.location,
    this.id,
  }) {
    id ??= id = uuid.v4();
  }
  String? id;
  final String title;
  final String image;
  final PlaceLocation location;
}
