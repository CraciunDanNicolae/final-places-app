import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:improved_places_app/models/place.dart';

class ChooseLocationScreen extends StatefulWidget {
  final PlaceLocation? location;
  final bool isChoosing;

  const ChooseLocationScreen({
    super.key,
    this.location,
    this.isChoosing = true,
  });

  @override
  State<ChooseLocationScreen> createState() => _ChooseLocationScreenState();
}

class _ChooseLocationScreenState extends State<ChooseLocationScreen> {
  LatLng? _pickedPosition;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isChoosing ? 'Choose a location' : 'Places location',
        ),
        actions: [
          if (widget.isChoosing)
            IconButton(
              onPressed: () {
                _pickedPosition ??= _pickedPosition = LatLng(37.422, -122.084);

                Navigator.of(context).pop(_pickedPosition);
              },
              icon: Icon(Icons.save),
            ),
        ],
      ),
      body: GoogleMap(
        onTap: widget.isChoosing
            ? (position) {
                setState(() {
                  _pickedPosition = position;
                });
              }
            : null,
        initialCameraPosition: CameraPosition(
          target: _pickedPosition != null && widget.isChoosing == true
              ? _pickedPosition!
              : widget.location != null
              ? LatLng(widget.location!.latitude, widget.location!.longitude)
              : LatLng(37.422, -122.084),
          zoom: 16,
        ),
        markers: {
          Marker(
            markerId: MarkerId('m1'),
            position: _pickedPosition != null
                ? _pickedPosition!
                : widget.location != null
                ? LatLng(widget.location!.latitude, widget.location!.longitude)
                : LatLng(37.422, -122.084),
          ),
        },
      ),
    );
  }
}
