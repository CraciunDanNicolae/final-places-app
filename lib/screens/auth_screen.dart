import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  var _form = GlobalKey<FormState>();
  bool _isLogin = true;
  String? _email;
  String? _password;
  String? _username;
  File? image;
  bool _isAuthentificating = false;
  void takeImage() async {
    final imagePicker = ImagePicker();
    final takenImage = await imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 50,
      maxWidth: 200,
    );
    if (takenImage == null) {
      return;
    }

    setState(() {
      image = File(takenImage.path);
    });
  }

  void _submit() async {
    if (!_form.currentState!.validate()) {
      return;
    }
    UserCredential userCredential;
    _form.currentState!.save();
    setState(() {
      _isAuthentificating = true;
    });
    try {
      if (_isLogin) {
        userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _email!,
          password: _password!,
        );
        setState(() {
          _isAuthentificating = false;
        });
      } else {
        if (image == null) {
          setState(() {
            _isAuthentificating = false;
          });
          return;
        }
        userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: _email!,
              password: _password!,
            );

        final storageRef = FirebaseStorage.instance
            .ref()
            .child('user-image')
            .child('${userCredential.user!.uid}.jpg');
        await storageRef.putFile(image!);
        final imageUrl = await storageRef.getDownloadURL();
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
              'email': _email,
              'username': _username,
              'imageUrl': imageUrl,
            });
        setState(() {
          _isAuthentificating = false;
        });
      }
    } on FirebaseAuthException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.message!)));
      }
      setState(() {
        _isAuthentificating = false;
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Something went wrong! Try again later.')),
        );
      }
      setState(() {
        _isAuthentificating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> content = [
      ElevatedButton(
        onPressed: _submit,
        child: Text(_isLogin ? "Login" : "Sign Up"),
      ),
      TextButton(
        onPressed: () {
          setState(() {
            _isLogin = !_isLogin;
          });
        },
        child: Text(
          _isLogin ? "Create an account" : "I already have an account",
        ),
      ),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFF4A3F8F),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: 70),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icon.png', width: 180, height: 170),
              if (!_isLogin)
                GestureDetector(
                  onTap: takeImage,
                  child: CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.grey,
                    foregroundImage: image != null ? FileImage(image!) : null,
                    child: image == null ? Icon(Icons.camera) : null,
                  ),
                ),
              Card(
                borderOnForeground: true,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    vertical: 12,
                    horizontal: 20,
                  ),
                  child: Form(
                    key: _form,
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 8,
                        children: [
                          TextFormField(
                            decoration: InputDecoration(label: Text('Email')),
                            autocorrect: false,
                            keyboardType: TextInputType.emailAddress,
                            textCapitalization: TextCapitalization.none,
                            validator: (value) {
                              if (value == null ||
                                  !value.contains('@') ||
                                  value.isEmpty) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                            onSaved: (newValue) => _email = newValue,
                          ),
                          if (!_isLogin)
                            TextFormField(
                              decoration: InputDecoration(
                                label: Text('Username'),
                              ),
                              autocorrect: false,
                              keyboardType: TextInputType.emailAddress,
                              textCapitalization: TextCapitalization.none,
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty ||
                                    value.trim().length <= 1) {
                                  return 'Please enter a valid username';
                                }
                                return null;
                              },
                              onSaved: (newValue) => _username = newValue,
                            ),
                          TextFormField(
                            decoration: InputDecoration(label: Text('Password')),
                            autocorrect: false,
                            obscureText: true,
                            textCapitalization: TextCapitalization.none,
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  value.trim().length < 6) {
                                return 'Passwors must be at least 6 characters long';
                              }
                              return null;
                            },
                            onSaved: (newValue) => _password = newValue,
                          ),
                          if (_isAuthentificating)
                            CircularProgressIndicator()
                          else
                            ...content,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
