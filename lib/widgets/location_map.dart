import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:improved_places_app/providers/current_location_provider.dart';
import 'package:improved_places_app/screens/choose_location_screen.dart';

class LocationMap extends ConsumerStatefulWidget {
  const LocationMap({super.key, required this.function});
  final void Function(PlaceLocation item) function;
  @override
  ConsumerState<LocationMap> createState() => _LocationMapState();
}

class _LocationMapState extends ConsumerState<LocationMap> {
  PlaceLocation? location;
  String? imageURL;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(currentLocationProvider.notifier).resetLocation();
    });
  }

  @override
  Widget build(BuildContext context) {
    location = ref.watch(currentLocationProvider);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 300,
          height: 350,
          decoration: BoxDecoration(
            border: BoxBorder.all(color: Color(0xFFE2E0F0), width: 1),
            color: Color(0xFFE0F7F5),
          ),
          child: location != null
              ? Image.network(
                  'https://places-backend-server-srfe.onrender.com/api/imageURL?lat=${location!.latitude}&lng=${location!.longitude}',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                )
              : null,
        ),
        isLoading == true
            ? CircularProgressIndicator()
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      setState(() {
                        isLoading = true;
                      });
                      await ref
                          .read(currentLocationProvider.notifier)
                          .getCurrentLocation();
                      setState(() {
                        isLoading = false;
                      });
                      if (location == null) {
                        return;
                      }
                      widget.function(location!);
                    },
                    label: Text('Current location'),
                    icon: Icon(Icons.location_on_outlined),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      final LatLng? place = await Navigator.of(context)
                          .push<LatLng>(
                            MaterialPageRoute(
                              builder: (ctx) => ChooseLocationScreen(),
                            ),
                          );
                      if (place == null) {
                        return;
                      }
                      setState(() {
                        isLoading = true;
                      });
                      await ref
                          .read(currentLocationProvider.notifier)
                          .chooseLocation(place);
                      setState(() {
                        isLoading = false;
                      });
                      if (location == null) {
                        return;
                      }
                      widget.function(location!);
                    },
                    label: Text('Select a location'),
                    icon: Icon(Icons.map),
                  ),
                ],
              ),
      ],
    );
  }
}
