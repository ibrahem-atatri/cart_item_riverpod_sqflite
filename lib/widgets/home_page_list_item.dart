import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_item_provider.dart';

class HomePageListItem extends ConsumerWidget {
  HomePageListItem({required this.index});
  int index;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartItemsProvider);

    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color.fromRGBO(
                  items[index].r,
                  items[index].g,
                  items[index].b,
                  1,
                ),
              ),
            ),
            SizedBox(width: 20),
            Text(items[index].title),
            Spacer(flex: 1),
            IconButton(
              onPressed: () {
                ref.read(cartItemsProvider.notifier).addToCart(items[index]);
              },
              icon:
                  items[index].favorite == 1
                      ? Icon(Icons.check, color: Colors.teal)
                      : Icon(Icons.add_shopping_cart, color: Colors.teal),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
      ],
    );
  }
}
