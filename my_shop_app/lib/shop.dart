import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_shop_app/drawer.dart';
import 'package:my_shop_app/basket_provider.dart';
import 'package:my_shop_app/basket.dart';

class Shop extends StatefulWidget {
  const Shop({super.key});

  @override
  State<Shop> createState() => _ShopState();
}

class _ShopState extends State<Shop> {
  final List<Map<String, dynamic>> products = List.generate(
    10,
    (index) => {
      'name': 'Product ${index + 1}',
      'price': 100.0 + (index * 10),
      'vendor': 'Vendor ${index + 1}',
      'color': Colors
          .primaries[index % Colors.primaries.length], // 🎨 dynamic colors
    },
  );

  @override
  Widget build(BuildContext context) {
    final basket = Provider.of<BasketProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BasketPage()),
                  );
                },
                icon: const Icon(Icons.shopping_cart),
              ),
              if (basket.items.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${basket.items.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Products',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final Color cardColor = product['color'].withOpacity(0.15);

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: product['color'].withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                    border: Border.all(
                      color: product['color'].withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: ListTile(
                    leading: Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: product['color'].withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.shopping_bag,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    title: Text(
                      product['name'],
                      style: TextStyle(
                        color: product['color'].shade900,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '₱${product['price']} • ${product['vendor']}',
                      style: TextStyle(color: product['color'].shade700),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_shopping_cart),
                      color: product['color'].shade800,
                      onPressed: () {
                        basket.addToBasket(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${product['name']} added to basket!',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
