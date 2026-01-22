class Transaction {
  int? id;
  int itemId;
  String type; // 'in' atau 'out'
  int quantity;
  DateTime date;

  Transaction({this.id, required this.itemId, required this.type, required this.quantity, required this.date});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemId': itemId,
      'type': type,
      'quantity': quantity,
      'date': date.toIso8601String(),
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'],
      itemId: map['itemId'],
      type: map['type'],
      quantity: map['quantity'],
      date: DateTime.parse(map['date']),
    );
  }
}