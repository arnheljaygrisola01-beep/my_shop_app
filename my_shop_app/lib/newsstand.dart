import 'package:flutter/material.dart';
import 'package:my_shop_app/drawer.dart';

class NewsstandScreen extends StatelessWidget {
  const NewsstandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> newsItems = [
      {
        'title': 'Tech Innovations 2025',
        'icon': Icons.computer,
        'color': Colors.blue,
      },
      {
        'title': 'Global Travel Trends',
        'icon': Icons.flight_takeoff,
        'color': Colors.orange,
      },
      {
        'title': 'Health & Fitness Today',
        'icon': Icons.fitness_center,
        'color': Colors.green,
      },
      {'title': 'Fashion Weekly', 'icon': Icons.style, 'color': Colors.pink},
      {
        'title': 'Business Insights',
        'icon': Icons.business_center,
        'color': Colors.purple,
      },
      {
        'title': 'Art & Culture Review',
        'icon': Icons.palette,
        'color': Colors.red,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: true,
        title: const Text(
          "Newsstand",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: newsItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final item = newsItems[index];
            return GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Opened ${item['title']}")),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: item['color'].withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: item['color'].withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  border: Border.all(
                    color: item['color'].withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'], size: 64, color: item['color']),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        item['title'],
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
