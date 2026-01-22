import 'package:flutter/material.dart';
import '../models/item.dart';
import '../models/transactions.dart';
import '../services/database_helper.dart';

class InventoryProvider with ChangeNotifier {
  List<Item> _items = [];
  List<Item> get items => _items;

  Future<void> loadItems() async {
    _items = await DatabaseHelper().getItems();
    notifyListeners();
  }

  Future<void> addItem(Item item) async {
    await DatabaseHelper().insertItem(item);
    await loadItems();
  }

  Future<void> updateItem(Item item) async {
    await DatabaseHelper().updateItem(item);
    await loadItems();
  }

  Future<void> deleteItem(int id) async {
    await DatabaseHelper().deleteItem(id);
    await loadItems();
  }

  Future<void> addTransaction(Transaction transaction) async {
    await DatabaseHelper().insertTransaction(transaction);
    // Update stok barang
    Item item = _items.firstWhere((i) => i.id == transaction.itemId);
    if (transaction.type == 'in') {
      item.stock += transaction.quantity;
    } else {
      item.stock -= transaction.quantity;
    }
    await updateItem(item);
  }

  Future<List<Transaction>> getTransactions(int itemId) async {
    return await DatabaseHelper().getTransactions(itemId);
  }
}