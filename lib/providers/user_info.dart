import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riverpod/legacy.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserInfoProvider extends StateNotifier<Map<String, dynamic>> {
  UserInfoProvider() : super({});

  Future<void> getUrl() async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .get();
      if (snapshot.data() != null) {
        Map<String, dynamic> userData = snapshot.data() as Map<String, dynamic>;

        state = userData;
      } else {
        return;
      }
    } catch (error) {
      return;
    }
  }

  Future<void> changeUsername(String newName, BuildContext context) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .update({
            'email': state['email'],
            'imageUrl': state['imageUrl'],
            'username': newName,
          });
      state = {
        'email': state['email'],
        'imageUrl': state['imageUrl'],
        'username': newName,
      };
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Username has been succesfully changed",style: GoogleFonts.actor(),),backgroundColor: const Color.fromARGB(255, 9, 213, 16),),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("$error"),backgroundColor: const Color.fromARGB(255, 212, 4, 4)));
    }
  }
}

final userinfo = StateNotifierProvider<UserInfoProvider, Map<String, dynamic>>(
  (ref) => UserInfoProvider(),
);
