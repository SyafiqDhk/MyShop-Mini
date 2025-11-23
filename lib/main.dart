import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

// =======================================
// HOME SCREEN
// =======================================
class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "Makanan", "icon": "🍔"},
    {"name": "Minuman", "icon": "🍹"},
    {"name": "Elektronik", "icon": "🎧"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MyShop Mini"),
        backgroundColor: Colors.blue,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        itemCount: categories.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          var category = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductListScreen(
                    title: category["name"],
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(category["icon"], style: TextStyle(fontSize: 50)),
                  SizedBox(height: 10),
                  Text(category["name"],
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// =======================================
// PRODUCT LIST
// =======================================
class ProductListScreen extends StatelessWidget {
  final String title;

  ProductListScreen({required this.title});

  final Map<String, List<Map<String, dynamic>>> products = {
    "Makanan": [
      {"name": "Burger", "icon": "🍔", "price": 20000},
      {"name": "Kentang Goreng", "icon": "🍟", "price": 15000},
    ],
    "Minuman": [
      {"name": "Es Teh", "icon": "🍹", "price": 8000}, // ✅ gelas bening es
      {"name": "Kopi", "icon": "☕", "price": 12000},
    ],
    "Elektronik": [
      {"name": "Headset", "icon": "🎧", "price": 50000}, // ✅ headphone biasa
      {"name": "Laptop", "icon": "💻", "price": 7000000},
    ]
  };

  @override
  Widget build(BuildContext context) {
    var productList = products[title]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // ✅ tombol kembali
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        itemCount: productList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
        itemBuilder: (context, index) {
          var product = productList[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(
                    name: product["name"],
                    price: product["price"],
                    icon: product["icon"],
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(product["icon"], style: TextStyle(fontSize: 50)),
                  SizedBox(height: 10),
                  Text(product["name"],
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("Rp ${product["price"]}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// =======================================
// PRODUCT DETAIL
// =======================================
class ProductDetailScreen extends StatelessWidget {
  final String name;
  final int price;
  final String icon;

  ProductDetailScreen(
      {required this.name, required this.price, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // ✅ tombol kembali
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: TextStyle(fontSize: 100)),
            SizedBox(height: 20),
            Text(name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Rp $price",
                style: TextStyle(fontSize: 20, color: Colors.grey[700])),
          ],
        ),
      ),
    );
  }
}
