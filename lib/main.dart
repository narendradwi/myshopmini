import 'package:flutter/material.dart';

void main() {
  runApp(MyShopMiniApp());
}

class MyShopMiniApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MyShop Mini",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system, // Auto Light/Dark mode
      theme: ThemeData(
        brightness: Brightness.light,
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: HomeScreen(),
    );
  }
}

//
// ───────────────── HOME SCREEN ─────────────────
//
class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "Makanan", "img": "assets/images/makanan.png"},
    {"name": "Minuman", "img": "assets/images/minuman.png"},
    {"name": "Elektronik", "img": "assets/images/elektronik.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background blur
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.3)),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "MyShop Mini",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Kategori
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 0.9,
                    padding: EdgeInsets.all(20),
                    children: categories.map((cat) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductListScreen(category: cat["name"]),
                            ),
                          );
                        },
                        child: Card(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(cat["img"], width: 80),
                              SizedBox(height: 10),
                              Text(
                                cat["name"],
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//
// ───────────────── PRODUCT LIST ─────────────────
//
class ProductListScreen extends StatelessWidget {
  final String category;

  ProductListScreen({required this.category});

  final List<Map<String, dynamic>> products = [
    {"name": "Burger", "price": "25.000", "img": "assets/images/burger.png"},
    {"name": "Pizza", "price": "45.000", "img": "assets/images/pizza.png"},
    {"name": "Kopi Latte", "price": "18.000", "img": "assets/images/kopi.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(15),
        childAspectRatio: 0.78,
        children: products.map((p) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: p),
                ),
              );
            },
            child: Card(
              child: Column(
                children: [
                  Hero(
                    tag: p["name"],
                    child: Image.asset(p["img"], width: 100, height: 100),
                  ),
                  SizedBox(height: 10),
                  Text(p["name"],
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("Rp ${p["price"]}",
                      style: TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

//
// ───────────────── PRODUCT DETAIL ─────────────────
//
class ProductDetailScreen extends StatelessWidget {
  final Map product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Hero(
              tag: product["name"],
              child:
                  Image.asset(product["img"], width: 200, height: 200),
            ),
            SizedBox(height: 20),
            Text(
              product["name"],
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            Text(
              "Rp ${product["price"]}",
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
