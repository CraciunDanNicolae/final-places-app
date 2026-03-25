import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:improved_places_app/models/place.dart';
import 'package:improved_places_app/providers/favorites.dart';
import 'package:improved_places_app/providers/places_list.dart';
import 'package:improved_places_app/screens/place_details.dart';

class PalceItem extends ConsumerStatefulWidget {
  const PalceItem({super.key, required this.place});
  final Place place;

  @override
  ConsumerState<PalceItem> createState() => _PalceItem();
}

class _PalceItem extends ConsumerState<PalceItem> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: newMethod(ref, widget.place, context),
    );
  }

  Slidable newMethod(WidgetRef ref, Place place, BuildContext context) {
    return Slidable(
      key: ValueKey(place.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.6,
        children: [
          CustomSlidableAction(
            onPressed: (context) async {
              bool? raspuns = await showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return AlertDialog(
                    content: Text(
                      "Atentie! Sunteti sigur ca vreti sa stergeti acest loc? Daca alegeti sa il stergeti va fi sters permanent",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(false);
                        },
                        child: Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop(true);
                        },
                        child: Text('Accept'),
                      ),
                    ],
                  );
                },
              );
              if (raspuns == null) return;
              ref.read(favoritePlaces.notifier).removeFavorites(place,raspuns);
              ref.read(placeList.notifier).removePlace(place, context, raspuns);
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/trash_icon.svg',
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Delete',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      child: ListTile(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (ctx) => PlaceDetails(place: place)),
          );
        },
        leading: CircleAvatar(foregroundImage: NetworkImage(place.image)),
        title: Text(
          place.title,
          style: TextStyle(color: Colors.black, fontSize: 17),
        ),
        subtitle: Text(
          place.location.address,
          style: TextStyle(color: Colors.black54, fontSize: 10),
        ),
        style: ListTileStyle.drawer,
      ),
    );
  }
}
