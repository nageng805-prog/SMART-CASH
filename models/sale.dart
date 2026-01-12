class Sale {
  int? id;
  String product;
  int qty;
  int total;
  String date;

  Sale({
    this.id,
    required this.product,
    required this.qty,
    required this.total,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product': product,
      'qty': qty,
      'total': total,
      'date': date,
    };
  }
}
