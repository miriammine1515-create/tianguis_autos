import 'package:flutter/material.dart';
import '../data.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class Screen2 extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();


}


Future<Map<String, dynamic>> fetchData(String cp) async {
  // Remove extra space in URL!
  final response = await http.get(
    Uri.parse('https://api.suajam.com/api/v1/addresses/zip_code?code=$cp'), // ← no space before $cp
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body) as Map<String, dynamic>;
  } else {
    throw Exception('Failed to load data: ${response.statusCode}');
  }
}


class _LoginScreenState extends State<Screen2> {
  final _formKey = GlobalKey<FormState>();
  final List<Map<String, dynamic>> jsonData = carsData;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtener el coche específico basado en el índice
    final Map<String, dynamic> arguments = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final int index = arguments['index'] as int;
    var selectedCar = carsData[index];

    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle'),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: Icon(Icons.share_location_sharp), // or any icon like(Icons.share), Icons.delete, etc.
            onPressed: () async {
              final cp = selectedCar['cp'];
              if (cp == null || cp.toString().trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Código postal no disponible')),
                );
                return;
              }

              try {
                final data = await fetchData(cp.toString());

                // Show dialog with the result
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Ubicacion del Vendedor'),
                    content: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ciudad: ${data['city'] ?? 'N/A'}'),
                          Text('Estado: ${data['state'] ?? 'N/A'}'),
                          Text('País: ${data['country'] ?? 'N/A'}'),
                          Text('CP: ${data['code'] ?? 'N/A'}'),
                          const SizedBox(height: 12),
                          // Optional: only show link if coordinates exist

                            TextButton.icon(
                              onPressed: () async {
                                final url = 'https://www.google.com/maps/search/?api=1&query=${data['suburbs'][0]['latitude']},${data['suburbs'][0]['longitude']}';
                                if (!await launchUrl(Uri.parse(url))) {
                                  throw 'Could not launch $url';
                                }
                              },
                              icon: Icon(Icons.map, color: Colors.red),
                              label: Text(
                                'Ver en Google Maps',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('Cerrar'),
                      ),
                    ],
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: $e')),
                );
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(0.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Image container
              ClipRRect(

                child: Image.network(
                  (selectedCar['imageUrl'] as String?) ?? '',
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
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product name
                    Text(
                      (selectedCar['name'] as String?) ?? 'Nombre no disponible',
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
                            (selectedCar['brand'] as String?) ?? 'Marca no disponible',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        Text(
                          ((selectedCar['year'] as int?) ?? 0).toString(),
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
                      '\$${(selectedCar['price'] as num? ?? 0).toString()} USD',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 13),

                    // Motor
                    Text(
                      (selectedCar['motor'] as String?) ?? 'Motor no disponible',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 13),

                    // Garantia
                    Text(
                      (selectedCar['guarantee'] as String?) ?? 'Garantía no disponible',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 13),

                    // Description
                    Text(
                      (selectedCar['descripcion'] as String?) ?? 'Descripción no disponible',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}