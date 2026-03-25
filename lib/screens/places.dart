import 'package:flutter/material.dart';
import 'package:improved_places_app/screens/add_place.dart';
import 'package:improved_places_app/screens/favorite_places.dart';
import 'package:improved_places_app/screens/regular_places.dart';
import 'package:improved_places_app/widgets/places_box_drawer.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color.fromARGB(198, 9, 2, 86),
        title: Image.asset(
          'assets/icon.png',
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
        shadowColor: Colors.black,
        actions: [
          if (currentIndex == 0)
            IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (ctx) => AddPlace()));
              },
              icon: Icon(Icons.add, color: Colors.white),
            ),
        ],
      ),
      drawer: PlacesBoxDrawer(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) => setState(() {
          currentIndex = value;
        }),
        backgroundColor: const Color.fromARGB(139, 90, 174, 242),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.place), label: 'Places'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
      body: currentIndex == 0 ? RegularPlaces() : FavoritePlacesScreen(),
    );
  }
}
