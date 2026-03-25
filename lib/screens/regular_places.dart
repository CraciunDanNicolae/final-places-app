import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:improved_places_app/providers/places_list.dart';
import 'package:improved_places_app/widgets/palce_item.dart';

class RegularPlaces extends ConsumerStatefulWidget {
  const RegularPlaces({super.key});

  @override
  ConsumerState<RegularPlaces> createState() => _RegularPlacesState();
}

class _RegularPlacesState extends ConsumerState<RegularPlaces> {
  late Future<void> places;
  @override
  void initState() {
    super.initState();
    places = ref.read(placeList.notifier).initializePlaces();
  }

  @override
  Widget build(BuildContext context) {
    List<Place> list = ref.watch(placeList);
    Widget content = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Opacity(opacity: 0.4, child: Icon(Icons.travel_explore, size: 130)),
          Text('You currently have no places', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
    if (list.isNotEmpty) {
      content = ListView.builder(
        itemCount: list.length,
        itemBuilder: (ctx, index) => Dismissible(
          key: ValueKey(list[index]),
          onDismissed: (direction) async {},

          child: PalceItem(place: list[index]),
        ),
      );
    }
    return FutureBuilder(
      future: places,
      builder: (ctx, snapshot) =>
          snapshot.connectionState == ConnectionState.waiting
          ? Center(child: CircularProgressIndicator())
          : content,
    );
  }
}
