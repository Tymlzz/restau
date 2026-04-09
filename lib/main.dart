import 'package:flutter/material.dart';
import 'dashboad.dart';
import 'db_helper.dart';
import 'mainPage.dart';
final DBHelper dbHelper = DBHelper();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  List<Map<String,dynamic>> users = [];

  void loadUsers() async {
    final data = await dbHelper.getUsers();
    setState(() {
      users = data;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    lastController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  hintText: "Muhammad",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: lastController,
                decoration: const InputDecoration(
                  labelText: "Last Name",
                  hintText: "Jean",
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: "Address",
                  hintText: "New NRI",
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async{
                  String name = nameController.text;
                  String lastname = lastController.text;
                  String address = addressController.text;

                  await dbHelper.insertUser(name, lastname, address);
                  loadUsers();
                  print("Data Saved!");

                  nameController.clear();
                  lastController.clear();
                  addressController.clear();
                },
                child: const Text("Save"),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(users[index]['name']),
                      subtitle: Text(
                        "${users[index]['lastname']} - ${users[index]['address']}",
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}