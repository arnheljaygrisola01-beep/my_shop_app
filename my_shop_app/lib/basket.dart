import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_shop_app/basket_provider.dart';
import 'package:my_shop_app/drawer.dart';

class BasketPage extends StatelessWidget {
  const BasketPage({super.key});

  @override
  Widget build(BuildContext context) {
    final basket = Provider.of<BasketProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('My Basket')),
      drawer: const AppDrawer(),
      body: basket.items.isEmpty
          ? const Center(child: Text('Your basket is empty!'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: basket.items.length,
                    itemBuilder: (context, index) {
                      final item = basket.items[index];
                      return ListTile(
                        title: Text(item['name']),
                        subtitle: Text('₱${item['price']}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => basket.removeFromBasket(index),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Total: ₱${basket.totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
