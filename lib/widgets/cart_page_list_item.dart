import 'package:cart_item_riverpod_sqflite/providers/cart_item_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartPageListItem extends ConsumerWidget {
  const CartPageListItem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartItemsProvider);
    final items = [
      for (var item in cartItems)
        if (item.favorite == 1) item,
    ];
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(item.r, item.g, item.b, 1),
                  ),
                ),
                SizedBox(width: 20),
                Text(item.title),
                Spacer(flex: 1),
                IconButton(
                  onPressed: () {
                    ref.read(cartItemsProvider.notifier).addToCart(item);
                  },
                  icon: Icon(Icons.check, color: Colors.teal),
                ),
              ],
            ),
            Divider(color: Colors.grey[300]),
          ],
        );
      },
    );
  }
}
