import 'package:flutter/material.dart';
import '../data.dart';
import 'package:dio/dio.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String brand;
  final int year;
  final double price;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.name,
    required this.brand,
    required this.year,
    required this.price,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(10),
      child: GestureDetector(
        onTap: () {
          print('Card tapped!');

          int index = carsData.indexWhere((car) =>
          car['name'] == name &&
              car['brand'] == brand &&
              car['year'] == year &&
              car['price'] == price
          );

          if (index != -1) {
            Navigator.pushNamed(context, '/detail', arguments: {'index': index});
          } else {
            print('Product not found in carsData list');
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image container
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              child: Image.network(
                imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 50,
                    ),
                  );
                },
              ),
            ),

            // Content padding
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product name
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Brand and year row
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          brand,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Text(
                        year.toString(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Price
                  Text(
                    '\$${price.toStringAsFixed(2)} USD',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductList extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const ProductList({Key? key, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          width: double.infinity,
          color: Colors.red,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                '¡Visita nuestras sucursales!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/screen3');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.red,
                ),
                child: const Text('Ver Mapa de Sucursales'),
              ),
            ],
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                imageUrl: product['imageUrl'] ?? '',
                name: product['name'] ?? 'Unknown Product',
                brand: product['brand'] ?? 'Unknown Brand',
                year: product['year'] ?? 0,
                price: (product['price'] ?? 0).toDouble(),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Example usage with sample JSON data
class ProductPage extends StatelessWidget {
  // Sample JSON data
  final List<Map<String, dynamic>> jsonData = carsData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tianguis de Autos')),
      body: ProductList(products: jsonData),
    );
  }
}