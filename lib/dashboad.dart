import 'package:flutter/material.dart';

class Product {
  final String name;
  final String image;

  Product({required this.name, required this.image});
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Product> allProducts = [
    Product(name: "Book", image: 'assets/images/products/book.jpg'),
    Product(name: "Dessert", image: 'assets/images/products/dessert.jpg'),
    Product(name: "Panama", image: 'assets/images/products/panama.jpg'),
    Product(name: "Poom", image: 'assets/images/products/poom.jpg'),
    Product(name: "Cake", image: 'assets/images/products/cake.jpg'),
    Product(name: "Brulee", image: 'assets/images/products/brulee.jpg'),
  ];

  List<Product> filteredProducts = [];
  List<int> quantities = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = allProducts;
    quantities = List.generate(allProducts.length, (_) => 0);
  }

  void searchProducts(String query) {
    final results = allProducts
        .where((product) =>
        product.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    setState(() {
      filteredProducts = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: searchProducts,
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // 🧱 Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.builder(
                itemCount: filteredProducts.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.asset(
                              product.image,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          product.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 5),

                        // Cart Controls (basic version)
                        ElevatedButton(
                          onPressed: () {},
                          child: const Text("Add to Cart"),
                        ),

                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}