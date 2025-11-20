import 'package:flutter/material.dart';

void main() {
  runApp(MyShopMiniApp());
}

class MyShopMiniApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

// ======================= HOME SCREEN ============================
class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "Makanan", "icon": Icons.fastfood},
    {"name": "Minuman", "icon": Icons.local_drink},
    {"name": "Elektronik", "icon": Icons.devices},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MyShop Mini")),
      body: Column(
        children: [
          SizedBox(height: 20),
          Text(
            "Kategori",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),

          // Row berisi Card kategori
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: categories.map((cat) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              ProductListScreen(category: cat["name"])));
                },
                child: Card(
                  elevation: 4,
                  child: Container(
                    width: 90,
                    height: 90,
                    padding: EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(cat["icon"], size: 35),
                        SizedBox(height: 8),
                        Text(cat["name"]),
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

// ======================= PRODUCT LIST SCREEN ============================

class ProductListScreen extends StatelessWidget {
  final String category;

  ProductListScreen({required this.category});

  // Dummy data
  final Map<String, List<Map<String, dynamic>>> productData = {
    "Makanan": [
      {"name": "Burger", "price": "Rp 25.000", "icon": Icons.lunch_dining},
      {"name": "Pizza", "price": "Rp 50.000", "icon": Icons.local_pizza},
    ],
    "Minuman": [
      {"name": "Air Mineral", "price": "Rp 5.000", "icon": Icons.water},
      {"name": "Kopi", "price": "Rp 15.000", "icon": Icons.coffee},
    ],
    "Elektronik": [
      {"name": "Laptop", "price": "Rp 7.000.000", "icon": Icons.laptop},
      {"name": "HP", "price": "Rp 3.000.000", "icon": Icons.smartphone},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final products = productData[category]!;

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: Column(
        children: [
          SizedBox(height: 20),
          Text(
            "$category",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),

          // Grid produk
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: products.map((product) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product)));
                  },
                  child: Card(
                    elevation: 4,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(product["icon"], size: 40),
                        Text(product["name"]),
                        Text(product["price"]),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}

// ======================= PRODUCT DETAIL SCREEN ============================

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(product["icon"], size: 80),
            SizedBox(height: 20),
            Text(product["name"], style: TextStyle(fontSize: 24)),
            SizedBox(height: 10),
            Text(product["price"], style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
