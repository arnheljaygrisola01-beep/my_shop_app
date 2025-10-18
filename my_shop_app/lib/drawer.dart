import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _navigate(BuildContext context, String route) {
    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Text(
              'My Grocery Menu',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text('Shop'),
            onTap: () => _navigate(context, '/shop'),
          ),
          ListTile(
            leading: const Icon(Icons.article),
            title: const Text('Newsstand'),
            onTap: () => _navigate(context, '/newsstand'),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Who We Are'),
            onTap: () => _navigate(context, '/info'),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('My Profile'),
            onTap: () => _navigate(context, '/profile'),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_basket_outlined),
            title: const Text('Basket'),
            onTap: () => _navigate(context, '/basket'),
          ),
        ],
      ),
    );
  }
}
