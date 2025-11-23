import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "MyShop Mini",
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {
      "name": "Makanan",
      "image": "https://cdn-icons-png.flaticon.com/512/878/878052.png"
    },
    {
      "name": "Minuman",
      "image": "https://cdn-icons-png.flaticon.com/512/3075/3075977.png"
    },
    {
      "name": "Elektronik",
      "image": "https://cdn-icons-png.flaticon.com/512/2920/2920277.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MyShop Mini"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Text(
            "Kategori Produk",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: categories.map((category) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProductListScreen(category: category["name"]),
                    ),
                  );
                },
                child: Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Container(
                    width: 100,
                    height: 120,
                    padding: EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.network(
                          category["image"],
                          width: 50,
                          height: 50,
                        ),
                        SizedBox(height: 5),
                        Text(category["name"]),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          )
        ],
      ),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  final String category;

  ProductListScreen({required this.category});

  final Map<String, List<Map<String, dynamic>>> productData = {
    "Makanan": [
      {
        "name": "Burger",
        "image": "https://cdn-icons-png.flaticon.com/512/878/878052.png",
        "price": 25000,
      },
      {
        "name": "Pizza",
        "image": "https://cdn-icons-png.flaticon.com/512/3595/3595455.png",
        "price": 50000,
      },
    ],
    "Minuman": [
      {
        "name": "Cola",
        "image": "https://cdn-icons-png.flaticon.com/512/3075/3075977.png",
        "price": 10000,
      },
      {
        "name": "Kopi",
        "image": "https://cdn-icons-png.flaticon.com/512/415/415733.png",
        "price": 15000,
      },
    ],
    "Elektronik": [
      {
        "name": "Laptop",
        "image": "https://cdn-icons-png.flaticon.com/512/2920/2920277.png",
        "price": 8500000,
      },
      {
        "name": "Headphone",
        "image": "https://cdn-icons-png.flaticon.com/512/1033/1033369.png",
        "price": 300000,
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = productData[category]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // ✅ back icon
          },
        ),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(10),
        children: products.map((product) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: product),
                ),
              );
            },
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(product["image"] as String,
                      width: 70, height: 70),
                  SizedBox(height: 10),
                  Text(product["name"] as String,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Rp ${product["price"]}"),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product["name"] as String),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // ✅ back icon
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(product["image"] as String, width: 120, height: 120),
            SizedBox(height: 20),
            Text(
              product["name"] as String,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "Rp ${product["price"]}",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
