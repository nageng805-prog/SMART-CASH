import 'package:flutter/material.dart';
import '../../database/product_db.dart';
import '../../models/product.dart';

class ProductForm extends StatelessWidget {
  final name = TextEditingController();
  final price = TextEditingController();
  final stock = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Produk")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Harga")),
            TextField(controller: stock, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Stok")),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await ProductDB.insert(
                  Product(
                    name: name.text,
                    price: int.parse(price.text),
                    stock: int.parse(stock.text),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}
