import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:improved_places_app/providers/favorites.dart';
import 'package:improved_places_app/screens/choose_location_screen.dart';

class PlaceDetails extends ConsumerStatefulWidget {
  final Place place;
  const PlaceDetails({super.key, required this.place});

  @override
  ConsumerState<PlaceDetails> createState() => _PlaceDetailsState();
}

class _PlaceDetailsState extends ConsumerState<PlaceDetails> {
  bool favorite = false;
  void function() async {
    bool status = await ref
        .read(favoritePlaces.notifier)
        .getStatus(widget.place);
    if (mounted) {
      setState(() {
        favorite = status;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    function();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(198, 9, 2, 86),
        title: Center(
          child: Image.asset(
            'assets/icon.png',
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        shadowColor: Colors.black,
        actions: [
          IconButton(
            onPressed: () async {
              bool isFav = await ref
                  .read(favoritePlaces.notifier)
                  .addToFavorites(widget.place);
              if (mounted) {
                setState(() {
                  favorite = isFav;
                });
              }
            },
            icon: favorite == true
                ? Icon(Icons.star_outlined, color: Colors.white)
                : Icon(Icons.star_border, color: Colors.white),
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.network(
            widget.place.image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (ctx) => ChooseLocationScreen(
                          isChoosing: false,
                          location: widget.place.location,
                        ),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 70,
                    foregroundImage: NetworkImage(
                      'https://places-backend-server-srfe.onrender.com/api/imageURL?lat=${widget.place.location.latitude}&lng=${widget.place.location!.longitude}',
                    ),
                  ),
                ),
                Container(
                  height: 250,
                  width: double.infinity,
                  color: Colors.black54,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                      child: Text(
                        textAlign: TextAlign.center,
                        widget.place.location.address,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
