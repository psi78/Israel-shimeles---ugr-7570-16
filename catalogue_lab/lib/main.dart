import 'package:flutter/material.dart';

void main() {
  runApp(CatalogApp());
}

class CatalogApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CatalogScreen(),
    );
  }
}

class Product {
  final String name;
  final String image;
  final String price;

  Product(this.name, this.image, this.price);
}

class CatalogScreen extends StatelessWidget {
  final List<Product> products = [
    Product("Coffee Mug", "assets/images/coffee.jpg", "\$12.99"),
    Product("Notebook", "assets/images/notebook.jpg", "\$5.99"),
    Product("Pen Set", "assets/images/pen.jpg", "\$8.49"),
    Product("Backpack", "assets/images/backpack.jpg", "\$49.99"),
    Product("Headphones", "assets/images/headphones.jpg", "\$89.99"),
    Product("Smart Watch", "assets/images/watch.jpg", "\$199.99"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Catalog"),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("You selected ${product.name}"),
                ),
              );
            },
            child: Card(
              child: Column(
                children: [
                  // 🔥 IMAGE
                  Expanded(
                    child: Image.asset(
                      product.image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),

                  SizedBox(height: 5),

                  // 🔥 NAME
                  Text(product.name),

                  // 🔥 PRICE
                  Text(product.price),

                  SizedBox(height: 5),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
