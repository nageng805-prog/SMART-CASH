import 'package:flutter/material.dart';
import '../../database/product_db.dart';
import '../../models/product.dart';
import 'product_form.dart';

class ProductList extends StatefulWidget {
  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  List<Product> data = [];

  void load() async {
    data = await ProductDB.getAll();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Produk")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => ProductForm()));
          load();
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (c, i) {
          final p = data[i];
          return Card(
            child: ListTile(
              title: Text(p.name),
              subtitle: Text("Rp ${p.price} | Stok ${p.stock}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  await ProductDB.delete(p.id!);
                  load();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
