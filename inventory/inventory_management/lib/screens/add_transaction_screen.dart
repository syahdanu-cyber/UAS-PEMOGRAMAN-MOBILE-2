import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/provider.dart';
import '../models/item.dart';
import '../models/transaction.dart';

class AddTransactionScreen extends StatefulWidget {
  final Item item;
  AddTransactionScreen({required this.item});

  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  String _type = 'in';
  final _quantityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tambah Transaksi')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: _type,
              items: [
                DropdownMenuItem(value: 'in', child: Text('Barang Masuk')),
                DropdownMenuItem(value: 'out', child: Text('Barang Keluar')),
              ],
              onChanged: (value) => setState(() => _type = value!),
            ),
            TextField(
              controller: _quantityController,
              decoration: InputDecoration(labelText: 'Jumlah'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                int quantity = int.parse(_quantityController.text);
                Transaction transaction = Transaction(
                  itemId: widget.item.id!,
                  type: _type,
                  quantity: quantity,
                  date: DateTime.now(),
                );
                await Provider.of<InventoryProvider>(context, listen: false).addTransaction(transaction);
                Navigator.pop(context);
              },
              child: Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}