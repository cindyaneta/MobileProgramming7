import 'package:flutter/material.dart';
import '../model/User.dart';
import '../services/UserService.dart';

class Edituser extends StatefulWidget {
  final User user;
  const Edituser({super.key, required this.user});

  @override
  State<Edituser> createState() => _EdituserState();
}

class _EdituserState extends State<Edituser> {
  final _userNameController = TextEditingController();
  final _userTeleponController = TextEditingController();
  final _userDeskripsiController = TextEditingController();

  bool _validateName = false;
  bool _validateTelepon = false;
  bool _validateDeskripsi = false;

  final _userService = Userservice();

  @override
  void initState() {
    super.initState();
    _userNameController.text = widget.user.name ?? '';
    _userTeleponController.text = widget.user.telepon ?? '';
    _userDeskripsiController.text = widget.user.deskripsi ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CRUD pada SQLite")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('Edit data user'),
              const SizedBox(height: 15),
              TextField(
                controller: _userNameController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Masukan Nama',
                  labelText: 'Nama',
                  errorText: _validateName ? 'Nama tidak boleh kosong' : null,
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _userTeleponController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Masukan Nomor Telepon',
                  labelText: 'Telepon',
                  errorText: _validateTelepon
                      ? 'Nomor Telepon tidak boleh kosong'
                      : null,
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _userDeskripsiController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'Masukan Deskripsi',
                  labelText: 'Deskripsi',
                  errorText: _validateDeskripsi
                      ? 'Deskripsi tidak boleh kosong'
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  TextButton(
                    onPressed: () async {
                      setState(() {
                        _validateName = _userNameController.text.isEmpty;
                        _validateTelepon = _userTeleponController.text.isEmpty;
                        _validateDeskripsi =
                            _userDeskripsiController.text.isEmpty;
                      });

                      if (!_validateName &&
                          !_validateTelepon &&
                          !_validateDeskripsi) {
                        var user = User();
                        user.id = widget.user.id;
                        user.name = _userNameController.text;
                        user.telepon = _userTeleponController.text;
                        user.deskripsi = _userDeskripsiController.text;

                        var result = await _userService.UpdateUser(user);
                        Navigator.pop(context, result);
                      }
                    },
                    child: const Text("Perbarui Detail"),
                  ),
                  const SizedBox(width: 15),
                  TextButton(
                    onPressed: () {
                      _userNameController.clear();
                      _userTeleponController.clear();
                      _userDeskripsiController.clear();
                    },
                    child: const Text("Hapus Detail"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
