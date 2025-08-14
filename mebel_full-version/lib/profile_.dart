import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Profil"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Sunnatullokh",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            "sunnatullokh@gmail.com",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 30),
          ListTile(
            leading: Icon(Icons.settings, color: Colors.black),
            title: Text("Sozlamalar"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag, color: Colors.black),
            title: Text("Buyurtmalarim"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("Chiqish"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              // chiqish funksiyasi shu yerga yoziladi
            },
          ),
        ],
      ),
    );
  }
}
