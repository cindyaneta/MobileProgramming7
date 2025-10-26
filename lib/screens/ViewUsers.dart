import 'package:flutter/material.dart';
import '../model/User.dart';

class Viewusers extends StatelessWidget {
  final User user;
  const Viewusers({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CRUD pada SQLite")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text("Detail", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Row(children: [const Text('Nama: '), Text(user.name ?? '')]),
            const SizedBox(height: 20),
            Row(children: [const Text('No Telepon: '), Text(user.telepon ?? '')]),
            const SizedBox(height: 20),
            const Text('Deskripsi:'),
            const SizedBox(height: 10),
            Text(user.deskripsi ?? ''),
          ],
        ),
      ),
    );
  }
}
