import 'package:flutter/material.dart';

void main() {
  runApp(EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Ticaret Uygulaması',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Örnek ürünler
  final List<Map<String, dynamic>> products = [
    {
      "name": "Telefon X",
      "price": 4500,
      "category": "Telefon",
      "image": "https://via.placeholder.com/100",
    },
    {
      "name": "Laptop Y",
      "price": 9000,
      "category": "Bilgisayar",
      "image": "https://via.placeholder.com/100",
    },
    {
      "name": "Kamera Z",
      "price": 2500,
      "category": "Fotoğraf",
      "image": "https://via.placeholder.com/100",
    },
  ];

  // Sepet sayısı
  int cartCount = 0;

  // Kategori filtresi
  String selectedCategory = "Tümü";

  @override
  Widget build(BuildContext context) {
    // Filtrelenmiş ürünler
    List<Map<String, dynamic>> filteredProducts = selectedCategory == "Tümü"
        ? products
        : products.where((p) => p["category"] == selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('E-Ticaret'), // Logo veya başlık
            Spacer(),
            SizedBox(
              width: 200,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Ürün ara...",
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: EdgeInsets.symmetric(horizontal: 8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onChanged: (query) {
                  setState(() {
                    filteredProducts = products
                        .where(
                          (p) => p["name"].toLowerCase().contains(
                            query.toLowerCase(),
                          ),
                        )
                        .toList();
                  });
                },
              ),
            ),
            SizedBox(width: 16),
            Stack(
              children: [
                IconButton(icon: Icon(Icons.shopping_cart), onPressed: () {}),
                if (cartCount > 0)
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$cartCount',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
      body: Row(
        children: [
          // Kategori filtreleme
          Container(
            width: 150,
            color: Colors.grey[200],
            child: ListView(
              children: [
                ListTile(
                  title: Text("Tümü"),
                  selected: selectedCategory == "Tümü",
                  onTap: () {
                    setState(() {
                      selectedCategory = "Tümü";
                    });
                  },
                ),
                ListTile(
                  title: Text("Telefon"),
                  selected: selectedCategory == "Telefon",
                  onTap: () {
                    setState(() {
                      selectedCategory = "Telefon";
                    });
                  },
                ),
                ListTile(
                  title: Text("Bilgisayar"),
                  selected: selectedCategory == "Bilgisayar",
                  onTap: () {
                    setState(() {
                      selectedCategory = "Bilgisayar";
                    });
                  },
                ),
                ListTile(
                  title: Text("Fotoğraf"),
                  selected: selectedCategory == "Fotoğraf",
                  onTap: () {
                    setState(() {
                      selectedCategory = "Fotoğraf";
                    });
                  },
                ),
              ],
            ),
          ),

          // Ürün listesi
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                var product = filteredProducts[index];
                return Card(
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Image.network(
                          product["image"],
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product["name"],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text("${product["price"]} ₺"),
                            SizedBox(height: 4),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  cartCount++;
                                });
                              },
                              child: Text("Sepete Ekle"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
