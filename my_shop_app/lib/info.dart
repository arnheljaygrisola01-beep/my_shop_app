import 'package:flutter/material.dart';
import 'package:my_shop_app/drawer.dart';

class Info extends StatelessWidget {
  const Info({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Who We Are')),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildDesignCard(
                    Colors.deepPurple,
                    Icons.local_grocery_store,
                  ),
                  _buildDesignCard(Colors.orange, Icons.delivery_dining),
                  _buildDesignCard(Colors.blue, Icons.people_alt),
                  _buildDesignCard(Colors.green, Icons.thumb_up_alt_outlined),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesignCard(Color color, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: Icon(icon, size: 48, color: Colors.white)),
    );
  }
}
