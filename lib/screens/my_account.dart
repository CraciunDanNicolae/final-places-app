import 'package:flutter/material.dart';
import 'package:improved_places_app/providers/user_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyAccountScreen extends ConsumerStatefulWidget {
  const MyAccountScreen({super.key});

  @override
  ConsumerState<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends ConsumerState<MyAccountScreen> {
  late Future<void> userData;
  String? newName;
  var _form = GlobalKey<FormState>();
  bool isChanging = false;
  @override
  void initState() {
    super.initState();
    userData = ref.read(userinfo.notifier).getUrl();
  }

  void makeChanges() async {
    if (!_form.currentState!.validate()) {
      return;
    }
    setState(() {
      isChanging = true;
    });
    _form.currentState!.save();
    await ref.read(userinfo.notifier).changeUsername(newName!, context);
    setState(() {
      isChanging = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> user = ref.watch(userinfo);
    return Scaffold(
      appBar: AppBar(
        title: Text('My Account'),
        backgroundColor: const Color.fromARGB(198, 9, 2, 86),
      ),
      body: FutureBuilder(
        future: userData,
        builder: (context, snapshot) =>
            snapshot.connectionState == ConnectionState.waiting
            ? Center(child: CircularProgressIndicator())
            : Padding(
                padding: EdgeInsetsGeometry.directional(top: 10),
                child: Container(
                  width: double.infinity,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      spacing: 15,
                      children: [
                        CircleAvatar(
                          radius: 70,
                          backgroundImage: NetworkImage(user['imageUrl']),
                        ),
                        Text(
                          '@${user['username']}',
                          style: TextStyle(fontSize: 17),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.email),
                            SizedBox(width: 10),
                            Text(user['email'], style: TextStyle(fontSize: 17)),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Form(
                            key: _form,
                            child: Column(
                              spacing: 15,
                              children: [
                                TextFormField(
                                  decoration: InputDecoration(
                                    label: Text('Type new username'),
                                  ),
                                  validator: (value) {
                                    if (value == null ||
                                        value.isEmpty ||
                                        value.trim().length <= 1) {
                                      return 'Please enter a valid username';
                                    }
                                    return null;
                                  },
                                  onSaved: (newValue) => newName = newValue,
                                ),
                                isChanging
                                    ? CircularProgressIndicator()
                                    : ElevatedButton(
                                        onPressed: makeChanges,
                                        child: Text('Change username'),
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
