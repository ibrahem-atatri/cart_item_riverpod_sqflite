import 'dart:core';
import 'package:cart_item_riverpod_sqflite/servieces/items_db.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'item_model.dart';

class CartItemsModel extends StateNotifier<List<Item>> {
  CartItemsModel() : super([]) {
    loadCart();
  }

  // Future<UnmodifiableListView<Item>> get getItem async =>
  //     UnmodifiableListView(await FileStorage().readItem());

  Future<void> loadCart() async {
    List<Item> items = await ItemsDB.getItems();
    state = [...items];
  }

  Future<void> addToCart(Item item) async {
    Item updateItem = item.copyWith(favorite: item.favorite == 0 ? 1 : 0);
    await ItemsDB().updateItem(updateItem);
    await loadCart();
  }
}
