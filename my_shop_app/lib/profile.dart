import 'package:flutter/material.dart';
import 'package:my_shop_app/drawer.dart';

class MyProfilePage extends StatelessWidget {
  const MyProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color mainColor = Colors.blueAccent; // 🌈 Change this for theme color

    return Scaffold(
      appBar: AppBar(
        backgroundColor: mainColor,
        title: const Text('My Profile', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            // 🧑 Profile Icon
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [mainColor.withOpacity(0.8), mainColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: mainColor.withOpacity(0.4),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(10),
              child: const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 70, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Arnhel Jay Grisola',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            const Text(
              'arnheljaygrisola@example.com',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 30),

            // 🏠 Info Tiles
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: const [
                  ListTile(
                    leading: Icon(
                      Icons.location_on_outlined,
                      color: Colors.blueAccent,
                    ),
                    title: Text('Address'),
                    subtitle: Text('Cabadbaran City, Philippines'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone_outlined, color: Colors.green),
                    title: Text('Phone'),
                    subtitle: Text('+63 912 345 6789'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 🔐 Sign In Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              icon: const Icon(Icons.login),
              label: const Text(
                'Sign In',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: mainColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
