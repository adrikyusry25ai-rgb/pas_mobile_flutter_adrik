import 'package:flutter/material.dart';

class PasProfilePage extends StatelessWidget {
  const PasProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 91, 108, 151),
      appBar: AppBar(
      backgroundColor: Color.fromARGB(255, 91, 108, 151),

      ),
      body: Column(
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                      radius: 65,
                      backgroundColor: Color.fromARGB(255, 230, 230, 230),
                      backgroundImage: AssetImage('asset/images/adrik.png'), 
                    ),
                const SizedBox(height: 12),
                const Text(
                  "Ahmad Adrik Yusry",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "kelas: 11 PPLG 3",
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const SizedBox(height: 4),
                const Text(
                  "absen: 01",
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const SizedBox(height: 4),
                const Text(
                  "BIO: ",
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(Icons.email),
                    title: Text("adrikyusry@gmail.com"),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.phone),
                    title: Text("087813766602"),
                  ),
                  Divider(height: 0),
                  ListTile(
                    leading: Icon(Icons.location_on),
                    title: Text("Kudus, Jawa Tengah"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}