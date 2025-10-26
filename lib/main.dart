import 'package:flutter/material.dart';
import 'screens/AddUser.dart';
import 'screens/EditUser.dart';
import 'screens/ViewUsers.dart';
import 'services/UserService.dart';
import 'model/User.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SQLite CRUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<User> _userList = [];
  final _userService = Userservice();
  bool _isLoading = false;

  Future<void> getAllUserDetails() async {
    setState(() => _isLoading = true);
    var users = await _userService.readAllUsers();
    List<User> tempList = [];

    for (var user in users) {
      var u = User()
        ..id = user['id']
        ..name = user['name']
        ..telepon = user['telepon']
        ..deskripsi = user['deskripsi'];
      tempList.add(u);
    }

    setState(() {
      _userList = tempList;
      _isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getAllUserDetails();
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _deleteDialog(BuildContext context, userId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Are You Sure to Delete'),
        actions: [
          TextButton(
            onPressed: () async {
              await _userService.deleteUser(userId);
              Navigator.pop(context);
              getAllUserDetails();
              _showSnackBar('User Detail Deleted Success');
            },
            child: const Text('Delete'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite CRUD")),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _userList.isEmpty
          ? const Center(
          child: Text('No users yet\nTap + to add a user',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey)))
          : ListView.builder(
        itemCount: _userList.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => Viewusers(user: _userList[index])),
              );
            },
            leading: const Icon(Icons.person),
            title: Text(_userList[index].name ?? ''),
            subtitle: Text(_userList[index].telepon ?? ''),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.teal),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              Edituser(user: _userList[index])),
                    ).then((data) {
                      if (data != null) {
                        getAllUserDetails();
                        _showSnackBar('User Detail Updated Success');
                      }
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () =>
                      _deleteDialog(context, _userList[index].id),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Adduser()),
          ).then((data) {
            if (data != null) {
              getAllUserDetails();
              _showSnackBar('User Detail Added Success');
            }
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
