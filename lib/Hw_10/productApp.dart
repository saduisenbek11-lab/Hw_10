import 'package:flutter/material.dart';
import 'productCard.dart';


class ProductApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('Товары'), backgroundColor: Colors.amber),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      image: 'images/nike.jpeg',
                      title: 'Nike Air',
                      category: "Clothes",
                      price: '\$120',
                      rating: 5,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ProductCard(
                      image: 'images/leatherbag.jpg',
                      title: 'Leather Bag',
                      price: '\$80',
                      category: "Clothes",
                      rating: 4,
                    ),
                  ),
                  SizedBox(width: 12),

                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ProductCard(
                          image: 'images/headphones.jpg',
                          title: 'Headphones',
                          price: '\$150',
                          category: "Technic",
                          sale: true,
                          rating: 3,
                        ),
                      ),
                      SizedBox(width: 12),

                      Expanded(
                        child: ProductCard(
                          image: 'images/smartwatch.jpg',
                          title: 'Smart Watch',
                          category: "Technic",
                          price: '\$200',
                          rating: 5,
                        ),
                      ),
                 ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}