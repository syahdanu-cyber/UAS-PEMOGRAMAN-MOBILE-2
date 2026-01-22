import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../provider/provider.dart';
import '../models/item.dart';
import '../models/transaction.dart';
import 'add_transaction_screen.dart';

class ItemDetailScreen extends StatefulWidget {
  final Item item;
  ItemDetailScreen({required this.item});

  @override
  _ItemDetailScreenState createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  List<Transaction> _transactions = [];

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    _transactions = await Provider.of<InventoryProvider>(context, listen: false).getTransactions(widget.item.id!);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.name)),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Stok Saat Ini: ${widget.item.stock}', style: TextStyle(fontSize: 20)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _transactions.length,
              itemBuilder: (context, index) {
                Transaction t = _transactions[index];
                return ListTile(
                  title: Text('${t.type == 'in' ? 'Masuk' : 'Keluar'} ${t.quantity}'),
                  subtitle: Text(DateFormat('yyyy-MM-dd').format(t.date)),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddTransactionScreen(item: widget.item)),
        ),
        child: Icon(Icons.add),
      ),
    );
  }
}