import 'package:flutter/material.dart';

import '../models/shopping_model.dart';
import '../services/api_service.dart';

class ShoppingProvider
    extends ChangeNotifier {

  List<ShoppingItem> _items = [];

  List<ShoppingItem> get items =>
      _items;

  bool isLoading = false;

  Future<void> getItems() async {

    isLoading = true;
    notifyListeners();

    try {

      final data =
          await ApiService
              .getShoppingLists();

      _items = data
          .map<ShoppingItem>(
            (json) =>
                ShoppingItem
                    .fromJson(json),
          )
          .toList();

    } catch (e) {
      debugPrint(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }
}