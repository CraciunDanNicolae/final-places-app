import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:improved_places_app/screens/my_account.dart';

class PlacesBoxDrawer extends StatefulWidget {
  const PlacesBoxDrawer({super.key});

  @override
  State<PlacesBoxDrawer> createState() => _PlacesBoxDrawerState();
}

class _PlacesBoxDrawerState extends State<PlacesBoxDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      shadowColor:Colors.white ,
      width: 250,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 220,
            color: const Color.fromARGB(198, 9, 2, 86),
          ),
          ListTile(
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (ctx) => MyAccountScreen()));
            },
            leading: Icon(Icons.person),
            title: Text('My Account'),
          ),
          ListTile(
            onTap: () {
              FirebaseAuth.instance.signOut();
            },
            leading: Icon(Icons.exit_to_app),
            title: Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
