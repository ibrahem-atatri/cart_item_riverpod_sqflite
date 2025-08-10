import 'package:cart_item_riverpod_sqflite/model/item_model.dart';
import 'package:cart_item_riverpod_sqflite/providers/cart_item_provider.dart';
import 'package:cart_item_riverpod_sqflite/screens/cart_page.dart';
import 'package:cart_item_riverpod_sqflite/widgets/home_page_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Item> items = ref.watch(cartItemsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Shop'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.teal[300]),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            return HomePageListItem(
              index: index,
            ); // reference cloning when send an argument to widget
          },
        ),
      ),
    );
  }
}
