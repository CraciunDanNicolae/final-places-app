import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:improved_places_app/providers/favorites.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:improved_places_app/widgets/palce_item.dart';

class FavoritePlacesScreen extends ConsumerStatefulWidget {
  const FavoritePlacesScreen({super.key});

  @override
  ConsumerState<FavoritePlacesScreen> createState() =>
      _FavoritePlacesScreenState();
}

class _FavoritePlacesScreenState extends ConsumerState<FavoritePlacesScreen> {
  late Future<void> favorites;
  @override
  void initState() {
    super.initState();
    favorites = ref.read(favoritePlaces.notifier).loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    List<Place?> list = ref.watch(favoritePlaces); 
    List<Place> validList = list.whereType<Place>().toList();

    Widget content = Column(
      
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      
      children: [
        Opacity(opacity: 0.3, child: Icon(Icons.star, size: 70)),
        Text(
          'You do not have any favorites places',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ],
    );

    if (validList.isNotEmpty) {
      content = ListView.builder(
        itemCount: validList.length,
        itemBuilder: (ctx, index) => PalceItem(place: validList[index]),
      );
    }

    return Scaffold(
      body: FutureBuilder(
        future: favorites,
        builder: (ctx, snapshot) =>
            snapshot.connectionState == ConnectionState.waiting
            ? Center(child: CircularProgressIndicator())
            : content,
      ),
    );
  }
}
