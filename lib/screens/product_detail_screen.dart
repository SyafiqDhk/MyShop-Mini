import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Produk"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                product['icon'],
                size: 80,
                color: Colors.orange,
              ),
            ),
            SizedBox(height: 20),
            Text(
              product['name'],
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(
              product['price'],
              style: TextStyle(fontSize: 22, color: Colors.green),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Kembali"),
            )
          ],
        ),
      ),
    );
  }
}
