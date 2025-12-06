import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Screen3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Define 5+ store locations
    const List<Map<String, dynamic>>  stores = [
      {
        'name': 'Tianguis de Autos Centro',
        'lat': 19.4326,  // Ciudad de México
        'lng': -99.1332,
        'address': 'Av. Reforma 123, Ciudad de México'
      },
      {
        'name': 'Tianguis de Autos Sur',
        'lat': 19.3907,  // Ciudad de México
        'lng': -99.1770,
        'address': 'Av. Insurgentes 456, Ciudad de México'
      },
      {
        'name': 'Tianguis de Autos Norte',
        'lat': 19.4894,  // Ciudad de México
        'lng': -99.1323,
        'address': 'Av. Lázaro Cárdenas 789, Ciudad de México'
      },
      {
        'name': 'Tianguis de Autos Este',
        'lat': 19.4285,  // Ciudad de México
        'lng': -99.0805,
        'address': 'Av. Venustiano Carranza 321, Ciudad de México'
      },
      {
        'name': 'Tianguis de Autos Oeste',
        'lat': 19.3596,  // Ciudad de México
        'lng': -99.2083,
        'address': 'Av. Chapultepec 654, Ciudad de México'
      },
      {
        'name': 'Tianguis de Autos Polanco',
        'lat': 19.4299,  // Ciudad de México
        'lng': -99.2195,
        'address': 'Av. Presidente Masaryk 987, Ciudad de México'
      }
    ];

    // Convertir el mapa de tiendas a una lista de marcadores
    List<Marker> createMarkers() {
      List<Marker> markers = [];
      for (var store in stores) {
        markers.add(Marker(
          width: 40,
          height: 40,
          point: LatLng(store['lat']!, store['lng']!),
          child: Container(
            child: IconButton(
              icon: Icon(Icons.location_on, color: Colors.red, size: 40),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text(store['name']!),
                      content: Text(store['address']!),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text('Cerrar'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ));
      }
      return markers;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Tianguis de Autos - Sucursales'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(19.4326, -99.1332), // Centro de Ciudad de México
          zoom: 11,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
            subdomains: ['a', 'b', 'c'],
          ),
          MarkerLayer(
            markers: createMarkers(),
          ),
        ],
      ),
    );
  }
}