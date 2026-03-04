//tanishk v1
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class MapScreen extends StatelessWidget {
//   const MapScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final potholeLocations = [
//       LatLng(18.5204, 73.8567), // Sample locations
//       LatLng(18.5304, 73.8667),
//     ];

//     return Scaffold(
//       appBar: AppBar(title: const Text('Pothole Map')),
//       body: FlutterMap(
//         options: MapOptions(
//           center: LatLng(18.5204, 73.8567),
//           zoom: 13.0,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             userAgentPackageName: 'com.example.potholeapp',
//           ),
//           MarkerLayer(
//             markers: potholeLocations.map((loc) {
//               return Marker(
//                 point: loc,
//                 width: 40,
//                 height: 40,
//                 builder: (ctx) => const Icon(Icons.warning, color: Colors.red, size: 30),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// //Mayurv2
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class MapScreen extends StatelessWidget {
//   const MapScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final potholeLocations = [
//       LatLng(18.5204, 73.8567), // Sample locations
//       LatLng(18.5304, 73.8667),
//     ];

//     return Scaffold(
//       appBar: AppBar(title: const Text('Pothole Map')),
//       body: FlutterMap(
//         options: MapOptions(
//           initialCenter: LatLng(18.5204, 73.8567),
//           initialZoom: 13.0,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             userAgentPackageName: 'com.example.potholeapp',
//           ),
//           MarkerLayer(
//             markers: potholeLocations.map((loc) {
//               return Marker(
//                 point: loc,
//                 width: 40,
//                 height: 40,
//                 child: const Icon(Icons.warning, color: Colors.red, size: 30),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// //mauyurv3
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
//
// class MapScreen extends StatelessWidget {
//   const MapScreen({super.key});
//
//   // Function to determine color based on pothole count
//   Color getColor(int count) {
//     if (count <= 2) return Colors.green;
//     if (count <= 5) return Colors.orange;
//     return Colors.red;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Simulated pothole count data (you'll replace this with real API/grouped data)
//     final List<Map<String, dynamic>> potholeStats = [
//       {
//         'location': LatLng(18.5204, 73.8567),
//         'street': 'FC Road',
//         'count': 2,
//       },
//       {
//         'location': LatLng(18.5304, 73.8667),
//         'street': 'JM Road',
//         'count': 5,
//       },
//       {
//         'location': LatLng(18.5404, 73.8767),
//         'street': 'Karve Road',
//         'count': 7,
//       },
//     ];
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Pothole Heat Map')),
//       body: FlutterMap(
//         options: MapOptions(
//           initialCenter: LatLng(18.5304, 73.8667),
//           initialZoom: 13,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             userAgentPackageName: 'com.example.potholemap',
//           ),
//           MarkerLayer(
//             markers: potholeStats.map((entry) {
//               final LatLng loc = entry['location'];
//               final int count = entry['count'];
//               final Color color = getColor(count);
//
//               return Marker(
//                 point: loc,
//                 width: 60,
//                 height: 60,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 40,
//                       height: 40,
//                       decoration: BoxDecoration(
//                         color: color,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Center(
//                         child: Text(
//                           '$count',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       entry['street'],
//                       style: const TextStyle(fontSize: 10),
//                     )
//                   ],
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
// //tanishkv4
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
//
// class MapScreen extends StatelessWidget {
//   const MapScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // Pothole-affected roads (sample data)
//     final List<Map<String, dynamic>> roads = [
//       {
//         'points': [
//           LatLng(18.5204, 73.8567),
//           LatLng(18.5210, 73.8575),
//         ],
//         'severity': 'high',
//         'details': {
//           'holes': 4,
//           'maxDepth': '6cm',
//           'largestWidth': '35cm',
//           'street': 'FC Road',
//         },
//       },
//       {
//         'points': [
//           LatLng(18.5304, 73.8667),
//           LatLng(18.5310, 73.8675),
//         ],
//         'severity': 'moderate',
//         'details': {
//           'holes': 2,
//           'maxDepth': '3cm',
//           'largestWidth': '20cm',
//           'street': 'JM Road',
//         },
//       },
//     ];
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Pothole Map')),
//       body: FlutterMap(
//         options: MapOptions(
//           initialCenter: LatLng(18.5250, 73.8610),
//           initialZoom: 15.0,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             userAgentPackageName: 'com.example.potholeapp',
//           ),
//
//           /// Colored road polylines
//           PolylineLayer(
//             polylines: roads.map((road) {
//               final List<LatLng> points = List<LatLng>.from(road['points']);
//               final String severity = road['severity'];
//
//               Color color;
//               switch (severity) {
//                 case 'high':
//                   color = Colors.red;
//                   break;
//                 case 'moderate':
//                   color = Colors.orange;
//                   break;
//                 case 'low':
//                   color = Colors.yellow;
//                   break;
//                 default:
//                   color = Colors.green;
//               }
//
//               return Polyline(
//                 points: points,
//                 color: color,
//                 strokeWidth: 6.0,
//               );
//             }).toList(),
//           ),
//
//           /// Markers with info popup
//           MarkerLayer(
//             markers: roads.map((road) {
//               final List<LatLng> points = List<LatLng>.from(road['points']);
//               final Map<String, dynamic> info = Map<String, dynamic>.from(road['details']);
//
//               final LatLng center = LatLng(
//                 (points[0].latitude + points[1].latitude) / 2,
//                 (points[0].longitude + points[1].longitude) / 2,
//               );
//
//               return Marker(
//                 point: center,
//                 width: 240,
//                 height: 120,
//                 child: GestureDetector(
//                   onTap: () {
//                     showDialog(
//                       context: context,
//                       builder: (_) => AlertDialog(
//                         title: Text('Street: ${info['street']}'),
//                         content: Text(
//                           "🕳️ Potholes: ${info['holes']}\n"
//                               "📏 Max Depth: ${info['maxDepth']}\n"
//                               "↔️ Largest Width: ${info['largestWidth']}",
//                         ),
//                         actions: [
//                           TextButton(
//                             onPressed: () => Navigator.pop(context),
//                             child: const Text('Close'),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                   child: const Icon(Icons.warning, color: Colors.red, size: 30),
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

//tanishk v5
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late final MapController _mapController;
//   final TextEditingController _searchController = TextEditingController();
//   LatLng _currentCenter = LatLng(18.5250, 73.8610);
//   LatLng? _userLocation;
//
//   final List<Map<String, dynamic>> roads = [
//     {
//       'points': [LatLng(18.5204, 73.8567), LatLng(18.5210, 73.8575)],
//       'severity': 'high',
//       'details': {
//         'holes': 4,
//         'maxDepth': '6cm',
//         'largestWidth': '35cm',
//         'street': 'FC Road',
//       },
//     },
//     {
//       'points': [LatLng(18.5304, 73.8667), LatLng(18.5310, 73.8675)],
//       'severity': 'moderate',
//       'details': {
//         'holes': 2,
//         'maxDepth': '3cm',
//         'largestWidth': '20cm',
//         'street': 'JM Road',
//       },
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _getUserLocation();
//   }
//
//   Future<void> _getUserLocation() async {
//     final hasPermission = await Geolocator.requestPermission();
//     if (hasPermission == LocationPermission.denied ||
//         hasPermission == LocationPermission.deniedForever) return;
//
//     final position = await Geolocator.getCurrentPosition();
//     setState(() {
//       _userLocation = LatLng(position.latitude, position.longitude);
//       _mapController.move(_userLocation!, 16.5);
//     });
//   }
//
//   Future<void> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//
//     if (res.statusCode == 200) {
//       final List results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         final lat = double.parse(results[0]['lat']);
//         final lon = double.parse(results[0]['lon']);
//         final searched = LatLng(lat, lon);
//         setState(() {
//           _currentCenter = searched;
//         });
//         _mapController.move(searched, 16.0);
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Street Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               initialCenter: _currentCenter,
//               initialZoom: 15.0,
//             ),
//             children: [
//               TileLayer(
//                 urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                 userAgentPackageName: 'com.example.potholeapp',
//               ),
//               if (_userLocation != null)
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       point: _userLocation!,
//                       width: 40,
//                       height: 40,
//                       child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
//                     ),
//                   ],
//                 ),
//               PolylineLayer(
//                 polylines: roads.map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final severity = road['severity'];
//                   Color color = {
//                     'high': Colors.red,
//                     'moderate': Colors.orange,
//                     'low': Colors.yellow,
//                   }[severity] ?? Colors.green;
//
//                   return Polyline(
//                     points: points,
//                     color: color,
//                     strokeWidth: 6.0,
//                   );
//                 }).toList(),
//               ),
//               MarkerLayer(
//                 markers: roads.map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final info = Map<String, dynamic>.from(road['details']);
//
//                   final center = LatLng(
//                     (points[0].latitude + points[1].latitude) / 2,
//                     (points[0].longitude + points[1].longitude) / 2,
//                   );
//
//                   return Marker(
//                     point: center,
//                     width: 240,
//                     height: 120,
//                     child: GestureDetector(
//                       onTap: () {
//                         showDialog(
//                           context: context,
//                           builder: (_) => AlertDialog(
//                             title: Text('Street: ${info['street']}'),
//                             content: Text(
//                               "🕳️ Potholes: ${info['holes']}\n"
//                                   "📏 Max Depth: ${info['maxDepth']}\n"
//                                   "↔️ Largest Width: ${info['largestWidth']}",
//                             ),
//                             actions: [
//                               TextButton(
//                                 onPressed: () => Navigator.pop(context),
//                                 child: const Text('Close'),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                       child: const Icon(Icons.warning, color: Colors.red, size: 30),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//
//           // 🔍 Search bar overlay
//           Positioned(
//             top: 16,
//             left: 16,
//             right: 16,
//             child: Material(
//               elevation: 8,
//               borderRadius: BorderRadius.circular(12),
//               child: TextField(
//                 controller: _searchController,
//                 decoration: InputDecoration(
//                   hintText: 'Search a location...',
//                   prefixIcon: const Icon(Icons.search),
//                   border: InputBorder.none,
//                   contentPadding: const EdgeInsets.all(14),
//                   filled: true,
//                   fillColor: Colors.white,
//                   suffixIcon: IconButton(
//                     icon: const Icon(Icons.send),
//                     onPressed: () {
//                       _searchPlace(_searchController.text.trim());
//                     },
//                   ),
//                 ),
//                 onSubmitted: (value) => _searchPlace(value.trim()),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
// //tanishk v6
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late final MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//
//   final List<Map<String, dynamic>> roads = [
//     {
//       'points': [LatLng(18.5204, 73.8567), LatLng(18.5210, 73.8575)],
//       'severity': 'high',
//     },
//     {
//       'points': [LatLng(18.5304, 73.8667), LatLng(18.5310, 73.8675)],
//       'severity': 'moderate',
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _getUserLocation();
//     _loadSearchHistory();
//   }
//
//   Future<void> _getUserLocation() async {
//     final hasPermission = await Geolocator.requestPermission();
//     if (hasPermission == LocationPermission.denied ||
//         hasPermission == LocationPermission.deniedForever) return;
//
//     final position = await Geolocator.getCurrentPosition();
//     setState(() {
//       _userLocation = LatLng(position.latitude, position.longitude);
//     });
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }
//
//   Future<void> _addToHistory(String term) async {
//     final prefs = await SharedPreferences.getInstance();
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) _searchHistory = _searchHistory.sublist(0, 5);
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//
//     if (res.statusCode == 200) {
//       final List results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         final lat = double.parse(results[0]['lat']);
//         final lon = double.parse(results[0]['lon']);
//         await _addToHistory(query);
//         return LatLng(lat, lon);
//       }
//     }
//     return null;
//   }
//
//   Future<void> _getRoute(LatLng from, LatLng to) async {
//     const apiKey = 'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImNkZDQ4NTgwMDZiYTRiMjg4MDZiODc2YzUwYjJjY2JjIiwiaCI6Im11cm11cjY0In0='; // Replace with your key
//     final url = Uri.parse(
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}');
//     final response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       List<LatLng> route = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//
//       bool rerouteNeeded = roads.any((road) {
//         final segment = List<LatLng>.from(road['points']);
//         final severity = road['severity'];
//         return severity == 'high' && route.any((p) => _isNearSegment(p, segment));
//       });
//
//       if (rerouteNeeded) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//             content: Text("⚠️ Route intersects pothole zone. Re-routing advised.")));
//       }
//
//       setState(() => _routePoints = route);
//     }
//   }
//
//   bool _isNearSegment(LatLng p, List<LatLng> segment) {
//     final Distance distance = const Distance();
//     return distance(p, segment[0]) < 50 || distance(p, segment[1]) < 50;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Street Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               initialCenter: _userLocation ?? LatLng(18.5204, 73.8567),
//               initialZoom: 14,
//             ),
//             children: [
//               TileLayer(
//                 urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                 userAgentPackageName: 'com.example.potholeapp',
//               ),
//               if (_userLocation != null)
//                 MarkerLayer(markers: [
//                   Marker(
//                     point: _userLocation!,
//                     width: 40,
//                     height: 40,
//                     child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
//                   )
//                 ]),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(polylines: [
//                   Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue)
//                 ]),
//               PolylineLayer(
//                 polylines: roads.map((road) {
//                   Color color = {
//                     'high': Colors.red,
//                     'moderate': Colors.orange,
//                     'low': Colors.yellow,
//                   }[road['severity']] ?? Colors.green;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth: 6,
//                     color: color,
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//           Positioned(
//             top: 10,
//             left: 12,
//             right: 12,
//             child: Column(
//               children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSearchField(TextEditingController controller, String hint,
//       Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         builder: (context, searchController, focusNode) {
//           return TextField(
//             controller: searchController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//         suggestionsCallback: (pattern) => _searchHistory
//             .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
//             .toList(),
//         itemBuilder: (context, suggestion) {
//           return ListTile(title: Text(suggestion));
//         },
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) onSelected(pos);
//         },
//       )
//     );
//   }
// }

// //tanishk v7
// // MapScreen.dart
// // Full-featured map screen with live location, search, route, reroute, uploads
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:image_picker/image_picker.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   // --- CONFIGURATION (update these) ----------------------
//   static const String OPENROUTESERVICE_API_KEY = 'PASTE_YOUR_ORS_API_KEY_HERE';
//   static const String UPLOAD_ENDPOINT = 'https://your-backend.example.com/upload'; // change
//   // -------------------------------------------------------
//
//   final MapController _mapController = MapController();
//
//   // text controllers
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   // user & map state
//   LatLng? _userLocation;
//   StreamSubscription<Position>? _positionStreamSub;
//   LatLng? _source;
//   LatLng? _destination;
//
//   // route points returned from ORS
//   List<LatLng> _routePoints = [];
//
//   // search history
//   List<String> _searchHistory = [];
//
//   // sample pothole-affected roads - in production this comes from backend API
//   List<Map<String, dynamic>> roads = [
//     {
//       'id': 'road_fc_1',
//       'points': [LatLng(18.5204, 73.8567), LatLng(18.5210, 73.8575)],
//       'severity': 'high',
//       'holes': 4,
//       'maxDepth': '6cm',
//       'largestWidth': '35cm',
//       'street': 'FC Road',
//     },
//     {
//       'id': 'road_jm_1',
//       'points': [LatLng(18.5304, 73.8667), LatLng(18.5310, 73.8675)],
//       'severity': 'moderate',
//       'holes': 2,
//       'maxDepth': '3cm',
//       'largestWidth': '20cm',
//       'street': 'JM Road',
//     },
//   ];
//
//   // selected road for bottom sheet
//   Map<String, dynamic>? _selectedRoad;
//
//   // image picker
//   final ImagePicker _picker = ImagePicker();
//
//   // UI flags
//   bool _avoidingHighSeverity = false; // if user asked to avoid high severity
//
//   @override
//   void initState() {
//     super.initState();
//     _initLocationTracking();
//     _loadSearchHistory();
//   }
//
//   @override
//   void dispose() {
//     _positionStreamSub?.cancel();
//     super.dispose();
//   }
//
//   // ---------------- Location & Tracking --------------------
//   Future<void> _initLocationTracking() async {
//     LocationPermission p = await Geolocator.requestPermission();
//     if (p == LocationPermission.denied || p == LocationPermission.deniedForever) {
//       // no permission - show message
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Location permission denied. Enable to use live tracking.')),
//         );
//       }
//       return;
//     }
//
//     try {
//       Position pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//       _updateUserLocation(pos);
//     } catch (e) {
//       // ignore - initial position may fail
//     }
//
//     // subscribe to position stream
//     _positionStreamSub = Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 5),
//     ).listen((Position p) {
//       _updateUserLocation(p);
//     });
//   }
//
//   void _updateUserLocation(Position p) {
//     setState(() {
//       _userLocation = LatLng(p.latitude, p.longitude);
//     });
//     // optionally recenter map if user toggled follow mode - for now, keep map position when user pans.
//   }
//
//   // ---------------- Search history -------------------------
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }
//
//   Future<void> _addToHistory(String term) async {
//     final prefs = await SharedPreferences.getInstance();
//     if (term.isEmpty) return;
//     _searchHistory.removeWhere((t) => t.toLowerCase() == term.toLowerCase());
//     _searchHistory.insert(0, term);
//     if (_searchHistory.length > 10) _searchHistory = _searchHistory.sublist(0, 10);
//     await prefs.setStringList('searchHistory', _searchHistory);
//     setState(() {});
//   }
//
//   // ---------------- Nominatim search -----------------------
//   Future<LatLng?> _searchPlace(String query) async {
//     try {
//       final url = Uri.parse('https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json&limit=1');
//       final res = await http.get(url, headers: {'User-Agent': 'pothole-app/1.0'});
//       if (res.statusCode == 200) {
//         final List data = jsonDecode(res.body);
//         if (data.isNotEmpty) {
//           final lat = double.parse(data[0]['lat']);
//           final lon = double.parse(data[0]['lon']);
//           await _addToHistory(query);
//           return LatLng(lat, lon);
//         }
//       }
//     } catch (e) {
//       // ignore
//     }
//     return null;
//   }
//
//   // ---------------- ORS routing ---------------------------
//   Future<void> _getRoute(LatLng from, LatLng to, {bool avoidHighSeverity = false}) async {
//     if (OPENROUTESERVICE_API_KEY.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ORS API key not set.')));
//       return;
//     }
//
//     // If avoidHighSeverity true, construct avoid_polygons geometry around high severity segments
//     Map<String, dynamic>? options;
//     if (avoidHighSeverity) {
//       final polygons = <List<List<double>>>[];
//       for (var road in roads) {
//         if (road['severity'] == 'high') {
//           final List<LatLng> seg = List<LatLng>.from(road['points']);
//           // small rectangle around segment (simple buffer)
//           final double delta = 0.0006; // ~60m - adjust as required
//           final p1 = seg[0];
//           final p2 = seg[1];
//           // rectangle corners
//           polygons.add([
//             [p1.longitude - delta, p1.latitude - delta],
//             [p1.longitude + delta, p1.latitude - delta],
//             [p2.longitude + delta, p2.latitude + delta],
//             [p2.longitude - delta, p2.latitude + delta],
//             [p1.longitude - delta, p1.latitude - delta],
//           ]);
//         }
//       }
//       if (polygons.isNotEmpty) {
//         options = {
//           "avoid_polygons": {
//             "type": "MultiPolygon",
//             "coordinates": polygons.map((poly) => [poly]).toList()
//           }
//         };
//       }
//     }
//
//     final url = Uri.parse('https://api.openrouteservice.org/v2/directions/driving-car/geojson');
//
//     final body = {
//       "coordinates": [
//         [from.longitude, from.latitude],
//         [to.longitude, to.latitude]
//       ],
//       if (options != null) "options": options,
//     };
//
//     try {
//       final resp = await http.post(
//         url,
//         headers: {
//           'Authorization': OPENROUTESERVICE_API_KEY,
//           'Content-Type': 'application/json; charset=utf-8',
//         },
//         body: jsonEncode(body),
//       );
//
//       if (resp.statusCode == 200) {
//         final data = jsonDecode(resp.body);
//         final coords = data['features'][0]['geometry']['coordinates'] as List;
//         final route = coords.map<LatLng>((c) => LatLng((c as List)[1], c[0])).toList();
//
//         setState(() {
//           _routePoints = route;
//         });
//
//         // check if route crosses high severity roads
//         final bool rerouteNeeded = _checkRouteIntersectsHighSeverity(route);
//         if (rerouteNeeded && !avoidHighSeverity) {
//           // notify user and offer to reroute avoiding high severity
//           final res = await showDialog<bool>(
//             context: context,
//             builder: (_) => AlertDialog(
//               title: const Text('High-severity hazard on route'),
//               content: const Text('The suggested route passes through high-severity potholes. Do you want to reroute to avoid them?'),
//               actions: [
//                 TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('No')),
//                 TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Yes, avoid')),
//               ],
//             ),
//           );
//
//           if (res == true) {
//             // compute avoidance route
//             setState(() => _avoidingHighSeverity = true);
//             await _getRoute(from, to, avoidHighSeverity: true);
//             setState(() => _avoidingHighSeverity = false);
//           } else {
//             // user accepted route with hazards
//             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Proceeding with route that contains hazards.')));
//           }
//         }
//       } else {
//         debugPrint('ORS route error ${resp.statusCode} ${resp.body}');
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Routing failed.')));
//       }
//     } catch (e) {
//       debugPrint('ORS request error $e');
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Routing error.')));
//     }
//   }
//
//   bool _checkRouteIntersectsHighSeverity(List<LatLng> route) {
//     const Distance dist = Distance();
//     for (var road in roads) {
//       if (road['severity'] == 'high') {
//         final seg = List<LatLng>.from(road['points']);
//         for (var p in route) {
//           // if any route point is within 60 m of either endpoint of segment (approx)
//           if (dist(p, seg[0]) < 70 || dist(p, seg[1]) < 70) return true;
//         }
//       }
//     }
//     return false;
//   }
//
//   // ----------------- Upload media -------------------------
//   Future<void> _uploadFile(File file, String roadId, String mediaType) async {
//     // Builds multipart request
//     try {
//       final uri = Uri.parse(UPLOAD_ENDPOINT);
//       final request = http.MultipartRequest('POST', uri);
//       request.fields['road_id'] = roadId;
//       request.fields['media_type'] = mediaType;
//       request.fields['timestamp'] = DateTime.now().toIso8601String();
//       if (_userLocation != null) {
//         request.fields['lat'] = _userLocation!.latitude.toString();
//         request.fields['lon'] = _userLocation!.longitude.toString();
//       }
//       request.files.add(await http.MultipartFile.fromPath('file', file.path));
//       final streamed = await request.send();
//       final res = await http.Response.fromStream(streamed);
//       if (res.statusCode == 200 || res.statusCode == 201) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Upload successful')));
//         // optional: fetch new road data from backend to update map
//       } else {
//         debugPrint('Upload failed ${res.statusCode} ${res.body}');
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Upload failed')));
//       }
//     } catch (e) {
//       debugPrint('Upload error $e');
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Upload error')));
//     }
//   }
//
//   Future<void> _pickImageAndUpload(String roadId) async {
//     final XFile? xfile = await _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
//     if (xfile != null) {
//       await _uploadFile(File(xfile.path), roadId, 'image');
//     }
//   }
//
//   Future<void> _pickVideoAndUpload(String roadId) async {
//     final XFile? xfile = await _picker.pickVideo(source: ImageSource.camera, maxDuration: const Duration(seconds: 30));
//     if (xfile != null) {
//       await _uploadFile(File(xfile.path), roadId, 'video');
//     }
//   }
//
//   // ----------------- UI helpers ---------------------------
//   Color _severityColor(String s) {
//     switch (s) {
//       case 'high':
//         return Colors.red;
//       case 'moderate':
//         return Colors.orange;
//       case 'low':
//         return Colors.yellow.shade700;
//       default:
//         return Colors.green;
//     }
//   }
//
//   // find center point of road segment for placing marker & tapping
//   LatLng _segmentCenter(List<LatLng> pts) {
//     double lat = 0, lon = 0;
//     for (var p in pts) {
//       lat += p.latitude;
//       lon += p.longitude;
//     }
//     return LatLng(lat / pts.length, lon / pts.length);
//   }
//
//   // show bottom sheet for selected road
//   void _showRoadBottomSheet(Map<String, dynamic> road) {
//     setState(() {
//       _selectedRoad = road;
//     });
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (_) {
//         return Padding(
//           padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             ListTile(
//               title: Text(road['street'] ?? 'Unknown'),
//               subtitle: Text('Potholes: ${road['holes'] ?? 'N/A'}   MaxDepth: ${road['maxDepth'] ?? 'N/A'}'),
//               trailing: Chip(label: Text(road['severity'].toString().toUpperCase(), style: const TextStyle(color: Colors.white)), backgroundColor: _severityColor(road['severity'])),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
//               child: Row(children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.camera_alt),
//                     label: const Text('Upload Image'),
//                     onPressed: () {
//                       Navigator.pop(context);
//                       _pickImageAndUpload(road['id']);
//                     },
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.videocam),
//                     label: const Text('Upload Video'),
//                     onPressed: () {
//                       Navigator.pop(context);
//                       _pickVideoAndUpload(road['id']);
//                     },
//                   ),
//                 ),
//               ]),
//             ),
//             const SizedBox(height: 12),
//           ]),
//         );
//       },
//     );
//   }
//
//   // find nearest road marker to tapped position and open sheet
//   void _onMapTap(TapPosition tapPosition, LatLng latlng) {
//     // check centers distance
//     final Distance dist = const Distance();
//     for (var road in roads) {
//       final center = _segmentCenter(List<LatLng>.from(road['points']));
//       if (dist(center, latlng) < 50.0) {
//         _showRoadBottomSheet(road);
//         return;
//       }
//     }
//     // no road tapped - hide selection
//     setState(() => _selectedRoad = null);
//   }
//
//   // recenter button
//   void _goToUser() {
//     if (_userLocation != null) {
//       _mapController.move(_userLocation!, 16.0);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User location not ready')));
//     }
//   }
//
//   // ---------------- UI build ------------------------------
//   @override
//   Widget build(BuildContext context) {
//     final markers = <Marker>[];
//
//     // user marker
//     if (_userLocation != null) {
//       markers.add(Marker(
//         point: _userLocation!,
//         width: 40,
//         height: 40,
//         child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//
//       ));
//     }
//
//     // road center markers (tap to open bottom sheet)
//     for (var road in roads) {
//       final center = _segmentCenter(List<LatLng>.from(road['points']));
//       markers.add(Marker(
//         point: center,
//         width: 240,
//         height: 120,
//         child: GestureDetector(
//           onTap: () {
//             // dialog code
//           },
//           child: const Icon(Icons.warning, color: Colors.red, size: 30),
//         ),
//       ),
//       );
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Street Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//       ),
//       body: Stack(children: [
//         FlutterMap(
//           mapController: _mapController,
//           options: MapOptions(
//             center: _userLocation ?? LatLng(18.5204, 73.8567),
//             zoom: 14.0,
//             onTap: _onMapTap,
//             interactiveFlags: InteractiveFlag.all,
//           ),
//           children: [
//             TileLayer(urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png", userAgentPackageName: 'com.example.potholeapp'),
//             // route polyline
//             if (_routePoints.isNotEmpty)
//               PolylineLayer(polylines: [Polyline(points: _routePoints, color: Colors.blue, strokeWidth: 5.0)]),
//             // road severity polylines
//             PolylineLayer(
//               polylines: roads.map((road) {
//                 final pts = List<LatLng>.from(road['points']);
//                 return Polyline(points: pts, color: _severityColor(road['severity']), strokeWidth: 6.0);
//               }).toList(),
//             ),
//             MarkerLayer(markers: markers),
//           ],
//         ),
//
//         // floating recenter + avoid toggle
//         Positioned(
//           right: 12,
//           bottom: 140,
//           child: Column(children: [
//             FloatingActionButton(
//               heroTag: 'loc',
//               onPressed: _goToUser,
//               backgroundColor: Colors.white,
//               child: const Icon(Icons.my_location, color: Colors.blue),
//             ),
//             const SizedBox(height: 12),
//             FloatingActionButton(
//               heroTag: 'avoid',
//               onPressed: () async {
//                 if (_source != null && _destination != null) {
//                   await _getRoute(_source!, _destination!, avoidHighSeverity: !_avoidingHighSeverity);
//                 } else {
//                   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Set source & destination first')));
//                 }
//               },
//               backgroundColor: _avoidingHighSeverity ? Colors.green : Colors.white,
//               child: Icon(Icons.do_not_disturb_on, color: _avoidingHighSeverity ? Colors.white : Colors.red),
//             ),
//           ]),
//         ),
//
//         // search inputs (floating)
//         Positioned(
//           top: 12,
//           left: 12,
//           right: 12,
//           child: Column(children: [
//             _buildSearchField(_sourceController, 'Source (tap to search)', (pos, text) {
//               _source = pos;
//               _mapController.move(pos, 15.0);
//               _addToHistory(text);
//               if (_source != null && _destination != null) _getRoute(_source!, _destination!, avoidHighSeverity: _avoidingHighSeverity);
//             }),
//             const SizedBox(height: 8),
//             _buildSearchField(_destinationController, 'Destination (tap to search)', (pos, text) async {
//               _destination = pos;
//               _mapController.move(pos, 15.0);
//               _addToHistory(text);
//               if (_source != null && _destination != null) await _getRoute(_source!, _destination!, avoidHighSeverity: _avoidingHighSeverity);
//             }),
//           ]),
//         ),
//
//         // small FAB to upload last-captured? (optional) place-holder
//       ]),
//     );
//   }
//
//   // Build TypeAhead search field (updated for 5.x API)
//   Widget _buildSearchField(TextEditingController controller, String hint, Function(LatLng, String) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) {
//           return _searchHistory
//               .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
//               .toList();
//         },
//         itemBuilder: (context, suggestion) {
//           return ListTile(title: Text(suggestion));
//         },
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) {
//             onSelected(pos);
//           }
//         },
//       )
//     );
//   }
// }

//tanishk vd file_picker problem
// import 'dart:convert';
// import 'dart:io';
// import 'package:file_selector/file_selector.dart';
//
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late final MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//
//   final List<Map<String, dynamic>> roads = [
//     {
//       'points': [LatLng(18.5204, 73.8567), LatLng(18.5210, 73.8575)],
//       'severity': 'high',
//       'details': {
//         'holes': 4,
//         'maxDepth': '6cm',
//         'largestWidth': '35cm',
//         'street': 'FC Road',
//       },
//     },
//     {
//       'points': [LatLng(18.5304, 73.8667), LatLng(18.5310, 73.8675)],
//       'severity': 'moderate',
//       'details': {
//         'holes': 2,
//         'maxDepth': '3cm',
//         'largestWidth': '20cm',
//         'street': 'JM Road',
//       },
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _getUserLocation();
//     _loadSearchHistory();
//   }
//
//   Future<void> _getUserLocation() async {
//     await Geolocator.requestPermission();
//     final position = await Geolocator.getCurrentPosition();
//     setState(() => _userLocation = LatLng(position.latitude, position.longitude));
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() => _searchHistory = prefs.getStringList('searchHistory') ?? []);
//   }
//
//   Future<void> _addToHistory(String term) async {
//     final prefs = await SharedPreferences.getInstance();
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) _searchHistory = _searchHistory.sublist(0, 5);
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }
//
//   Future<void> _getRoute(LatLng from, LatLng to) async {
//     const apiKey = 'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImNkZDQ4NTgwMDZiYTRiMjg4MDZiODc2YzUwYjJjY2JjIiwiaCI6Im11cm11cjY0In0=';
//     final url = Uri.parse(
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final data = jsonDecode(res.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       final route = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//
//       bool rerouteNeeded = roads.any((road) {
//         if (road['severity'] != 'high') return false;
//         final segment = List<LatLng>.from(road['points']);
//         return route.any((p) => _isNearSegment(p, segment));
//       });
//
//       if (rerouteNeeded) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//             content: Text("⚠️ Route intersects a high-severity pothole zone.")));
//       }
//
//       setState(() => _routePoints = route);
//     }
//   }
//
//   bool _isNearSegment(LatLng p, List<LatLng> segment) {
//     final Distance distance = const Distance();
//     return distance(p, segment[0]) < 50 || distance(p, segment[1]) < 50;
//   }
//
//   Future<void> _pickAndUploadMedia(LatLng location) async {
//     final result = await FilePicker.platform.pickFiles(type: FileType.media);
//     if (result != null && result.files.isNotEmpty) {
//       final file = File(result.files.single.path!);
//       final req = http.MultipartRequest(
//           'POST', Uri.parse('https://your-backend.com/upload'));
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['lat'] = location.latitude.toString();
//       req.fields['lon'] = location.longitude.toString();
//       await req.send();
//       ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Media uploaded successfully")));
//     }
//   }
//
//   Widget _buildSearchField(TextEditingController controller, String hint,
//       Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory
//             .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
//             .toList(),
//         itemBuilder: (context, suggestion) =>
//             ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) onSelected(pos);
//         },
//         builder: (context, searchController, focusNode) {
//           return TextField(
//             controller: searchController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Smart Street Map"), backgroundColor: Colors.deepOrange),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               initialCenter: _userLocation ?? LatLng(18.5204, 73.8567),
//               initialZoom: 14,
//             ),
//             children: [
//               TileLayer(
//                   urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   userAgentPackageName: 'com.example.potholeapp'),
//               if (_userLocation != null)
//                 MarkerLayer(markers: [
//                   Marker(
//                     point: _userLocation!,
//                     width: 40,
//                     height: 40,
//                     child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//                   )
//                 ]),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(polylines: [
//                   Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue)
//                 ]),
//               PolylineLayer(
//                 polylines: roads.map((road) {
//                   final color = {
//                     'high': Colors.red,
//                     'moderate': Colors.orange,
//                     'low': Colors.yellow,
//                   }[road['severity']] ?? Colors.green;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth: 6,
//                     color: color,
//                   );
//                 }).toList(),
//               ),
//               MarkerLayer(
//                 markers: roads.map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final center = LatLng(
//                     (points[0].latitude + points[1].latitude) / 2,
//                     (points[0].longitude + points[1].longitude) / 2,
//                   );
//                   final info = Map<String, dynamic>.from(road['details']);
//                   return Marker(
//                     point: center,
//                     width: 60,
//                     height: 60,
//                     child: GestureDetector(
//                       onTap: () {
//                         showDialog(
//                           context: context,
//                           builder: (_) => AlertDialog(
//                             title: Text('Street: ${info['street']}'),
//                             content: Text(
//                               "🕳️ Potholes: ${info['holes']}\n"
//                                   "📏 Max Depth: ${info['maxDepth']}\n"
//                                   "↔️ Largest Width: ${info['largestWidth']}",
//                             ),
//                             actions: [
//                               TextButton(
//                                   onPressed: () => _pickAndUploadMedia(center),
//                                   child: const Text("Upload Media")),
//                               TextButton(
//                                   onPressed: () => Navigator.pop(context),
//                                   child: const Text("Close")),
//                             ],
//                           ),
//                         );
//                       },
//                       child: const Icon(Icons.warning, color: Colors.red, size: 30),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//           Positioned(
//             top: 10,
//             left: 12,
//             right: 12,
//             child: Column(
//               children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                  _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// //tanishk v9 iamge picker used beacause file picker was giving the error
// import 'dart:convert';
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late final MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//
//   final List<Map<String, dynamic>> roads = [
//     {
//       'points': [LatLng(18.5204, 73.8567), LatLng(18.5210, 73.8575)],
//       'severity': 'high',
//       'details': {
//         'holes': 4,
//         'maxDepth': '6cm',
//         'largestWidth': '35cm',
//         'street': 'FC Road',
//       },
//     },
//     {
//       'points': [LatLng(18.5304, 73.8667), LatLng(18.5310, 73.8675)],
//       'severity': 'moderate',
//       'details': {
//         'holes': 2,
//         'maxDepth': '3cm',
//         'largestWidth': '20cm',
//         'street': 'JM Road',
//       },
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _getUserLocation();
//     _loadSearchHistory();
//   }
//
//   Future<void> _getUserLocation() async {
//     await Geolocator.requestPermission();
//     final position = await Geolocator.getCurrentPosition();
//     setState(() => _userLocation = LatLng(position.latitude, position.longitude));
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() => _searchHistory = prefs.getStringList('searchHistory') ?? []);
//   }
//
//   Future<void> _addToHistory(String term) async {
//     final prefs = await SharedPreferences.getInstance();
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) _searchHistory = _searchHistory.sublist(0, 5);
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }
//
//   Future<void> _getRoute(LatLng from, LatLng to) async {
//     //api key to fetch the data from orsm
//     const apiKey = 'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImNkZDQ4NTgwMDZiYTRiMjg4MDZiODc2YzUwYjJjY2JjIiwiaCI6Im11cm11cjY0In0=';
//     final url = Uri.parse(
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final data = jsonDecode(res.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       final route = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//
//       bool rerouteNeeded = roads.any((road) {
//         if (road['severity'] != 'high') return false;
//         final segment = List<LatLng>.from(road['points']);
//         return route.any((p) => _isNearSegment(p, segment));
//       });
//
//       if (rerouteNeeded) {
//         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//             content: Text("⚠️ Route intersects a high-severity pothole zone.")));
//       }
//
//       setState(() => _routePoints = route);
//     }
//   }
//
//   bool _isNearSegment(LatLng p, List<LatLng> segment) {
//     final Distance distance = const Distance();
//     return distance(p, segment[0]) < 50 || distance(p, segment[1]) < 50;
//   }
//
//   /// ✅ Updated to use image_picker instead of file_picker
//   Future<void> _pickAndUploadMedia(LatLng location) async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? file = await picker.pickImage(source: ImageSource.gallery);
//
//     if (file != null) {
//       final req = http.MultipartRequest(
//           'POST', Uri.parse('https://your-backend.com/upload'));
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['lat'] = location.latitude.toString();
//       req.fields['lon'] = location.longitude.toString();
//       await req.send();
//
//       ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Media uploaded successfully")));
//     }
//   }
//
//   Widget _buildSearchField(TextEditingController controller, String hint,
//       Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory
//             .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
//             .toList(),
//         itemBuilder: (context, suggestion) =>
//             ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) onSelected(pos);
//         },
//         builder: (context, searchController, focusNode) {
//           return TextField(
//             controller: searchController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Smart Street Map"), backgroundColor: Colors.deepOrange),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               initialCenter: _userLocation ?? LatLng(18.5204, 73.8567),
//               initialZoom: 14,
//             ),
//             children: [
//               TileLayer(
//                   urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   userAgentPackageName: 'com.example.potholeapp'),
//               if (_userLocation != null)
//                 MarkerLayer(markers: [
//                   Marker(
//                     point: _userLocation!,
//                     width: 40,
//                     height: 40,
//                     child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//                   )
//                 ]),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(polylines: [
//                   Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue)
//                 ]),
//               PolylineLayer(
//                 polylines: roads.map((road) {
//                   final color = {
//                     'high': Colors.red,
//                     'moderate': Colors.orange,
//                     'low': Colors.yellow,
//                   }[road['severity']] ?? Colors.green;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth: 6,
//                     color: color,
//                   );
//                 }).toList(),
//               ),
//               MarkerLayer(
//                 markers: roads.map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final center = LatLng(
//                     (points[0].latitude + points[1].latitude) / 2,
//                     (points[0].longitude + points[1].longitude) / 2,
//                   );
//                   final info = Map<String, dynamic>.from(road['details']);
//                   return Marker(
//                     point: center,
//                     width: 60,
//                     height: 60,
//                     child: GestureDetector(
//                       onTap: () {
//                         showDialog(
//                           context: context,
//                           builder: (_) => AlertDialog(
//                             title: Text('Street: ${info['street']}'),
//                             content: Text(
//                               "🕳️ Potholes: ${info['holes']}\n"
//                                   "📏 Max Depth: ${info['maxDepth']}\n"
//                                   "↔️ Largest Width: ${info['largestWidth']}",
//                             ),
//                             actions: [
//                               TextButton(
//                                   onPressed: () => _pickAndUploadMedia(center),
//                                   child: const Text("Upload Media")),
//                               TextButton(
//                                   onPressed: () => Navigator.pop(context),
//                                   child: const Text("Close")),
//                             ],
//                           ),
//                         );
//                       },
//                       child: const Icon(Icons.warning, color: Colors.red, size: 30),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//           Positioned(
//             top: 10,
//             left: 12,
//             right: 12,
//             child: Column(
//               children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// //
// // tanishk v10 - Fully featured map with live tracking, rerouting & hazard alerts
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';

// class MapScreen extends StatefulWidget {
//   const MapScreen({super.key});
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }

// class _MapScreenState extends State<MapScreen> {
//   late final MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();

//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//   bool _followUser = true;
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;

//   final String orsKey = "YOUR_OPENROUTESERVICE_KEY";

//   // Example hazard data
//   final List<Map<String, dynamic>> roads = [
//     {
//       'points': [LatLng(18.5204, 73.8567), LatLng(18.5210, 73.8575)],
//       'severity': 'high',
//       'details': {'holes': 4, 'maxDepth': '6cm', 'largestWidth': '35cm', 'street': 'FC Road'},
//     },
//     {
//       'points': [LatLng(18.5304, 73.8667), LatLng(18.5310, 73.8675)],
//       'severity': 'moderate',
//       'details': {'holes': 2, 'maxDepth': '3cm', 'largestWidth': '20cm', 'street': 'JM Road'},
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _getUserLocationLive();
//     _loadSearchHistory();
//   }

//   /// Live user location tracking
//   Future<void> _getUserLocationLive() async {
//     await Geolocator.requestPermission();
//     Geolocator.getPositionStream(locationSettings: const LocationSettings(
//       accuracy: LocationAccuracy.high,
//       distanceFilter: 5,
//     )).listen((Position position) {
//       setState(() {
//         _userLocation = LatLng(position.latitude, position.longitude);
//         if (_followUser) {
//           _mapController.move(_userLocation!, _mapController.camera.zoom);
//         }
//       });
//     });
//   }

//   //for street clicking
//   Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
//   final overpassQuery = """
//     [out:json];
//     way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});
//     out geom;
//   """;

//   final url = Uri.parse("https://overpass-api.de/api/interpreter");
//   final response = await http.post(url, body: {"data": overpassQuery});

//   if (response.statusCode == 200) {
//     final data = jsonDecode(response.body);
//     final List<Map<String, dynamic>> roads = [];

//     for (var element in data["elements"]) {
//       if (element["type"] == "way" && element["geometry"] != null) {
//         List<LatLng> points = element["geometry"]
//             .map<LatLng>((g) => LatLng(g["lat"], g["lon"]))
//             .toList();
//         // roads.add({
//         //   "name": element["tags"]?["name"] ?? "Unnamed Road",
//         //   "points": points,
//         // });
//         roads.add({
//   "osm_id": element["id"],  // store OSM way id
//   "name": element["tags"]?["name"] ?? "Unnamed Road",
//   "points": points,
// });

//       }
//     }
//     return roads;
//   } else {
//     throw Exception("Failed to fetch roads");
//   }
// }

//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() => _searchHistory = prefs.getStringList('searchHistory') ?? []);
//   }

//   Future<void> _addToHistory(String term) async {
//     final prefs = await SharedPreferences.getInstance();
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) _searchHistory = _searchHistory.sublist(0, 5);
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }

//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }

//   /// Get route and check hazards
//   Future<void> _getRoute(LatLng from, LatLng to, {bool avoidHazards = false}) async {
//     String url = 'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$orsKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';

//     // Add avoid polygons if needed
//     if (avoidHazards) {
//       final polygons = _buildAvoidPolygons();
//       url += "&avoid_polygons=${Uri.encodeComponent(jsonEncode(polygons))}";
//     }

//     final res = await http.get(Uri.parse(url));
//     if (res.statusCode == 200) {
//       final data = jsonDecode(res.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       final route = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();

//       bool rerouteNeeded = roads.any((road) {
//         if (road['severity'] != 'high') return false;
//         final segment = List<LatLng>.from(road['points']);
//         return route.any((p) => _isNearSegment(p, segment));
//       });

//       if (rerouteNeeded && !avoidHazards) {
//         _showHazardAlert(from, to);
//       }

//       setState(() => _routePoints = route);
//     }
//   }

//   /// Build small buffers around high severity roads
//   Map<String, dynamic> _buildAvoidPolygons() {
//     final buffers = roads.where((r) => r['severity'] == 'high').map((road) {
//       final p1 = road['points'][0];
//       final p2 = road['points'][1];
//       return {
//         "type": "Polygon",
//         "coordinates": [[
//           [p1.longitude - 0.0005, p1.latitude - 0.0005],
//           [p1.longitude + 0.0005, p1.latitude - 0.0005],
//           [p2.longitude + 0.0005, p2.latitude + 0.0005],
//           [p2.longitude - 0.0005, p2.latitude + 0.0005],
//           [p1.longitude - 0.0005, p1.latitude - 0.0005]
//         ]]
//       };
//     }).toList();

//     return {"type": "FeatureCollection", "features": buffers.map((b) => {"type": "Feature", "geometry": b}).toList()};
//   }

//   bool _isNearSegment(LatLng p, List<LatLng> segment) {
//     final Distance distance = const Distance();
//     return distance(p, segment[0]) < 50 || distance(p, segment[1]) < 50;
//   }

//   /// Media upload with camera/gallery option
//   // Future<void> _pickAndUploadMedia(LatLng location) async {
//   //   final picker = ImagePicker();
//   //   final choice = await showModalBottomSheet<String>(
//   //     context: context,
//   //     builder: (_) => Column(
//   //       mainAxisSize: MainAxisSize.min,
//   //       children: [
//   //         ListTile(leading: const Icon(Icons.camera_alt), title: const Text("Take Photo"), onTap: () => Navigator.pop(context, "camera")),
//   //         ListTile(leading: const Icon(Icons.photo_library), title: const Text("Choose from Gallery"), onTap: () => Navigator.pop(context, "gallery")),
//   //       ],
//   //     ),
//   //   );

//   //   if (choice == null) return;
//   //   final XFile? file = await picker.pickImage(
//   //       source: choice == "camera" ? ImageSource.camera : ImageSource.gallery
//   //   );

//   //   if (file != null) {
//   //     final req = http.MultipartRequest('POST', Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'));
//   //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
//   //     req.fields['lat'] = location.latitude.toString();
//   //     req.fields['lon'] = location.longitude.toString();
//   //     await req.send();

//   //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("✅ Media uploaded successfully")));
//   //   }
//   // }

//   //working only sending the video lat and long
// //   Future<void> _pickAndUploadMedia(LatLng location) async {
// //   final picker = ImagePicker();
// //   final choice = await showModalBottomSheet<String>(
// //     context: context,
// //     builder: (_) => Column(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         ListTile(leading: const Icon(Icons.camera_alt), title: const Text("Take Photo"), onTap: () => Navigator.pop(context, "camera_photo")),
// //         ListTile(leading: const Icon(Icons.video_call), title: const Text("Record Video"), onTap: () => Navigator.pop(context, "camera_video")),
// //         ListTile(leading: const Icon(Icons.photo_library), title: const Text("Choose Photo from Gallery"), onTap: () => Navigator.pop(context, "gallery_photo")),
// //         ListTile(leading: const Icon(Icons.video_library), title: const Text("Choose Video from Gallery"), onTap: () => Navigator.pop(context, "gallery_video")),
// //       ],
// //     ),
// //   );

// //   if (choice == null) return;

// //   XFile? file;
// //   if (choice == "camera_photo") {
// //     file = await picker.pickImage(source: ImageSource.camera);
// //   } else if (choice == "gallery_photo") {
// //     file = await picker.pickImage(source: ImageSource.gallery);
// //   } else if (choice == "camera_video") {
// //     file = await picker.pickVideo(source: ImageSource.camera);
// //   } else if (choice == "gallery_video") {
// //     file = await picker.pickVideo(source: ImageSource.gallery);
// //   }

// //   if (file != null) {
// //     final req = http.MultipartRequest('POST', Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'));
// //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
// //     req.fields['lat'] = location.latitude.toString();
// //     req.fields['lon'] = location.longitude.toString();
// //     await req.send();

// //     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("✅ Media uploaded successfully")));
// //   }
// // }

// //   void _showHazardAlert(LatLng from, LatLng to) {
// //     showModalBottomSheet(
// //       context: context,
// //       builder: (_) => Container(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             const Text("⚠️ High-Severity Hazard Ahead", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
// //             const SizedBox(height: 8),
// //             const Text("Your route passes through high-severity potholes. Do you want to reroute to avoid them?"),
// //             const SizedBox(height: 12),
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //               children: [
// //                 ElevatedButton(onPressed: () {
// //                   Navigator.pop(context);
// //                   _getRoute(from, to, avoidHazards: true);
// //                 }, child: const Text("Avoid Hazards")),
// //                 TextButton(onPressed: () => Navigator.pop(context), child: const Text("Continue Anyway")),
// //               ],
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// // //sending extra parameters to backend
// // Future<void> _pickAndUploadMedia({
// //   required LatLng location,
// //   required int osmWayId,
// //   required String streetName,
// // }) async {
// //   final picker = ImagePicker();
// //
// //   final choice = await showModalBottomSheet<String>(
// //     context: context,
// //     builder: (_) => Column(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         ListTile(
// //           leading: const Icon(Icons.camera_alt),
// //           title: const Text("Take Photo"),
// //           onTap: () => Navigator.pop(context, "camera_photo"),
// //         ),
// //         ListTile(
// //           leading: const Icon(Icons.video_call),
// //           title: const Text("Record Video"),
// //           onTap: () => Navigator.pop(context, "camera_video"),
// //         ),
// //         ListTile(
// //           leading: const Icon(Icons.photo_library),
// //           title: const Text("Choose Photo from Gallery"),
// //           onTap: () => Navigator.pop(context, "gallery_photo"),
// //         ),
// //         ListTile(
// //           leading: const Icon(Icons.video_library),
// //           title: const Text("Choose Video from Gallery"),
// //           onTap: () => Navigator.pop(context, "gallery_video"),
// //         ),
// //       ],
// //     ),
// //   );
// //
// //   if (choice == null) return;
// //
// //   XFile? file;
// //   if (choice == "camera_photo") {
// //     file = await picker.pickImage(source: ImageSource.camera);
// //   } else if (choice == "gallery_photo") {
// //     file = await picker.pickImage(source: ImageSource.gallery);
// //   } else if (choice == "camera_video") {
// //     file = await picker.pickVideo(source: ImageSource.camera);
// //   } else if (choice == "gallery_video") {
// //     file = await picker.pickVideo(source: ImageSource.gallery);
// //   }
// //
// //   if (file != null) {
// //     final req = http.MultipartRequest(
// //       'POST',
// //       Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'),
// //     );
// //
// //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
// //
// //     // Send all required fields
// //     req.fields['osm_way_id'] = osmWayId.toString();
// //     req.fields['street_name'] = streetName;
// //     req.fields['latitude'] = location.latitude.toString();
// //     req.fields['longitude'] = location.longitude.toString();
// //     req.fields['survey_date'] = DateTime.now().toIso8601String(); // adjust format if needed
// //
// //     await req.send();
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       const SnackBar(content: Text("✅ Media uploaded successfully")),
// //     );
// //   }
// // }

//   // // working showning logs but atharwa sent new one
//   // Future<void> _pickAndUploadMedia({
//   //   required LatLng location,
//   //   required int osmWayId,
//   //   required String streetName,
//   // }) async {
//   //   final picker = ImagePicker();
//   //   print("📌 Opening media picker...");
//   //
//   //   final choice = await showModalBottomSheet<String>(
//   //     context: context,
//   //     builder: (_) => Column(
//   //       mainAxisSize: MainAxisSize.min,
//   //       children: [
//   //         ListTile(
//   //           leading: const Icon(Icons.camera_alt),
//   //           title: const Text("Take Photo"),
//   //           onTap: () {
//   //             print("📷 Camera (Photo) selected");
//   //             Navigator.pop(context, "camera_photo");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.video_call),
//   //           title: const Text("Record Video"),
//   //           onTap: () {
//   //             print("🎥 Camera (Video) selected");
//   //             Navigator.pop(context, "camera_video");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.photo_library),
//   //           title: const Text("Choose Photo from Gallery"),
//   //           onTap: () {
//   //             print("🖼️ Gallery (Photo) selected");
//   //             Navigator.pop(context, "gallery_photo");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.video_library),
//   //           title: const Text("Choose Video from Gallery"),
//   //           onTap: () {
//   //             print("📂 Gallery (Video) selected");
//   //             Navigator.pop(context, "gallery_video");
//   //           },
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   //
//   //   if (choice == null) {
//   //     print("⚠️ No option selected, closing picker.");
//   //     return;
//   //   }
//   //
//   //   XFile? file;
//   //   if (choice == "camera_photo") {
//   //     file = await picker.pickImage(source: ImageSource.camera);
//   //   } else if (choice == "gallery_photo") {
//   //     file = await picker.pickImage(source: ImageSource.gallery);
//   //   } else if (choice == "camera_video") {
//   //     file = await picker.pickVideo(source: ImageSource.camera);
//   //   } else if (choice == "gallery_video") {
//   //     file = await picker.pickVideo(source: ImageSource.gallery);
//   //   }
//   //
//   //   if (file == null) {
//   //     print("❌ No file selected or capture cancelled.");
//   //     return;
//   //   }
//   //
//   //   print("✅ File selected: ${file.path}");
//   //   print("📍 Location: Lat=${location.latitude}, Lon=${location.longitude}");
//   //   print("🛣️ Street: $streetName (OSM ID: $osmWayId)");
//   //
//   //   try {
//   //     final req = http.MultipartRequest(
//   //       'POST',
//   //       Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'),
//   //     );
//   //
//   //     // Attach file
//   //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
//   //
//   //     // Attach metadata fields
//   //     req.fields['osm_way_id'] = osmWayId.toString();
//   //     req.fields['street_name'] = streetName;
//   //     req.fields['latitude'] = location.latitude.toString();
//   //     req.fields['longitude'] = location.longitude.toString();
//   //     req.fields['survey_date'] = DateTime.now().toIso8601String();
//   //
//   //     // 🔥 Log full request body (fields + file)
//   //     print("📡 Upload Request Body:");
//   //     print("  ➤ Fields: ${req.fields}");
//   //     for (var f in req.files) {
//   //       print("  ➤ File: field=${f.field}, filename=${f.filename}, length=${f.length}");
//   //     }
//   //
//   //     final response = await req.send();
//   //     print("📬 Server responded with status: ${response.statusCode}");
//   //
//   //     if (response.statusCode == 200) {
//   //       print("✅ Media uploaded successfully!");
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         const SnackBar(content: Text("✅ Media uploaded successfully")),
//   //       );
//   //     } else {
//   //       print("⚠️ Upload failed! Status: ${response.statusCode}");
//   //       final respStr = await response.stream.bytesToString();
//   //       print("⚠️ Server Response Body: $respStr"); // <-- log error details
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("⚠️ Upload failed (Status: ${response.statusCode})")),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     print("❌ Exception during upload: $e");
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text("❌ Error uploading media")),
//   //     );
//   //   }
//   // }

//   // //atharwa backend like formatting
//   // Future<void> _pickAndUploadMedia({
//   //   required LatLng location,
//   //   required int osmWayId,
//   //   required String streetName,
//   // }) async {
//   //   final picker = ImagePicker();
//   //   print("📌 Opening media picker...");
//   //
//   //   final choice = await showModalBottomSheet<String>(
//   //     context: context,
//   //     builder: (_) => Column(
//   //       mainAxisSize: MainAxisSize.min,
//   //       children: [
//   //         ListTile(
//   //           leading: const Icon(Icons.camera_alt),
//   //           title: const Text("Take Photo"),
//   //           onTap: () {
//   //             print("📷 Camera (Photo) selected");
//   //             Navigator.pop(context, "camera_photo");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.video_call),
//   //           title: const Text("Record Video"),
//   //           onTap: () {
//   //             print("🎥 Camera (Video) selected");
//   //             Navigator.pop(context, "camera_video");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.photo_library),
//   //           title: const Text("Choose Photo from Gallery"),
//   //           onTap: () {
//   //             print("🖼 Gallery (Photo) selected");
//   //             Navigator.pop(context, "gallery_photo");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.video_library),
//   //           title: const Text("Choose Video from Gallery"),
//   //           onTap: () {
//   //             print("📂 Gallery (Video) selected");
//   //             Navigator.pop(context, "gallery_video");
//   //           },
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   //
//   //   if (choice == null) {
//   //     print("⚠ No option selected, closing picker.");
//   //     return;
//   //   }
//   //
//   //   XFile? file;
//   //   if (choice == "camera_photo") {
//   //     file = await picker.pickImage(source: ImageSource.camera);
//   //   } else if (choice == "gallery_photo") {
//   //     file = await picker.pickImage(source: ImageSource.gallery);
//   //   } else if (choice == "camera_video") {
//   //     file = await picker.pickVideo(source: ImageSource.camera);
//   //   } else if (choice == "gallery_video") {
//   //     file = await picker.pickVideo(source: ImageSource.gallery);
//   //   }
//   //
//   //   if (file == null) {
//   //     print("❌ No file selected or capture cancelled.");
//   //     return;
//   //   }
//   //
//   //   print("✅ File selected: ${file.path}");
//   //   print("📍 Location: Lat=${location.latitude}, Lon=${location.longitude}");
//   //   print("🛣 Street: $streetName (OSM ID: $osmWayId)");
//   //
//   //   try {
//   //     final req = http.MultipartRequest(
//   //       'POST',
//   //       Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'), // <-- fixed trailing slash
//   //     );
//   //
//   //     // Attach file
//   //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
//   //
//   //     // Attach metadata fields
//   //     req.fields['osm_way_id'] = osmWayId.toString();
//   //     req.fields['street_name'] = streetName;
//   //     req.fields['latitude'] = location.latitude.toString();
//   //     req.fields['longitude'] = location.longitude.toString();
//   //     req.fields['survey_date'] = DateTime.now().toIso8601String();
//   //
//   //     // 🔥 Log full request body (fields + file)
//   //     print("📡 Upload Request Body:");
//   //     print("  ➤ Fields: ${req.fields}");
//   //     for (var f in req.files) {
//   //       print("  ➤ File: field=${f.field}, filename=${f.filename}, length=${f.length}");
//   //     }
//   //
//   //     final response = await req.send();
//   //     print("📬 Server responded with status: ${response.statusCode}");
//   //
//   //     if (response.statusCode == 200) {
//   //       print("✅ Media uploaded successfully!");
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         const SnackBar(content: Text("✅ Media uploaded successfully")),
//   //       );
//   //     } else {
//   //       print("⚠ Upload failed! Status: ${response.statusCode}");
//   //       final respStr = await response.stream.bytesToString();
//   //       print("⚠ Server Response Body: $respStr"); // <-- log error details
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("⚠ Upload failed (Status: ${response.statusCode})")),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     print("❌ Exception during upload: $e");
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text("❌ Error uploading media")),
//   //     );
//   //   }
//   // }

//   //in this code we get responce to the frontend
//   // Future<void> _pickAndUploadMedia({
//   //   required LatLng location,
//   //   required int osmWayId,
//   //   required String streetName,
//   // }) async {
//   //   final picker = ImagePicker();
//   //   print("📌 Opening media picker...");
//   //
//   //   final choice = await showModalBottomSheet<String>(
//   //     context: context,
//   //     builder: (_) => Column(
//   //       mainAxisSize: MainAxisSize.min,
//   //       children: [
//   //         ListTile(
//   //           leading: const Icon(Icons.camera_alt),
//   //           title: const Text("Take Photo"),
//   //           onTap: () {
//   //             print("📷 Camera (Photo) selected");
//   //             Navigator.pop(context, "camera_photo");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.video_call),
//   //           title: const Text("Record Video"),
//   //           onTap: () {
//   //             print("🎥 Camera (Video) selected");
//   //             Navigator.pop(context, "camera_video");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.photo_library),
//   //           title: const Text("Choose Photo from Gallery"),
//   //           onTap: () {
//   //             print("🖼 Gallery (Photo) selected");
//   //             Navigator.pop(context, "gallery_photo");
//   //           },
//   //         ),
//   //         ListTile(
//   //           leading: const Icon(Icons.video_library),
//   //           title: const Text("Choose Video from Gallery"),
//   //           onTap: () {
//   //             print("📂 Gallery (Video) selected");
//   //             Navigator.pop(context, "gallery_video");
//   //           },
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   //
//   //   if (choice == null) {
//   //     print("⚠ No option selected, closing picker.");
//   //     return;
//   //   }
//   //
//   //   XFile? file;
//   //   if (choice == "camera_photo") {
//   //     file = await picker.pickImage(source: ImageSource.camera);
//   //   } else if (choice == "gallery_photo") {
//   //     file = await picker.pickImage(source: ImageSource.gallery);
//   //   } else if (choice == "camera_video") {
//   //     file = await picker.pickVideo(source: ImageSource.camera);
//   //   } else if (choice == "gallery_video") {
//   //     file = await picker.pickVideo(source: ImageSource.gallery);
//   //   }
//   //
//   //   if (file == null) {
//   //     print("❌ No file selected or capture cancelled.");
//   //     return;
//   //   }
//   //
//   //   print("✅ File selected: ${file.path}");
//   //   print("📍 Location: Lat=${location.latitude}, Lon=${location.longitude}");
//   //   print("🛣 Street: $streetName (OSM ID: $osmWayId)");
//   //
//   //   try {
//   //     final req = http.MultipartRequest(
//   //       'POST',
//   //       Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'),
//   //     );
//   //
//   //     // Attach file
//   //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
//   //
//   //     // Attach metadata fields
//   //     req.fields['osm_way_id'] = osmWayId.toString();
//   //     req.fields['street_name'] = streetName;
//   //     req.fields['latitude'] = location.latitude.toString();
//   //     req.fields['longitude'] = location.longitude.toString();
//   //     req.fields['survey_date'] = DateTime.now().toIso8601String();
//   //
//   //     print("📡 Upload Request Body: ${req.fields}");
//   //
//   //     final streamedResponse = await req.send();
//   //     final response = await http.Response.fromStream(streamedResponse);
//   //
//   //     print("📬 Server responded with status: ${response.statusCode}");
//   //
//   //     if (response.statusCode == 200) {
//   //       final data = jsonDecode(response.body);
//   //
//   //       final potholes = data['pothole_count'] ?? 0;
//   //       final severity = data['severity'] ?? {};
//   //
//   //       print("✅ Potholes detected: $potholes, Severity: $severity");
//   //
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("✅ $potholes potholes detected\nSeverity: $severity")),
//   //       );
//   //
//   //       // 🔹 Here you can also plot potholes on the map with severity
//   //       // Example: mapController.addMarker(location, severity);
//   //
//   //     } else {
//   //       print("⚠ Upload failed! Status: ${response.statusCode}");
//   //       print("⚠ Response Body: ${response.body}");
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("❌ Upload failed (Status: ${response.statusCode})")),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     print("❌ Exception during upload: $e");
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text("❌ Error uploading media")),
//   //     );
//   //   }
//   // }
//   //
//   // // wroking but commenting due to the adding of the progress bar
//   // Future<void> _pickAndUploadMedia({
//   //   required LatLng location,
//   //   required int osmWayId,
//   //   required String streetName,
//   // }) async {
//   //   final picker = ImagePicker();
//   //   XFile? file = await picker.pickVideo(source: ImageSource.gallery);
//   //
//   //   if (file == null) {
//   //     print("❌ No file selected.");
//   //     return;
//   //   }
//   //
//   //   try {
//   //     final req = http.MultipartRequest(
//   //       'POST',
//   //       Uri.parse('https://pothole-detection-zj7l.onrender.com/upload'),
//   //     );
//   //
//   //     // Attach file
//   //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
//   //
//   //     // Metadata
//   //     req.fields['osm_way_id'] = osmWayId.toString();
//   //     req.fields['street_name'] = streetName;
//   //     req.fields['latitude'] = location.latitude.toString();
//   //     req.fields['longitude'] = location.longitude.toString();
//   //     req.fields['survey_date'] = DateTime.now().toIso8601String();
//   //
//   //     final streamedResponse = await req.send();
//   //     final response = await http.Response.fromStream(streamedResponse);
//   //
//   //     if (response.statusCode == 200) {
//   //       final data = jsonDecode(response.body);
//   //
//   //       final potholes = data['pothole_count'] ?? 0;
//   //       final severity = data['severity'] ?? {};
//   //
//   //       print("✅ Potholes: $potholes | Severity: $severity");
//   //
//   //       // 🔹 Update the selected road in _roads
//   //       setState(() {
//   //         for (var r in _roads) {
//   //           if (r['osm_id'] == osmWayId) {
//   //             r['pothole_count'] = potholes;
//   //             r['severity'] = severity;
//   //             break;
//   //           }
//   //         }
//   //       });
//   //
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("✅ $potholes potholes detected\nSeverity: $severity")),
//   //       );
//   //     } else {
//   //       print("⚠ Upload failed: ${response.statusCode}");
//   //       print("⚠ Response Body: ${response.body}");
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("❌ Upload failed (Status: ${response.statusCode})")),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     print("❌ Exception during upload: $e");
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text("❌ Error uploading media")),
//   //     );
//   //   }
//   // }
//   // Add these state variables if not already present:
//   bool isProcessingVideo = false;
//   double uploadProgress = 0;

// // Method to pick and upload video/photo, now with record option
//   Future<void> pickAndUploadMedia({
//     required LatLng location,
//     required int osmWayId,
//     required String streetName,
//   }) async {
//     final picker = ImagePicker();

//     // Show picker with record video option:
//     String? choice = await showModalBottomSheet<String>(
//       context: context,
//       builder: (context) {
//         return SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.camera_alt),
//                 title: const Text('Take Photo'),
//                 onTap: () => Navigator.pop(context, 'camera_photo'),
//               ),
//               ListTile(
//                 leading: const Icon(Icons.videocam),
//                 title: const Text('Record Video'),
//                 onTap: () => Navigator.pop(context, 'camera_video'),
//               ),
//               ListTile(
//                 leading: const Icon(Icons.photo_library),
//                 title: const Text('Choose Photo from Gallery'),
//                 onTap: () => Navigator.pop(context, 'gallery_photo'),
//               ),
//               ListTile(
//                 leading: const Icon(Icons.video_library),
//                 title: const Text('Choose Video from Gallery'),
//                 onTap: () => Navigator.pop(context, 'gallery_video'),
//               ),
//             ],
//           ),
//         );
//       },
//     );

//     if (choice == null) return;

//     XFile? file;
//     try {
//       if (choice == 'camera_photo') {
//         file = await picker.pickImage(source: ImageSource.camera);
//       } else if (choice == 'gallery_photo') {
//         file = await picker.pickImage(source: ImageSource.gallery);
//       } else if (choice == 'camera_video') {
//         file = await picker.pickVideo(source: ImageSource.camera);
//       } else if (choice == 'gallery_video') {
//         file = await picker.pickVideo(source: ImageSource.gallery);
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error picking media: $e')),
//       );
//       return;
//     }

//     if (file == null) return;

//     setState(() {
//       isProcessingVideo = true;
//       uploadProgress = 0;
//     });

//     try {
//       final uri = Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//       final req = http.MultipartRequest('POST', uri);
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['osm_way_id'] = osmWayId.toString();
//       req.fields['street_name'] = streetName;
//       req.fields['latitude'] = location.latitude.toString();
//       req.fields['longitude'] = location.longitude.toString();
//       req.fields['survey_date'] = DateTime.now().toIso8601String();

//       final streamedResponse = await req.send();

//       final response = await http.Response.fromStream(streamedResponse);

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String? taskId = data['task_id'];
//         if (taskId != null) {
//           pollVideoProcessingProgress(taskId);
//         } else {
//           setState(() => isProcessingVideo = false);
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Upload complete but no processing task found')),
//           );
//         }
//       } else {
//         setState(() => isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Upload failed with code ${response.statusCode}')),
//         );
//       }
//     } catch (e) {
//       setState(() => isProcessingVideo = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Upload error: $e')),
//       );
//     }
//   }

//   void pollVideoProcessingProgress(String taskId) {
//     const pollingInterval = Duration(seconds: 1);

//     Timer.periodic(pollingInterval, (timer) async {
//       try {
//         final statusResponse = await http.get(Uri.parse('https://pothole-detection-zj7l.onrender.com/status/$taskId'));

//         if (statusResponse.statusCode == 200) {
//           final statusData = jsonDecode(statusResponse.body);
//           final String status = statusData['status'];
//           final int progress = statusData['progress'] ?? 0;

//           setState(() {
//             uploadProgress = progress / 100;
//           });

//           if (status == 'completed' || status == 'error') {
//             timer.cancel();
//             setState(() => isProcessingVideo = false);

//             if (status == 'completed') {
//               final result = statusData['result'];
//               if (result != null && result['osm_way_id'] != null) {
//                 final int osmWayId = result['osm_way_id'];
//                 setState(() {
//                   for (var road in roads) {
//                     if (road['osmid'] == osmWayId) {
//                       road['potholecount'] = result['pothole_count'] ?? 0;
//                       road['severity'] = result['severity'] ?? 'low';
//                       break;
//                     }
//                   }
//                 });
//               }
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processed and map updated')),
//               );
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processing failed')),
//               );
//             }
//           }
//         } else {
//           timer.cancel();
//           setState(() => isProcessingVideo = false);
//         }
//       } catch (e) {
//         timer.cancel();
//         setState(() => isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error checking processing status: $e')),
//         );
//       }
//     });
//   }

//   void _showHazardAlert(LatLng from, LatLng to) { showModalBottomSheet( context: context, builder: (_) => Container( padding: const EdgeInsets.all(16), child: Column( mainAxisSize: MainAxisSize.min, children: [ const Text("⚠️ High-Severity Hazard Ahead", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 8), const Text("Your route passes through high-severity potholes. Do you want to reroute to avoid them?"), const SizedBox(height: 12), Row( mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [ ElevatedButton(onPressed: () { Navigator.pop(context); _getRoute(from, to, avoidHazards: true); }, child: const Text("Avoid Hazards")), TextButton(onPressed: () => Navigator.pop(context), child: const Text("Continue Anyway")), ], ) ], ), ), ); }

//   bool _isPointNearPolyline(LatLng point, List<LatLng> polyline, double thresholdMeters) {
//   final distance = const Distance();
//   for (var p in polyline) {
//     if (distance(point, p) <= thresholdMeters) {
//       return true;
//     }
//   }
//   return false;
// }

// void _showUploadDialog(Map<String, dynamic> road) {
//   showDialog(
//     context: context,
//     builder: (_) => AlertDialog(
//       title: Text("Street: ${road['name']}"),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.pop(context);
//             // _pickAndUploadMedia(road['points'].first);
//             pickAndUploadMedia(
//   location: road['points'].first,
//   osmWayId: road['osm_id'],      // make sure to store this when fetching roads
//   streetName: road['name'] ?? "Unknown Road",
// );

//           },
//           child: const Text("Upload Video"),
//         ),
//         TextButton(
//           onPressed: () => Navigator.pop(context),
//           child: const Text("Cancel"),
//         ),
//       ],
//     ),
//   );
// }

//   Widget _buildSearchField(TextEditingController controller, String hint, Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory.where((item) => item.toLowerCase().contains(pattern.toLowerCase())).toList(),
//         itemBuilder: (context, suggestion) => ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) onSelected(pos);
//         },
//         builder: (context, searchController, focusNode) {
//           return TextField(
//             controller: searchController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Smart Street Map"), backgroundColor: Colors.deepOrange),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//     initialCenter: LatLng(18.51553, 73.85827),
//     initialZoom: 16,
//     onMapEvent: (event) async {
//       if (event is MapEventMoveEnd) {
//         final bounds = _mapController.camera.visibleBounds;
//         final roads = await fetchRoads(bounds);
//         setState(() => _roads = roads);
//       }
//     },
//     onTap: (tapPosition, tapLatLng) {
//       for (int i = 0; i < _roads.length; i++) {
//         if (_isPointNearPolyline(tapLatLng, _roads[i]["points"], 20)) {
//           setState(() => _selectedRoadIndex = i);
//           _showUploadDialog(_roads[i]);
//           break;
//         }
//       }
//     },
//   ),
//             children: [
//               TileLayer(urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png", userAgentPackageName: 'com.example.potholeapp'),

//               if (_userLocation != null)
//                 MarkerLayer(markers: [Marker(point: _userLocation!, width: 40, height: 40, child: const Icon(Icons.my_location, color: Colors.blue, size: 36))]),

//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(polylines: [Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue)]),

//               // PolylineLayer(
//               //   polylines: roads.map((road) {
//               //     final color = {'high': Colors.red, 'moderate': Colors.orange, 'low': Colors.yellow}[road['severity']] ?? Colors.green;
//               //     return Polyline(points: List<LatLng>.from(road['points']), strokeWidth: 6, color: color);
//               //   }).toList(),
//               // ),

//               //for clickable street
// //               PolylineLayer(
// //   polylines: roads.asMap().entries.map((entry) {
// //     int index = entry.key;
// //     var road = entry.value;

// //     final baseColor = {
// //       'high': Colors.red,
// //       'moderate': Colors.orange,
// //       'low': Colors.yellow,
// //     }[road['severity']] ?? Colors.green;

// //     final highlightColor = Colors.blueAccent;

// //     return Polyline(
// //       points: List<LatLng>.from(road['points']),
// //       strokeWidth: _selectedRoadIndex == index ? 8 : 6,
// //       color: _selectedRoadIndex == index ? highlightColor : baseColor,
// //     );
// //   }).toList(),
// // ),
// PolylineLayer(
//   polylines: _roads.asMap().entries.map((entry) {
//     int index = entry.key;
//     var road = entry.value;
//     return Polyline(
//       points: road["points"],
//       color: _selectedRoadIndex == index ? Colors.blue : Colors.orange,
//       strokeWidth: _selectedRoadIndex == index ? 6 : 4,
//     );
//   }).toList(),
// ),

//               // MarkerLayer(
//               //   markers: roads.map((road) {
//               //     final points = List<LatLng>.from(road['points']);
//               //     final center = LatLng((points[0].latitude + points[1].latitude) / 2, (points[0].longitude + points[1].longitude) / 2);
//               //     final info = Map<String, dynamic>.from(road['details']);
//               //     return Marker(
//               //       point: center,
//               //       width: 60,
//               //       height: 60,
//               //       child: GestureDetector(
//               //         onTap: () {
//               //           showDialog(
//               //             context: context,
//               //             builder: (_) => AlertDialog(
//               //               title: Text('Street: ${info['street']}'),
//               //               content: Text("🕳️ Potholes: ${info['holes']}\n📏 Max Depth: ${info['maxDepth']}\n↔️ Largest Width: ${info['largestWidth']}"),
//               //               actions: [
//               //                 TextButton(onPressed: () => _pickAndUploadMedia(center), child: const Text("Upload Media")),
//               //                 TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
//               //               ],
//               //             ),
//               //           );
//               //         },
//               //         child: const Icon(Icons.warning, color: Colors.red, size: 30),
//               //       ),
//               //     );
//               //   }).toList(),
//               // ),

//               //for clickable street
//               MarkerLayer(
//   markers: roads.asMap().entries.map((entry) {
//     int index = entry.key;
//     var road = entry.value;
//     final points = List<LatLng>.from(road['points']);
//     final center = LatLng(
//       (points[0].latitude + points[1].latitude) / 2,
//       (points[0].longitude + points[1].longitude) / 2,
//     );
//     final info = Map<String, dynamic>.from(road['details']);

//     return Marker(
//       point: center,
//       width: 60,
//       height: 60,
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             _selectedRoadIndex = index; // highlight this road
//           });

// //           showDialog(
// //             context: context,
// //             builder: (_) => AlertDialog(
// //               title: Text('Street: ${info['street']}'),
// //               content: Text(
// //                 "🕳️ Potholes: ${info['holes']}\n📏 Max Depth: ${info['maxDepth']}\n↔️ Largest Width: ${info['largestWidth']}"
// //               ),
// //               actions: [
// //                 // TextButton(
// //                 //   onPressed: () {
// //                 //     Navigator.pop(context);
// //                 //     _pickAndUploadMedia(center);
// //                 //   },
// //                 //   child: const Text("Upload Video"),
// //                 // ),
// //                 TextButton(
// //   onPressed: () {
// //     Navigator.pop(context);
// //     _pickAndUploadMedia(
// //       location: center,
// //       osmWayId: road['osm_id'],                 // Make sure this is set in fetchRoads()
// //       streetName: info['street'] ?? 'Unknown',  // from road details
// //     );
// //   },
// //   child: const Text("Upload Video"),
// // ),
// //
// //                 TextButton(
// //                   onPressed: () => Navigator.pop(context),
// //                   child: const Text("Close"),
// //                 ),
// //               ],
// //             ),
// //           );
//           showDialog(
//             context: context,
//             builder: (_) {
//               final potholeCount = road['pothole_count'] ?? "Unknown";
//               final severity = road['severity'] ?? {};

//               return AlertDialog(
//                 title: Text('Street: ${road['name']}'),
//                 content: Text(
//                   potholeCount == 0
//                       ? "✅ No potholes detected"
//                       : "🕳️ Potholes: $potholeCount\nSeverity: $severity",
//                 ),
//                 actions: [
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                       pickAndUploadMedia(
//                         location: center,
//                         osmWayId: road['osm_id'],
//                         streetName: road['name'],
//                       );
//                     },
//                     child: const Text("Upload Video"),
//                   ),
//                   TextButton(
//                     onPressed: () => Navigator.pop(context),
//                     child: const Text("Close"),
//                   ),
//                 ],
//               );
//             },
//           );

//         },
//         child: Icon(
//           Icons.warning,
//           color: _selectedRoadIndex == index ? Colors.blue : Colors.red,
//           size: 30,
//         ),
//       ),
//     );
//   }).toList(),
// ),

//             ],
//           ),
//           if (isProcessingVideo)
//             Positioned.fill(
//               child: Container(
//                 color: Colors.black54,
//                 child: Center(
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       CircularProgressIndicator(value: uploadProgress),
//                       const SizedBox(height: 20),
//                       Text(
//                         uploadProgress < 1.0
//                             ? 'Uploading and processing video... ${(uploadProgress * 100).toStringAsFixed(1)}%'
//                             : 'Processing complete, updating map...',
//                         style: const TextStyle(color: Colors.white, fontSize: 18),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//           Positioned(
//             top: 10,
//             left: 12,
//             right: 12,
//             child: Column(
//               children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//               ],
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.my_location),
//         onPressed: () {
//           setState(() => _followUser = true);
//           if (_userLocation != null) _mapController.move(_userLocation!, 16);
//         },
//       ),
//     );
//   }
// }

//
// //tanishk pro

// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class MapScreen extends StatefulWidget {
//   const MapScreen({Key? key}) : super(key: key);
//   @override
//   _MapScreenState createState() => _MapScreenState();
// }

// class _MapScreenState extends State<MapScreen> {
//   late MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();

//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//   bool _followUser = true;
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;

//   final String _orsKey = "YOUR_OPENROUTESERVICE_KEY_HERE";

//   String _selectedMapType = "Default";

//   bool _isProcessingVideo = false;
//   double _uploadProgress = 0;

//   final Map<String, String> _mapTypes = {
//     "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//     "Satellite": "https://{s}.google.com/vt/lyrs=s&x={x}&y={y}&z={z}",
//     "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
//   };

//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _initLocationAndSearch();
//   }

//   Future<void> _initLocationAndSearch() async {
//     await _getUserLocationLive();
//     await _loadSearchHistory();
//   }

//   Future<void> _getUserLocationLive() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return;
//     }
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied ||
//         permission == LocationPermission.deniedForever) {
//       permission = await Geolocator.requestPermission();
//       if (permission != LocationPermission.always &&
//           permission != LocationPermission.whileInUse) {
//         return;
//       }
//     }
//     Geolocator.getPositionStream(
//       locationSettings: LocationSettings(
//         accuracy: LocationAccuracy.bestForNavigation,
//         distanceFilter: 2,
//       ),
//     ).listen((Position position) {
//       setState(() {
//         _userLocation = LatLng(position.latitude, position.longitude);
//         if (_followUser) _mapController.move(_userLocation!, _mapController.zoom);
//       });
//     });
//   }

//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }

//   Future<void> _addToHistory(String term) async {
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) {
//         _searchHistory = _searchHistory.sublist(0, 5);
//       }
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }

//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }

//   Future<void> _getRoute(LatLng from, LatLng to, {bool avoidHazards = false}) async {
//     String url =
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$_orsKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';
//     if (avoidHazards) {
//       final polygons = _buildAvoidPolygons();
//       url += "&avoid_polygons=${Uri.encodeComponent(jsonEncode(polygons))}";
//     }
//     final res = await http.get(Uri.parse(url));
//     if (res.statusCode == 200) {
//       final data = jsonDecode(res.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       setState(() {
//         _routePoints = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//       });
//     }
//   }

//   Map<String, dynamic> _buildAvoidPolygons() {
//     final buffers = _roads.where((r) => r['severity'] == 'high').map((road) {
//       final p1 = road['points'][0];
//       final p2 = road['points'][1];
//       return {
//         "type": "Polygon",
//         "coordinates": [
//           [
//             [p1.longitude - 0.0005, p1.latitude - 0.0005],
//             [p1.longitude + 0.0005, p1.latitude - 0.0005],
//             [p2.longitude + 0.0005, p2.latitude + 0.0005],
//             [p2.longitude - 0.0005, p2.latitude + 0.0005],
//             [p1.longitude - 0.0005, p1.latitude - 0.0005],
//           ]
//         ]
//       };
//     }).toList();
//     return {
//       "type": "FeatureCollection",
//       "features": buffers.map((b) => {"type": "Feature", "geometry": b}).toList(),
//     };
//   }

//   bool _isNearSegment(LatLng p, List<LatLng> segment) {
//     final distance = const Distance();
//     return distance(p, segment[0]) < 50 || distance(p, segment[1]) < 50;
//   }

//   Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
//     final overpassQuery = """
//     [out:json];
//     way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});
//     out geom;
//   """;

//     final url = Uri.parse("https://overpass-api.de/api/interpreter");
//     final response = await http.post(url, body: {"data": overpassQuery});
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       List<Map<String, dynamic>> roads = [];

//       for (var element in data["elements"]) {
//         if (element["type"] == "way" && element["geometry"] != null) {
//           List<LatLng> points = element["geometry"]
//               .map<LatLng>((g) => LatLng(g["lat"], g["lon"]))
//               .toList();
//           roads.add({
//             "osm_id": element["id"],
//             "name": element["tags"]?["name"] ?? "Unnamed Road",
//             "points": points,
//             "severity": "low",
//             "details": {},
//             "potholecount": 0
//           });
//         }
//       }
//       return roads;
//     } else {
//       throw Exception("Failed to fetch roads");
//     }
//   }

//   bool _isPointNearPolyline(LatLng point, List<LatLng> polyline, double thresholdMeters) {
//     final Distance distance = const Distance();
//     for (int i = 0; i < polyline.length - 1; i++) {
//       double dist = _distancePointToSegment(point, polyline[i], polyline[i + 1], distance);
//       if (dist < thresholdMeters) return true;
//     }
//     return false;
//   }

//   double _distancePointToSegment(LatLng p, LatLng v, LatLng w, Distance distance) {
//     double l2 = distance(v, w) * distance(v, w);
//     if (l2 == 0.0) return distance(p, v);
//     double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
//             (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
//         l2;
//     t = t.clamp(0.0, 1.0);
//     LatLng projection = LatLng(
//         v.latitude + t * (w.latitude - v.latitude),
//         v.longitude + t * (w.longitude - v.longitude));
//     return distance(p, projection);
//   }

//   // Media picker with record and upload & backend progress tracking
//   Future<void> pickAndUploadMedia({
//     required LatLng location,
//     required int osmWayId,
//     required String streetName,
//   }) async {
//     final picker = ImagePicker();

//     String? choice = await showModalBottomSheet<String>(
//       context: context,
//       builder: (context) {
//         return SafeArea(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ListTile(
//                   leading: const Icon(Icons.camera_alt),
//                   title: const Text('Take Photo'),
//                   onTap: () => Navigator.pop(context, 'camera_photo'),
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.videocam),
//                   title: const Text('Record Video'),
//                   onTap: () => Navigator.pop(context, 'camera_video'),
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.photo_library),
//                   title: const Text('Choose Photo from Gallery'),
//                   onTap: () => Navigator.pop(context, 'gallery_photo'),
//                 ),
//                 ListTile(
//                   leading: const Icon(Icons.video_library),
//                   title: const Text('Choose Video from Gallery'),
//                   onTap: () => Navigator.pop(context, 'gallery_video'),
//                 ),
//               ],
//             ));
//       },
//     );

//     if (choice == null) return;

//     XFile? file;
//     try {
//       if (choice == 'camera_photo') file = await picker.pickImage(source: ImageSource.camera);
//       else if (choice == 'gallery_photo') file = await picker.pickImage(source: ImageSource.gallery);
//       else if (choice == 'camera_video') file = await picker.pickVideo(source: ImageSource.camera);
//       else if (choice == 'gallery_video') file = await picker.pickVideo(source: ImageSource.gallery);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error picking media: $e')));
//       return;
//     }

//     if (file == null) return;

//     setState(() {
//       _isProcessingVideo = true;
//       _uploadProgress = 0;
//     });

//     try {
//       final uri = Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//       final req = http.MultipartRequest('POST', uri);
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['osm_way_id'] = osmWayId.toString();
//       req.fields['street_name'] = streetName;
//       req.fields['latitude'] = location.latitude.toString();
//       req.fields['longitude'] = location.longitude.toString();
//       req.fields['survey_date'] = DateTime.now().toIso8601String();

//       final streamedResponse = await req.send();
//       final response = await http.Response.fromStream(streamedResponse);

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String? taskId = data['task_id'];
//         if (taskId != null) {
//           _pollVideoProcessingProgress(taskId);
//         } else {
//           setState(() => _isProcessingVideo = false);
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Upload complete but no processing task found')),
//           );
//         }
//       } else {
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Upload failed with code ${response.statusCode}')),
//         );
//       }
//     } catch (e) {
//       setState(() => _isProcessingVideo = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Upload error: $e')),
//       );
//     }
//   }

//   void _pollVideoProcessingProgress(String taskId) {
//     const pollingInterval = Duration(seconds: 1);

//     Timer.periodic(pollingInterval, (timer) async {
//       try {
//         final statusResponse = await http.get(Uri.parse('https://pothole-detection-zj7l.onrender.com/status/$taskId'));
//         if (statusResponse.statusCode == 200) {
//           final statusData = jsonDecode(statusResponse.body);
//           final String status = statusData['status'];
//           final int progress = statusData['progress'] ?? 0;

//           setState(() {
//             _uploadProgress = progress / 100;
//           });

//           if (status == 'completed' || status == 'error') {
//             timer.cancel();
//             setState(() => _isProcessingVideo = false);

//             if (status == 'completed') {
//               final result = statusData['result'];
//               if (result != null && result['osm_way_id'] != null) {
//                 final int osmWayId = result['osm_way_id'];
//                 setState(() {
//                   for (final road in _roads) {
//                     if (road['osm_id'] == osmWayId) {
//                       road['potholecount'] = result['pothole_count'] ?? 0;
//                       road['severity'] = result['severity'] ?? 'low';
//                       break;
//                     }
//                   }
//                 });
//               }
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processed and map updated')),
//               );
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processing failed')),
//               );
//             }
//           }
//         } else {
//           timer.cancel();
//           setState(() => _isProcessingVideo = false);
//         }
//       } catch (e) {
//         timer.cancel();
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error checking processing status: $e')),
//         );
//       }
//     });
//   }

//   Widget _buildSearchField(TextEditingController controller, String hint, Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory.where((item) => item.toLowerCase().contains(pattern.toLowerCase())).toList(),
//         itemBuilder: (context, suggestion) => ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) {
//             onSelected(pos);
//           }
//         },
//         builder: (context, textEditingController, focusNode) {
//           return TextField(
//             controller: textEditingController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final tileUrl = _mapTypes[_selectedMapType] ?? _mapTypes.values.first;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Pothole Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: DropdownButton<String>(
//               value: _selectedMapType,
//               dropdownColor: Colors.deepOrangeAccent,
//               iconEnabledColor: Colors.white,
//               underline: Container(),
//               items: _mapTypes.keys
//                   .map((type) => DropdownMenuItem(
//                         value: type,
//                         child: Text(type, style: const TextStyle(color: Colors.white)),
//                       ))
//                   .toList(),
//               onChanged: (val) {
//                 if (val != null) {
//                   setState(() => _selectedMapType = val);
//                 }
//               },
//             ),
//           )
//         ],
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//                 center: _userLocation ?? LatLng(18.51553, 73.85827),
//                 zoom: 16,
//                 maxZoom: 18.0,
//                 onMapEvent: (e) async {
//                   if (e is MapEventMoveEnd) {
//                     final bounds = _mapController.camera.visibleBounds;
//                     if (bounds != null) {
//                       final roads = await fetchRoads(bounds);
//                       setState(() => _roads = roads);
//                     }
//                   }
//                 },
//                 onTap: (tapPos, tapLatLng) {
//                   for (int i = 0; i < _roads.length; i++) {
//                     if (_isPointNearPolyline(tapLatLng, _roads[i]["points"], 20)) {
//                       setState(() => _selectedRoadIndex = i);
//                       _showUploadDialog(_roads[i]);
//                       break;
//                     }
//                   }
//                 }),
//             children: [
//               TileLayer(urlTemplate: tileUrl, userAgentPackageName: 'com.example.potholeapp'),
//               if (_userLocation != null)
//                 MarkerLayer(markers: [
//                   Marker(
//                     point: _userLocation!,
//                     width: 40,
//                     height: 40,
//                     child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//                   )
//                 ]),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(polylines: [Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue)]),
//               PolylineLayer(
//                   polylines: _roads
//                       .map((road) => Polyline(
//                           points: List<LatLng>.from(road['points']),
//                           strokeWidth: _selectedRoadIndex != null && _roads.indexOf(road) == _selectedRoadIndex ? 8 : 6,
//                           color: road['severity'] == 'high'
//                               ? Colors.red
//                               : road['severity'] == 'moderate'
//                                   ? Colors.orange
//                                   : road['severity'] == 'low'
//                                       ? Colors.yellow
//                                       : Colors.green))
//                       .toList()),
//             ],
//           ),
//           if (_isProcessingVideo)
//             Positioned.fill(
//                 child: Container(
//                     color: Colors.black54,
//                     child: Center(
//                       child: Column(mainAxisSize: MainAxisSize.min, children: [
//                         CircularProgressIndicator(value: _uploadProgress),
//                         const SizedBox(height: 20),
//                         Text(
//                           _uploadProgress < 1.0
//                               ? 'Uploading and processing video... ${(_uploadProgress * 100).toStringAsFixed(1)}%'
//                               : 'Processing complete, updating map...',
//                           style: const TextStyle(color: Colors.white, fontSize: 18),
//                         )
//                       ]),
//                     ))),
//           Positioned(
//               top: 10,
//               left: 12,
//               right: 12,
//               child: Column(children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null) _getRoute(_source!, _destination!);
//                 }),
//               ])),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.my_location),
//         onPressed: () {
//           setState(() => _followUser = true);
//           if (_userLocation != null) _mapController.move(_userLocation!, 16);
//         },
//       ),
//     );
//   }

//   void _showUploadDialog(Map<String, dynamic> road) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text("Street: ${road['name']}"),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               pickAndUploadMedia(
//                 location: road['points'].first,
//                 osmWayId: road['osm_id'],
//                 streetName: road['name'],
//               );
//             },
//             child: const Text("Upload Video"),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // atharwa
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_client_sse/constants/sse_request_type_enum.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_client_sse/flutter_client_sse.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({Key? key}) : super(key: key);
//   @override
//   _MapScreenState createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//   bool _followUser = true;
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;
//
//   final String _orsKey = "YOUR_OPENROUTESERVICE_KEY_HERE";
//
//   String _selectedMapType = "Default";
//
//   // SSE-related variables
//   bool _isProcessingVideo = false;
//   double _uploadProgress = 0;
//   String _processingStatus = '';
//   StreamSubscription<SSEModel>? _sseSubscription;
//   String? _currentTaskId;
//
//   final Map<String, String> _mapTypes = {
//     "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//     "Satellite": "https://{s}.google.com/vt/lyrs=s&x={x}&y={y}&z={z}",
//     "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
//   };
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _initLocationAndSearch();
//   }
//
//   @override
//   void dispose() {
//     _sseSubscription?.cancel(); // Cancel SSE subscription
//     super.dispose();
//   }
//
//   Future<void> _initLocationAndSearch() async {
//     await _getUserLocationLive();
//     await _loadSearchHistory();
//   }
//
//   Future<void> _getUserLocationLive() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return;
//     }
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied ||
//         permission == LocationPermission.deniedForever) {
//       permission = await Geolocator.requestPermission();
//       if (permission != LocationPermission.always &&
//           permission != LocationPermission.whileInUse) {
//         return;
//       }
//     }
//     Geolocator.getPositionStream(
//       locationSettings: LocationSettings(
//         accuracy: LocationAccuracy.bestForNavigation,
//         distanceFilter: 2,
//       ),
//     ).listen((Position position) {
//       setState(() {
//         _userLocation = LatLng(position.latitude, position.longitude);
//         if (_followUser)
//           _mapController.move(_userLocation!, _mapController.zoom);
//       });
//     });
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }
//
//   Future<void> _addToHistory(String term) async {
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) {
//         _searchHistory = _searchHistory.sublist(0, 5);
//       }
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(
//             double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }
//
//   Future<void> _getRoute(LatLng from, LatLng to,
//       {bool avoidHazards = false}) async {
//     String url =
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$_orsKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';
//     if (avoidHazards) {
//       final polygons = _buildAvoidPolygons();
//       url += "&avoid_polygons=${Uri.encodeComponent(jsonEncode(polygons))}";
//     }
//     final res = await http.get(Uri.parse(url));
//     if (res.statusCode == 200) {
//       final data = jsonDecode(res.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       setState(() {
//         _routePoints = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//       });
//     }
//   }
//
//   Map<String, dynamic> _buildAvoidPolygons() {
//     final buffers = _roads.where((r) => r['severity'] == 'high').map((road) {
//       final p1 = road['points'][0];
//       final p2 = road['points'][1];
//       return {
//         "type": "Polygon",
//         "coordinates": [
//           [
//             [p1.longitude - 0.0005, p1.latitude - 0.0005],
//             [p1.longitude + 0.0005, p1.latitude - 0.0005],
//             [p2.longitude + 0.0005, p2.latitude + 0.0005],
//             [p2.longitude - 0.0005, p2.latitude + 0.0005],
//             [p1.longitude - 0.0005, p1.latitude - 0.0005],
//           ]
//         ]
//       };
//     }).toList();
//     return {
//       "type": "FeatureCollection",
//       "features":
//           buffers.map((b) => {"type": "Feature", "geometry": b}).toList(),
//     };
//   }
//
//   bool _isNearSegment(LatLng p, List<LatLng> segment) {
//     final distance = const Distance();
//     return distance(p, segment[0]) < 50 || distance(p, segment[1]) < 50;
//   }
//
//   Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
//     final overpassQuery = """
//     [out:json];
//     way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});
//     out geom;
//   """;
//
//     final url = Uri.parse("https://overpass-api.de/api/interpreter");
//     final response = await http.post(url, body: {"data": overpassQuery});
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       List<Map<String, dynamic>> roads = [];
//
//       for (var element in data["elements"]) {
//         if (element["type"] == "way" && element["geometry"] != null) {
//           List<LatLng> points = element["geometry"]
//               .map<LatLng>((g) => LatLng(g["lat"], g["lon"]))
//               .toList();
//           roads.add({
//             "osm_id": element["id"],
//             "name": element["tags"]?["name"] ?? "Unnamed Road",
//             "points": points,
//             "severity": "low",
//             "details": {},
//             "potholecount": 0
//           });
//         }
//       }
//       return roads;
//     } else {
//       throw Exception("Failed to fetch roads");
//     }
//   }
//
//   bool _isPointNearPolyline(
//       LatLng point, List<LatLng> polyline, double thresholdMeters) {
//     final Distance distance = const Distance();
//     for (int i = 0; i < polyline.length - 1; i++) {
//       double dist = _distancePointToSegment(
//           point, polyline[i], polyline[i + 1], distance);
//       if (dist < thresholdMeters) return true;
//     }
//     return false;
//   }
//
//   double _distancePointToSegment(
//       LatLng p, LatLng v, LatLng w, Distance distance) {
//     double l2 = distance(v, w) * distance(v, w);
//     if (l2 == 0.0) return distance(p, v);
//     double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
//             (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
//         l2;
//     t = t.clamp(0.0, 1.0);
//     LatLng projection = LatLng(v.latitude + t * (w.latitude - v.latitude),
//         v.longitude + t * (w.longitude - v.longitude));
//     return distance(p, projection);
//   }
//
//   // // Media picker with record and upload & backend progress tracking
//   // Future<void> pickAndUploadMedia({
//   //   required LatLng location,
//   //   required int osmWayId,
//   //   required String streetName,
//   // }) async {
//   //   final picker = ImagePicker();
//
//   //   String? choice = await showModalBottomSheet<String>(
//   //     context: context,
//   //     builder: (context) {
//   //       return SafeArea(
//   //           child: Column(
//   //         mainAxisSize: MainAxisSize.min,
//   //         children: [
//   //           ListTile(
//   //             leading: const Icon(Icons.camera_alt),
//   //             title: const Text('Take Photo'),
//   //             onTap: () => Navigator.pop(context, 'camera_photo'),
//   //           ),
//   //           ListTile(
//   //             leading: const Icon(Icons.videocam),
//   //             title: const Text('Record Video'),
//   //             onTap: () => Navigator.pop(context, 'camera_video'),
//   //           ),
//   //           ListTile(
//   //             leading: const Icon(Icons.photo_library),
//   //             title: const Text('Choose Photo from Gallery'),
//   //             onTap: () => Navigator.pop(context, 'gallery_photo'),
//   //           ),
//   //           ListTile(
//   //             leading: const Icon(Icons.video_library),
//   //             title: const Text('Choose Video from Gallery'),
//   //             onTap: () => Navigator.pop(context, 'gallery_video'),
//   //           ),
//   //         ],
//   //       ));
//   //     },
//   //   );
//
//   //   if (choice == null) return;
//
//   //   XFile? file;
//   //   try {
//   //     if (choice == 'camera_photo')
//   //       file = await picker.pickImage(source: ImageSource.camera);
//   //     else if (choice == 'gallery_photo')
//   //       file = await picker.pickImage(source: ImageSource.gallery);
//   //     else if (choice == 'camera_video')
//   //       file = await picker.pickVideo(source: ImageSource.camera);
//   //     else if (choice == 'gallery_video')
//   //       file = await picker.pickVideo(source: ImageSource.gallery);
//   //   } catch (e) {
//   //     ScaffoldMessenger.of(context)
//   //         .showSnackBar(SnackBar(content: Text('Error picking media: $e')));
//   //     return;
//   //   }
//
//   //   if (file == null) return;
//
//   //   setState(() {
//   //     _isProcessingVideo = true;
//   //     _uploadProgress = 0;
//   //   });
//
//   //   try {
//   //     final uri =
//   //         Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//   //     final req = http.MultipartRequest('POST', uri);
//   //     req.files.add(await http.MultipartFile.fromPath('file', file.path));
//   //     req.fields['osm_way_id'] = osmWayId.toString();
//   //     req.fields['street_name'] = streetName;
//   //     req.fields['latitude'] = location.latitude.toString();
//   //     req.fields['longitude'] = location.longitude.toString();
//   //     req.fields['survey_date'] = DateTime.now().toIso8601String();
//
//   //     final streamedResponse = await req.send();
//   //     final response = await http.Response.fromStream(streamedResponse);
//
//   //     if (response.statusCode == 200) {
//   //       final data = jsonDecode(response.body);
//   //       final String? taskId = data['task_id'];
//   //       if (taskId != null) {
//   //         _pollVideoProcessingProgress(taskId);
//   //       } else {
//   //         setState(() => _isProcessingVideo = false);
//   //         ScaffoldMessenger.of(context).showSnackBar(
//   //           const SnackBar(
//   //               content: Text('Upload complete but no processing task found')),
//   //         );
//   //       }
//   //     } else {
//   //       setState(() => _isProcessingVideo = false);
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(
//   //             content: Text('Upload failed with code ${response.statusCode}')),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     setState(() => _isProcessingVideo = false);
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text('Upload error: $e')),
//   //     );
//   //   }
//   // }
// // UPDATED: SSE-based media picker and upload
//   Future<void> pickAndUploadMedia({
//     required LatLng location,
//     required int osmWayId,
//     required String streetName,
//   }) async {
//     final picker = ImagePicker();
//
//     String? choice = await showModalBottomSheet<String>(
//       context: context,
//       builder: (context) {
//         return SafeArea(
//             child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: const Icon(Icons.camera_alt),
//               title: const Text('Take Photo'),
//               onTap: () => Navigator.pop(context, 'camera_photo'),
//             ),
//             ListTile(
//               leading: const Icon(Icons.videocam),
//               title: const Text('Record Video'),
//               onTap: () => Navigator.pop(context, 'camera_video'),
//             ),
//             ListTile(
//               leading: const Icon(Icons.photo_library),
//               title: const Text('Choose Photo from Gallery'),
//               onTap: () => Navigator.pop(context, 'gallery_photo'),
//             ),
//             ListTile(
//               leading: const Icon(Icons.video_library),
//               title: const Text('Choose Video from Gallery'),
//               onTap: () => Navigator.pop(context, 'gallery_video'),
//             ),
//           ],
//         ));
//       },
//     );
//
//     if (choice == null) return;
//
//     XFile? file;
//     try {
//       if (choice == 'camera_photo')
//         file = await picker.pickImage(source: ImageSource.camera);
//       else if (choice == 'gallery_photo')
//         file = await picker.pickImage(source: ImageSource.gallery);
//       else if (choice == 'camera_video')
//         file = await picker.pickVideo(source: ImageSource.camera);
//       else if (choice == 'gallery_video')
//         file = await picker.pickVideo(source: ImageSource.gallery);
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Error picking media: $e')));
//       return;
//     }
//
//     if (file == null) return;
//
//     // Start upload and SSE streaming
//     await _uploadVideoWithSSE(
//       file: file,
//       location: location,
//       osmWayId: osmWayId,
//       streetName: streetName,
//     );
//   }
//
// // NEW: Upload video and start SSE streaming
//   Future<void> _uploadVideoWithSSE({
//     required XFile file,
//     required LatLng location,
//     required int osmWayId,
//     required String streetName,
//   }) async {
//     setState(() {
//       _isProcessingVideo = true;
//       _uploadProgress = 0;
//       _processingStatus = 'Uploading video...';
//     });
//
//     try {
//       // Upload video to get task ID
//       final uri =
//           Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//       final req = http.MultipartRequest('POST', uri);
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['osm_way_id'] = osmWayId.toString();
//       req.fields['street_name'] = streetName;
//       req.fields['latitude'] = location.latitude.toString();
//       req.fields['longitude'] = location.longitude.toString();
//       req.fields['survey_date'] = DateTime.now().toIso8601String();
//
//       final streamedResponse = await req.send();
//       final response = await http.Response.fromStream(streamedResponse);
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String? taskId = data['task_id'];
//
//         if (taskId != null) {
//           setState(() {
//             _currentTaskId = taskId;
//             _processingStatus = 'Upload complete, starting processing...';
//           });
//
//           // Start SSE streaming for real-time updates
//           _startSSEStreaming(taskId);
//         } else {
//           _handleProcessingError(
//               'Upload complete but no processing task found');
//         }
//       } else {
//         _handleProcessingError(
//             'Upload failed with code ${response.statusCode}');
//       }
//     } catch (e) {
//       _handleProcessingError('Upload error: $e');
//     }
//   } // NEW: Start SSE streaming for real-time progress updates
//
//   void _startSSEStreaming(String taskId) {
//     try {
//       final sseUrl =
//           'https://pothole-detection-zj7l.onrender.com/stream-status/$taskId';
//
//       setState(() {
//         _processingStatus = 'Connecting to real-time updates...';
//       });
//
//       // Cancel any existing SSE subscription
//       _sseSubscription?.cancel();
//
//       // Subscribe to SSE stream
//       _sseSubscription = SSEClient.subscribeToSSE(
//         method: SSERequestType.GET,
//         url: sseUrl,
//         header: {
//           'Accept': 'text/event-stream',
//           'Cache-Control': 'no-cache',
//           'Connection': 'keep-alive',
//         },
//       ).listen(
//         (SSEModel event) {
//           _handleSSEEvent(event);
//         },
//         onError: (error) {
//           print('SSE Error: $error');
//           _handleProcessingError('Real-time connection error: $error');
//         },
//         onDone: () {
//           print('SSE stream completed');
//         },
//       );
//     } catch (e) {
//       _handleProcessingError('Failed to connect to real-time updates: $e');
//     }
//   } // NEW: Handle incoming SSE events
//
//   void _handleSSEEvent(SSEModel event) {
//     if (event.data != null && event.data!.isNotEmpty) {
//       try {
//         final statusData = jsonDecode(event.data!);
//
//         setState(() {
//           final status = statusData['status'] ?? '';
//           final progress = statusData['progress'] ?? 0;
//           final message = statusData['message'] ?? '';
//
//           _uploadProgress = progress / 100.0;
//           _processingStatus = message.isNotEmpty ? message : status;
//
//           // Handle completion
//           if (status == 'completed') {
//             _handleProcessingComplete(statusData);
//           } else if (status == 'error') {
//             _handleProcessingError(statusData['error'] ?? 'Processing failed');
//           }
//         });
//
//         // Auto-close SSE connection when processing is done
//         if (statusData['status'] == 'completed' ||
//             statusData['status'] == 'error') {
//           _sseSubscription?.cancel();
//           _sseSubscription = null;
//         }
//       } catch (e) {
//         print('Error parsing SSE data: $e');
//       }
//     }
//   } // NEW: Handle processing completion
//
//   void _handleProcessingComplete(Map<String, dynamic> statusData) {
//     setState(() {
//       _isProcessingVideo = false;
//       _uploadProgress = 1.0;
//       _processingStatus = 'Processing completed successfully!';
//     });
//
//     // Update road data with results
//     final result = statusData['result'];
//     if (result != null && result['osm_way_id'] != null) {
//       final int osmWayId = result['osm_way_id'];
//       final int potholeCount = result['pothole_count'] ?? 0;
//       final Map<String, dynamic> severity = result['severity'] ?? {};
//
//       setState(() {
//         for (final road in _roads) {
//           if (road['osm_id'] == osmWayId) {
//             road['potholecount'] = potholeCount;
//
//             // Determine severity based on pothole count and severity distribution
//             final highCount = severity['high'] ?? 0;
//             final mediumCount = severity['medium'] ?? 0;
//             final lowCount = severity['low'] ?? 0;
//
//             if (highCount > 0 || potholeCount > 5) {
//               road['severity'] = 'high';
//             } else if (mediumCount > 0 || potholeCount > 2) {
//               road['severity'] = 'moderate';
//             } else if (potholeCount > 0) {
//               road['severity'] = 'low';
//             }
//
//             road['details'] = {
//               'total_potholes': potholeCount,
//               'severity_breakdown': severity,
//               'processing_stats': result['processing_stats'] ?? {},
//             };
//             break;
//           }
//         }
//       });
//
//       // Show detailed results
//       _showProcessingResults(result);
//     }
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Video processed successfully and map updated!'),
//         backgroundColor: Colors.green,
//       ),
//     );
//   } // NEW: Handle processing errors
//
//   void _handleProcessingError(String error) {
//     setState(() {
//       _isProcessingVideo = false;
//       _processingStatus = 'Error: $error';
//     });
//
//     _sseSubscription?.cancel();
//     _sseSubscription = null;
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Processing failed: $error'),
//         backgroundColor: Colors.red,
//       ),
//     );
//   } // NEW: Show detailed processing results
//
//   void _showProcessingResults(Map<String, dynamic> result) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Processing Results'),
//         content: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text('Street: ${result['street_name'] ?? 'Unknown'}'),
//               const SizedBox(height: 8),
//               Text('Total Potholes: ${result['pothole_count'] ?? 0}',
//                   style: const TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               const Text('Severity Breakdown:',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               if (result['severity'] != null) ...[
//                 Text('  • High: ${result['severity']['high'] ?? 0}'),
//                 Text('  • Medium: ${result['severity']['medium'] ?? 0}'),
//                 Text('  • Low: ${result['severity']['low'] ?? 0}'),
//               ],
//               const SizedBox(height: 8),
//               if (result['processing_stats'] != null) ...[
//                 const Text('Processing Stats:',
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text(
//                     '  • Frames Processed: ${result['processing_stats']['frames_processed'] ?? 0}'),
//                 Text(
//                     '  • Total Frames: ${result['processing_stats']['total_frames'] ?? 0}'),
//               ],
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _pollVideoProcessingProgress(String taskId) {
//     const pollingInterval = Duration(seconds: 1);
//
//     Timer.periodic(pollingInterval, (timer) async {
//       try {
//         final statusResponse = await http.get(Uri.parse(
//             'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
//         if (statusResponse.statusCode == 200) {
//           final statusData = jsonDecode(statusResponse.body);
//           final String status = statusData['status'];
//           final int progress = statusData['progress'] ?? 0;
//
//           setState(() {
//             _uploadProgress = progress / 100;
//           });
//
//           if (status == 'completed' || status == 'error') {
//             timer.cancel();
//             setState(() => _isProcessingVideo = false);
//
//             if (status == 'completed') {
//               final result = statusData['result'];
//               if (result != null && result['osm_way_id'] != null) {
//                 final int osmWayId = result['osm_way_id'];
//                 setState(() {
//                   for (final road in _roads) {
//                     if (road['osm_id'] == osmWayId) {
//                       road['potholecount'] = result['pothole_count'] ?? 0;
//                       road['severity'] = result['severity'] ?? 'low';
//                       break;
//                     }
//                   }
//                 });
//               }
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                     content: Text('Video processed and map updated')),
//               );
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processing failed')),
//               );
//             }
//           }
//         } else {
//           timer.cancel();
//           setState(() => _isProcessingVideo = false);
//         }
//       } catch (e) {
//         timer.cancel();
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error checking processing status: $e')),
//         );
//       }
//     });
//   }
//
//   Widget _buildSearchField(TextEditingController controller, String hint,
//       Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory
//             .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
//             .toList(),
//         itemBuilder: (context, suggestion) => ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) {
//             onSelected(pos);
//           }
//         },
//         builder: (context, textEditingController, focusNode) {
//           return TextField(
//             controller: textEditingController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border:
//                   OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // @override
//   // Widget build(BuildContext context) {
//   //   final tileUrl = _mapTypes[_selectedMapType] ?? _mapTypes.values.first;
//
//   //   return Scaffold(
//   //     appBar: AppBar(
//   //       title: const Text('Smart Pothole Map'),
//   //       backgroundColor: Colors.deepOrange,
//   //       centerTitle: true,
//   //       actions: [
//   //         Padding(
//   //           padding: const EdgeInsets.all(8.0),
//   //           child: DropdownButton<String>(
//   //             value: _selectedMapType,
//   //             dropdownColor: Colors.deepOrangeAccent,
//   //             iconEnabledColor: Colors.white,
//   //             underline: Container(),
//   //             items: _mapTypes.keys
//   //                 .map((type) => DropdownMenuItem(
//   //                       value: type,
//   //                       child: Text(type,
//   //                           style: const TextStyle(color: Colors.white)),
//   //                     ))
//   //                 .toList(),
//   //             onChanged: (val) {
//   //               if (val != null) {
//   //                 setState(() => _selectedMapType = val);
//   //               }
//   //             },
//   //           ),
//   //         )
//   //       ],
//   //     ),
//   //     body: Stack(
//   //       children: [
//   //         FlutterMap(
//   //           mapController: _mapController,
//   //           options: MapOptions(
//   //               center: _userLocation ?? LatLng(18.51553, 73.85827),
//   //               zoom: 16,
//   //               maxZoom: 18.0,
//   //               onMapEvent: (e) async {
//   //                 if (e is MapEventMoveEnd) {
//   //                   final bounds = _mapController.camera.visibleBounds;
//   //                   if (bounds != null) {
//   //                     final roads = await fetchRoads(bounds);
//   //                     setState(() => _roads = roads);
//   //                   }
//   //                 }
//   //               },
//   //               onTap: (tapPos, tapLatLng) {
//   //                 for (int i = 0; i < _roads.length; i++) {
//   //                   if (_isPointNearPolyline(
//   //                       tapLatLng, _roads[i]["points"], 20)) {
//   //                     setState(() => _selectedRoadIndex = i);
//   //                     _showUploadDialog(_roads[i]);
//   //                     break;
//   //                   }
//   //                 }
//   //               }),
//   //           children: [
//   //             TileLayer(
//   //                 urlTemplate: tileUrl,
//   //                 userAgentPackageName: 'com.example.potholeapp'),
//   //             if (_userLocation != null)
//   //               MarkerLayer(markers: [
//   //                 Marker(
//   //                   point: _userLocation!,
//   //                   width: 40,
//   //                   height: 40,
//   //                   child: const Icon(Icons.my_location,
//   //                       color: Colors.blue, size: 36),
//   //                 )
//   //               ]),
//   //             if (_routePoints.isNotEmpty)
//   //               PolylineLayer(polylines: [
//   //                 Polyline(
//   //                     points: _routePoints, strokeWidth: 4, color: Colors.blue)
//   //               ]),
//   //             PolylineLayer(
//   //                 polylines: _roads
//   //                     .map((road) => Polyline(
//   //                         points: List<LatLng>.from(road['points']),
//   //                         strokeWidth: _selectedRoadIndex != null &&
//   //                                 _roads.indexOf(road) == _selectedRoadIndex
//   //                             ? 8
//   //                             : 6,
//   //                         color: road['severity'] == 'high'
//   //                             ? Colors.red
//   //                             : road['severity'] == 'moderate'
//   //                                 ? Colors.orange
//   //                                 : road['severity'] == 'low'
//   //                                     ? Colors.yellow
//   //                                     : Colors.green))
//   //                     .toList()),
//   //           ],
//   //         ),
//   //         if (_isProcessingVideo)
//   //           Positioned.fill(
//   //               child: Container(
//   //                   color: Colors.black54,
//   //                   child: Center(
//   //                     child: Column(mainAxisSize: MainAxisSize.min, children: [
//   //                       CircularProgressIndicator(value: _uploadProgress),
//   //                       const SizedBox(height: 20),
//   //                       Text(
//   //                         _uploadProgress < 1.0
//   //                             ? 'Uploading and processing video... ${(_uploadProgress * 100).toStringAsFixed(1)}%'
//   //                             : 'Processing complete, updating map...',
//   //                         style: const TextStyle(
//   //                             color: Colors.white, fontSize: 18),
//   //                       )
//   //                     ]),
//   //                   ))),
//   //         Positioned(
//   //             top: 10,
//   //             left: 12,
//   //             right: 12,
//   //             child: Column(children: [
//   //               _buildSearchField(_sourceController, 'Enter source location',
//   //                   (pos) {
//   //                 setState(() => _source = pos);
//   //                 if (_source != null && _destination != null)
//   //                   _getRoute(_source!, _destination!);
//   //               }),
//   //               const SizedBox(height: 8),
//   //               _buildSearchField(_destinationController, 'Enter destination',
//   //                   (pos) {
//   //                 setState(() => _destination = pos);
//   //                 if (_source != null && _destination != null)
//   //                   _getRoute(_source!, _destination!);
//   //               }),
//   //             ])),
//   //       ],
//   //     ),
//   //     floatingActionButton: FloatingActionButton(
//   //       child: const Icon(Icons.my_location),
//   //       onPressed: () {
//   //         setState(() => _followUser = true);
//   //         if (_userLocation != null) _mapController.move(_userLocation!, 16);
//   //       },
//   //     ),
//   //   );
//   // }@override
//   Widget build(BuildContext context) {
//     final tileUrl = _mapTypes[_selectedMapType] ?? _mapTypes.values.first;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Pothole Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: DropdownButton<String>(
//               value: _selectedMapType,
//               dropdownColor: Colors.deepOrangeAccent,
//               iconEnabledColor: Colors.white,
//               underline: Container(),
//               items: _mapTypes.keys
//                   .map((type) => DropdownMenuItem(
//                         value: type,
//                         child: Text(type,
//                             style: const TextStyle(color: Colors.white)),
//                       ))
//                   .toList(),
//               onChanged: (val) {
//                 if (val != null) {
//                   setState(() => _selectedMapType = val);
//                 }
//               },
//             ),
//           )
//         ],
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//                 center: _userLocation ?? LatLng(18.51553, 73.85827),
//                 zoom: 16,
//                 maxZoom: 18.0,
//                 onMapEvent: (e) async {
//                   if (e is MapEventMoveEnd) {
//                     final bounds = _mapController.camera.visibleBounds;
//                     if (bounds != null) {
//                       final roads = await fetchRoads(bounds);
//                       setState(() => _roads = roads);
//                     }
//                   }
//                 },
//                 onTap: (tapPos, tapLatLng) {
//                   for (int i = 0; i < _roads.length; i++) {
//                     if (_isPointNearPolyline(
//                         tapLatLng, _roads[i]["points"], 20)) {
//                       setState(() => _selectedRoadIndex = i);
//                       _showUploadDialog(_roads[i]);
//                       break;
//                     }
//                   }
//                 }),
//             children: [
//               TileLayer(
//                   urlTemplate: tileUrl,
//                   userAgentPackageName: 'com.example.potholeapp'),
//               if (_userLocation != null)
//                 MarkerLayer(markers: [
//                   Marker(
//                     point: _userLocation!,
//                     width: 40,
//                     height: 40,
//                     child: const Icon(Icons.my_location,
//                         color: Colors.blue, size: 36),
//                   )
//                 ]),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(polylines: [
//                   Polyline(
//                       points: _routePoints, strokeWidth: 4, color: Colors.blue)
//                 ]),
//               PolylineLayer(
//                   polylines: _roads
//                       .map((road) => Polyline(
//                           points: List<LatLng>.from(road['points']),
//                           strokeWidth: _selectedRoadIndex != null &&
//                                   _roads.indexOf(road) == _selectedRoadIndex
//                               ? 8
//                               : 6,
//                           color: road['severity'] == 'high'
//                               ? Colors.red
//                               : road['severity'] == 'moderate'
//                                   ? Colors.orange
//                                   : road['severity'] == 'low'
//                                       ? Colors.yellow
//                                       : Colors.green))
//                       .toList()),
//             ],
//           ),
//
//           // UPDATED: Enhanced processing overlay with real-time updates
//           if (_isProcessingVideo)
//             Positioned.fill(
//                 child: Container(
//                     color: Colors.black54,
//                     child: Center(
//                       child: Card(
//                         margin: const EdgeInsets.all(20),
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               CircularProgressIndicator(
//                                 value: _uploadProgress,
//                                 strokeWidth: 6,
//                               ),
//                               const SizedBox(height: 20),
//                               Text(
//                                 '${(_uploadProgress * 100).toStringAsFixed(1)}%',
//                                 style: const TextStyle(
//                                   fontSize: 24,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               Text(
//                                 _processingStatus,
//                                 style: const TextStyle(fontSize: 16),
//                                 textAlign: TextAlign.center,
//                               ),
//                               const SizedBox(height: 20),
//                               if (_currentTaskId != null)
//                                 Text(
//                                   'Task ID: $_currentTaskId',
//                                   style: const TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               const SizedBox(height: 10),
//                               TextButton(
//                                 onPressed: () {
//                                   _sseSubscription?.cancel();
//                                   setState(() {
//                                     _isProcessingVideo = false;
//                                     _processingStatus = '';
//                                   });
//                                 },
//                                 child: const Text('Cancel'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ))),
//
//           Positioned(
//               top: 10,
//               left: 12,
//               right: 12,
//               child: Column(children: [
//                 _buildSearchField(_sourceController, 'Enter source location',
//                     (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null)
//                     _getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination',
//                     (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null)
//                     _getRoute(_source!, _destination!);
//                 }),
//               ])),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: const Icon(Icons.my_location),
//         onPressed: () {
//           setState(() => _followUser = true);
//           if (_userLocation != null) _mapController.move(_userLocation!, 16);
//         },
//       ),
//     );
//   }
//
//   // void _showUploadDialog(Map<String, dynamic> road) {
//   //   showDialog(
//   //     context: context,
//   //     builder: (_) => AlertDialog(
//   //       title: Text("Street: ${road['name']}"),
//   //       actions: [
//   //         TextButton(
//   //           onPressed: () {
//   //             Navigator.pop(context);
//   //             pickAndUploadMedia(
//   //               location: road['points'].first,
//   //               osmWayId: road['osm_id'],
//   //               streetName: road['name'],
//   //             );
//   //           },
//   //           child: const Text("Upload Video"),
//   //         ),
//   //         TextButton(
//   //           onPressed: () => Navigator.pop(context),
//   //           child: const Text("Cancel"),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
//   void _showUploadDialog(Map<String, dynamic> road) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text("Street: ${road['name']}"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (road['potholecount'] > 0) ...[
//               Text('Current Potholes: ${road['potholecount']}'),
//               Text('Severity: ${road['severity']}'),
//               const SizedBox(height: 10),
//             ],
//             const Text('Upload a video to detect potholes on this road.'),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               pickAndUploadMedia(
//                 location: road['points'].first,
//                 osmWayId: road['osm_id'],
//                 streetName: road['name'],
//               );
//             },
//             child: const Text("Upload Video"),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
// //tanishk pro v3: not showing the pothole on map
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({Key? key}) : super(key: key);
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//   bool _followUser = true;
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;
//
//   final String _orsKey = "YOUR_OPENROUTESERVICE_KEY_HERE";
//   String _selectedMapType = "Default";
//
//   bool _isProcessingVideo = false;
//   double _uploadProgress = 0;
//   String _processingStatus = '';
//   String? _currentTaskId;
//
//   final Map<String, String> _mapTypes = {
//     "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//     "Satellite": "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
//     "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
//   };
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _initLocationAndSearch();
//   }
//   Future<void> getRoute(LatLng from, LatLng to) async {
//     // Replace this string with your real OpenRouteService API key:
//     final String apiKey = _orsKey; // already in your class
//
//     final url =
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';
//
//     final response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       setState(() {
//         _routePoints = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Could not fetch route!')),
//       );
//     }
//   }
//
//
//   Future<void> _initLocationAndSearch() async {
//     await _getUserLocationLive();
//     await _loadSearchHistory();
//   }
//
//   Future<void> _getUserLocationLive() async {
//     await Geolocator.requestPermission();
//     Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(
//         accuracy: LocationAccuracy.bestForNavigation,
//         distanceFilter: 2,
//       ),
//     ).listen((Position position) {
//       setState(() {
//         _userLocation = LatLng(position.latitude, position.longitude);
//         if (_followUser) {
//           _mapController.move(_userLocation!, _mapController.zoom);
//         }
//       });
//     });
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }
//
//   Future<void> _addToHistory(String term) async {
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) {
//         _searchHistory = _searchHistory.sublist(0, 5);
//       }
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }
//
//   // Add/refresh roads for current map bounds
//   Future<void> _refreshRoads() async {
//     final bounds = _mapController.camera.visibleBounds;
//     if (bounds != null) {
//       final roads = await fetchRoads(bounds);
//       setState(() => _roads = roads);
//     }
//   }
//
//   Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
//     final overpassQuery = """
//     [out:json];
//     way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});
//     out geom;
//     """;
//     final url = Uri.parse("https://overpass-api.de/api/interpreter");
//     final response = await http.post(url, body: {"data": overpassQuery});
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       List<Map<String, dynamic>> roads = [];
//       for (var element in data["elements"]) {
//         if (element["type"] == "way" && element["geometry"] != null) {
//           List<LatLng> points = element["geometry"]
//               .map<LatLng>((g) => LatLng(g["lat"], g["lon"]))
//               .toList();
//           roads.add({
//             "osm_id": element["id"],
//             "name": element["tags"]?["name"] ?? "Unnamed Road",
//             "points": points,
//             "severity": "low",
//             "details": {},
//             "potholecount": 0
//           });
//         }
//       }
//       return roads;
//     } else {
//       throw Exception("Failed to fetch roads");
//     }
//   }
//
//   bool _isPointNearPolyline(LatLng point, List<LatLng> polyline, double thresholdMeters) {
//     final Distance distance = const Distance();
//     for (int i = 0; i < polyline.length - 1; i++) {
//       double dist = _distancePointToSegment(point, polyline[i], polyline[i + 1], distance);
//       if (dist < thresholdMeters) return true;
//     }
//     return false;
//   }
//
//   double _distancePointToSegment(LatLng p, LatLng v, LatLng w, Distance distance) {
//     double l2 = distance(v, w) * distance(v, w);
//     if (l2 == 0.0) return distance(p, v);
//     double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
//         (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
//         l2;
//     t = t.clamp(0.0, 1.0);
//     LatLng projection = LatLng(
//         v.latitude + t * (w.latitude - v.latitude),
//         v.longitude + t * (w.longitude - v.longitude));
//     return distance(p, projection);
//   }
//
//   Future<void> pickAndUploadMedia({
//     required LatLng location,
//     required int osmWayId,
//     required String streetName,
//   }) async {
//     final picker = ImagePicker();
//     String? choice = await showModalBottomSheet<String>(
//       context: context,
//       builder: (context) {
//         return SafeArea(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ListTile(
//                     leading: const Icon(Icons.camera_alt),
//                     title: const Text('Take Photo'),
//                     onTap: () => Navigator.pop(context, 'camera_photo')),
//                 ListTile(
//                     leading: const Icon(Icons.videocam),
//                     title: const Text('Record Video'),
//                     onTap: () => Navigator.pop(context, 'camera_video')),
//                 ListTile(
//                     leading: const Icon(Icons.photo_library),
//                     title: const Text('Choose Photo from Gallery'),
//                     onTap: () => Navigator.pop(context, 'gallery_photo')),
//                 ListTile(
//                     leading: const Icon(Icons.video_library),
//                     title: const Text('Choose Video from Gallery'),
//                     onTap: () => Navigator.pop(context, 'gallery_video')),
//               ],
//             ));
//       },
//     );
//
//     if (choice == null) return;
//
//     XFile? file;
//     try {
//       if (choice == 'camera_photo')
//         file = await picker.pickImage(source: ImageSource.camera);
//       else if (choice == 'gallery_photo')
//         file = await picker.pickImage(source: ImageSource.gallery);
//       else if (choice == 'camera_video')
//         file = await picker.pickVideo(source: ImageSource.camera);
//       else if (choice == 'gallery_video')
//         file = await picker.pickVideo(source: ImageSource.gallery);
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Error picking media: $e')));
//       return;
//     }
//     if (file == null) return;
//
//     setState(() {
//       _isProcessingVideo = true;
//       _uploadProgress = 0;
//       _processingStatus = "Uploading...";
//     });
//
//     try {
//       final uri = Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//       final req = http.MultipartRequest('POST', uri);
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['osm_way_id'] = osmWayId.toString();
//       req.fields['street_name'] = streetName;
//       req.fields['latitude'] = location.latitude.toString();
//       req.fields['longitude'] = location.longitude.toString();
//       req.fields['survey_date'] = DateTime.now().toIso8601String();
//
//       final streamedResponse = await req.send();
//       final response = await http.Response.fromStream(streamedResponse);
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String? taskId = data['task_id'];
//         if (taskId != null) {
//           _pollProcessingStatus(taskId);
//         } else {
//           setState(() => _isProcessingVideo = false);
//           ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Upload complete but no processing task found')));
//         }
//       } else {
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Upload failed with code ${response.statusCode}')));
//       }
//     } catch (e) {
//       setState(() => _isProcessingVideo = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Upload error: $e')));
//     }
//   }
//
//   void _pollProcessingStatus(String taskId) {
//     const pollingInterval = Duration(seconds: 1);
//
//     Timer.periodic(pollingInterval, (timer) async {
//       try {
//         final statusResponse = await http.get(Uri.parse(
//             'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
//         if (statusResponse.statusCode == 200) {
//           final statusData = jsonDecode(statusResponse.body);
//           final String status = statusData['status'];
//           final int progress = statusData['progress'] ?? 0;
//
//           setState(() {
//             _uploadProgress = progress / 100;
//             _processingStatus = status;
//           });
//
//           if (status == 'completed' || status == 'error') {
//             timer.cancel();
//             setState(() => _isProcessingVideo = false);
//
//             if (status == 'completed') {
//               final result = statusData['result'];
//               if (result != null && result['osm_way_id'] != null) {
//                 final int osmWayId = result['osm_way_id'];
//                 setState(() {
//                   for (var road in _roads) {
//                     if (road['osm_id'] == osmWayId) {
//                       road['potholecount'] = result['pothole_count'] ?? 0;
//                       // Custom severity logic
//                       final severity = result['severity'] ?? {};
//                       if ((severity['high'] ?? 0) > 0 ||
//                           (result['pothole_count'] ?? 0) > 5) {
//                         road['severity'] = "high";
//                       } else if ((severity['medium'] ?? 0) > 0 ||
//                           (result['pothole_count'] ?? 0) > 2) {
//                         road['severity'] = "moderate";
//                       } else if ((result['pothole_count'] ?? 0) > 0) {
//                         road['severity'] = "low";
//                       }
//                       road['details'] = {
//                         'breakdown': severity,
//                         'analytics': result['processing_stats'] ?? {},
//                       };
//                       break;
//                     }
//                   }
//                 });
//                 _showProcessingResults(result);
//               }
//               _refreshRoads();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                     content: Text('Video processed and map updated!'),
//                     backgroundColor: Colors.green),
//               );
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processing failed')),
//               );
//             }
//           }
//         } else {
//           timer.cancel();
//           setState(() => _isProcessingVideo = false);
//         }
//       } catch (e) {
//         timer.cancel();
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context)
//             .showSnackBar(SnackBar(content: Text('Status poll error: $e')));
//       }
//     });
//   }
//
//   void _showProcessingResults(Map<String, dynamic> result) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Detection Results'),
//         content: SingleChildScrollView(
//           child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text('Street: ${result['street_name'] ?? 'Unknown'}'),
//                 const SizedBox(height: 8),
//                 Text('Total Potholes: ${result['pothole_count'] ?? 0}',
//                     style: const TextStyle(fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 8),
//                 const Text('Severity:', style: TextStyle(fontWeight: FontWeight.bold)),
//                 if (result['severity'] != null) ...[
//                   Text('  • High: ${result['severity']['high'] ?? 0}'),
//                   Text('  • Medium: ${result['severity']['medium'] ?? 0}'),
//                   Text('  • Low: ${result['severity']['low'] ?? 0}'),
//                 ],
//                 const SizedBox(height: 8),
//                 if (result['processing_stats'] != null) ...[
//                   const Text('Processing Stats:', style: TextStyle(fontWeight: FontWeight.bold)),
//                   Text('  • Frames Processed: ${result['processing_stats']['frames_processed'] ?? 0}'),
//                   Text('  • Total Frames: ${result['processing_stats']['total_frames'] ?? 0}'),
//                 ]
//               ]),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showRoadCard(Map<String, dynamic> road) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//       builder: (_) => Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   road['severity'] == 'high'
//                       ? Icons.warning_rounded
//                       : road['severity'] == 'moderate'
//                       ? Icons.error_outline_rounded
//                       : Icons.check_circle_rounded,
//                   color: road['severity'] == 'high'
//                       ? Colors.red
//                       : road['severity'] == 'moderate'
//                       ? Colors.orange
//                       : Colors.green,
//                   size: 32,
//                 ),
//                 const SizedBox(width: 12),
//                 Text(road['name'] ?? "Unnamed road", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//                 const Spacer(),
//                 Chip(
//                   label: Text('${road['severity']}'.toUpperCase(),
//                       style: TextStyle(color: Colors.white)),
//                   backgroundColor: road['severity'] == 'high'
//                       ? Colors.red
//                       : road['severity'] == 'moderate'
//                       ? Colors.orange
//                       : Colors.green,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text("Potholes: ${road['potholecount']}"),
//             if (road['details'] is Map && (road['details']['breakdown'] ?? {}).isNotEmpty)
//               Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 6),
//                     Text("Breakdown: ${road['details']['breakdown'].toString()}"),
//                     if (road['details']['analytics'] != null)
//                       Text("Analytics: ${road['details']['analytics'].toString()}")
//                   ]),
//             const SizedBox(height: 18),
//             ElevatedButton.icon(
//               icon: const Icon(Icons.upload_rounded),
//               label: const Text("Upload/Record New Video"),
//               onPressed: () {
//                 Navigator.pop(context);
//                 pickAndUploadMedia(
//                   location: road['points'].first,
//                   osmWayId: road['osm_id'],
//                   streetName: road['name'],
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSearchField(TextEditingController controller, String hint, Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory.where((item) => item.toLowerCase().contains(pattern.toLowerCase())).toList(),
//         itemBuilder: (context, suggestion) => ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) onSelected(pos);
//         },
//         builder: (context, textEditingController, focusNode) {
//           return TextField(
//             controller: textEditingController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildMapTypeButton() {
//     return Positioned(
//       bottom: 92,
//       right: 16,
//       child: FloatingActionButton(
//         heroTag: 'mapTypeFab',
//         mini: true,
//         backgroundColor: Colors.white,
//         onPressed: () {
//           showModalBottomSheet(
//             context: context,
//             shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
//             builder: (_) => Padding(
//               padding: const EdgeInsets.all(18),
//               child: Wrap(
//                 children: _mapTypes.keys
//                     .map((t) => ListTile(
//                   leading: Icon(t == 'Default'
//                       ? Icons.map
//                       : t == 'Satellite'
//                       ? Icons.satellite
//                       : Icons.terrain),
//                   title: Text(t),
//                   trailing: (_selectedMapType == t)
//                       ? const Icon(Icons.check, color: Colors.blue)
//                       : null,
//                   onTap: () {
//                     setState(() => _selectedMapType = t);
//                     Navigator.pop(context);
//                   },
//                 ))
//                     .toList(),
//               ),
//             ),
//           );
//         },
//         child: const Icon(Icons.layers, color: Colors.deepPurple),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final tileUrl = _mapTypes[_selectedMapType]!;
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Pothole Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//                 center: _userLocation ?? LatLng(18.51553, 73.85827),
//                 zoom: 16,
//                 maxZoom: 18.0,
//                 onMapEvent: (e) async {
//                   if (e is MapEventMoveEnd) await _refreshRoads();
//                 },
//                 onTap: (tapPos, tapLatLng) {
//                   for (int i = 0; i < _roads.length; i++) {
//                     if (_isPointNearPolyline(tapLatLng, _roads[i]["points"], 20)) {
//                       setState(() => _selectedRoadIndex = i);
//                       _showRoadCard(_roads[i]);
//                       break;
//                     }
//                   }
//                 }),
//             children: [
//               TileLayer(
//                 urlTemplate: tileUrl,
//                 userAgentPackageName: 'com.example.potholeapp',
//               ),
//               if (_userLocation != null)
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       point: _userLocation!,
//                       width: 40,
//                       height: 40,
//                       child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//                     ),
//                   ],
//                 ),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(
//                   polylines: [
//                     Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue),
//                   ],
//                 ),
//               PolylineLayer(
//                 polylines: _roads
//                     .map((road) {
//                   Color color = Colors.green;
//                   if (road['severity'] == 'high') color = Colors.red;
//                   else if (road['severity'] == 'moderate') color = Colors.orange;
//                   else if (road['severity'] == 'low') color = Colors.yellow;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth: _selectedRoadIndex != null && _roads.indexOf(road) == _selectedRoadIndex ? 8 : 6,
//                     color: color,
//                   );
//                 })
//                     .toList(),
//               ),
//               // Hazard marker overlay (midpoint of road segment, color by severity)
//               MarkerLayer(
//                 markers: _roads.map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final center = LatLng(
//                     (points.first.latitude + points.last.latitude) / 2,
//                     (points.first.longitude + points.last.longitude) / 2,
//                   );
//                   Color markerColor = Colors.green;
//                   if (road['severity'] == 'high') markerColor = Colors.red;
//                   else if (road['severity'] == 'moderate') markerColor = Colors.orange;
//                   else if (road['severity'] == 'low') markerColor = Colors.yellow;
//                   return Marker(
//                     point: center,
//                     width: 40,
//                     height: 40,
//                     child: Icon(
//                       road['severity'] == 'high'
//                           ? Icons.warning
//                           : road['severity'] == 'moderate'
//                           ? Icons.error_outline
//                           : Icons.check_circle,
//                       color: markerColor,
//                       size: 32,
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//           if (_isProcessingVideo)
//             Positioned.fill(
//                 child: Container(
//                     color: Colors.black54,
//                     child: Center(
//                       child: Card(
//                         margin: const EdgeInsets.all(20),
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               CircularProgressIndicator(
//                                 value: _uploadProgress,
//                                 strokeWidth: 6,
//                               ),
//                               const SizedBox(height: 20),
//                               Text(
//                                 '${(_uploadProgress * 100).toStringAsFixed(1)}%',
//                                 style: const TextStyle(
//                                   fontSize: 24,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               Text(
//                                 _processingStatus,
//                                 style: const TextStyle(fontSize: 16),
//                                 textAlign: TextAlign.center,
//                               ),
//                               const SizedBox(height: 20),
//                               if (_currentTaskId != null)
//                                 Text(
//                                   'Task ID: $_currentTaskId',
//                                   style: const TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               const SizedBox(height: 10),
//                               TextButton(
//                                 onPressed: () {
//                                   setState(() {
//                                     _isProcessingVideo = false;
//                                     _processingStatus = '';
//                                   });
//                                 },
//                                 child: const Text('Cancel'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ))),
//           _buildMapTypeButton(), // Floating map type FAB (bottom right, above location)
//           Positioned(
//               top: 16,
//               left: 12,
//               right: 12,
//               child: Column(children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   // In search callback
//                   if (_source != null && _destination != null) getRoute(_source!, _destination!);
//
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   // In search callback
//                   if (_source != null && _destination != null) getRoute(_source!, _destination!);
//
//                 }),
//               ])),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         heroTag: 'gpsLoc',
//         child: const Icon(Icons.my_location),
//         onPressed: () {
//           setState(() => _followUser = true);
//           if (_userLocation != null) _mapController.move(_userLocation!, 16);
//         },
//       ),
//     );
//   }
// }

// //
// //tanishk pro v3: not showing the pothole on map
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({Key? key}) : super(key: key);
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   late MapController _mapController;
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   LatLng? _userLocation;
//   LatLng? _source;
//   LatLng? _destination;
//
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//   bool _followUser = true;
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;
//
//   final String _orsKey = "YOUR_OPENROUTESERVICE_KEY_HERE";
//   String _selectedMapType = "Default";
//
//   bool _isProcessingVideo = false;
//   double _uploadProgress = 0;
//   String _processingStatus = '';
//   String? _currentTaskId;
//
//   final Map<String, String> _mapTypes = {
//     "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//     "Satellite": "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
//     "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
//   };
//
//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _initLocationAndSearch();
//   }
//
//   Future<void> getRoute(LatLng from, LatLng to) async {
//     final String apiKey = _orsKey;
//     final url =
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';
//
//     final response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final coords = data['features'][0]['geometry']['coordinates'];
//       setState(() {
//         _routePoints = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Could not fetch route!')),
//       );
//     }
//   }
//
//   Future<void> _initLocationAndSearch() async {
//     await _getUserLocationLive();
//     await _loadSearchHistory();
//   }
//
//   Future<void> _getUserLocationLive() async {
//     await Geolocator.requestPermission();
//     Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(
//         accuracy: LocationAccuracy.bestForNavigation,
//         distanceFilter: 2,
//       ),
//     ).listen((Position position) {
//       setState(() {
//         _userLocation = LatLng(position.latitude, position.longitude);
//         if (_followUser) {
//           _mapController.move(_userLocation!, _mapController.zoom);
//         }
//       });
//     });
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }
//
//   Future<void> _addToHistory(String term) async {
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) {
//         _searchHistory = _searchHistory.sublist(0, 5);
//       }
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse(
//         'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         await _addToHistory(query);
//         return LatLng(double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }
//
//   Future<void> _refreshRoads() async {
//     final bounds = _mapController.camera.visibleBounds;
//     if (bounds != null) {
//       final roads = await fetchRoads(bounds);
//       setState(() => _roads = roads);
//     }
//   }
//
//   Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
//     final overpassQuery = """
//     [out:json];
//     way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});
//     out geom;
//     """;
//     final url = Uri.parse("https://overpass-api.de/api/interpreter");
//     final response = await http.post(url, body: {"data": overpassQuery});
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       List<Map<String, dynamic>> roads = [];
//       for (var element in data["elements"]) {
//         if (element["type"] == "way" && element["geometry"] != null) {
//           List<LatLng> points = element["geometry"]
//               .map<LatLng>((g) => LatLng(g["lat"], g["lon"]))
//               .toList();
//           roads.add({
//             "osm_id": element["id"],
//             "name": element["tags"]?["name"] ?? "Unnamed Road",
//             "points": points,
//             "severity": "low",
//             "details": {},
//             "potholecount": 0
//           });
//         }
//       }
//       return roads;
//     } else {
//       throw Exception("Failed to fetch roads");
//     }
//   }
//
//   bool _isPointNearPolyline(LatLng point, List<LatLng> polyline, double thresholdMeters) {
//     final Distance distance = const Distance();
//     for (int i = 0; i < polyline.length - 1; i++) {
//       double dist = _distancePointToSegment(point, polyline[i], polyline[i + 1], distance);
//       if (dist < thresholdMeters) return true;
//     }
//     return false;
//   }
//
//   double _distancePointToSegment(LatLng p, LatLng v, LatLng w, Distance distance) {
//     double l2 = distance(v, w) * distance(v, w);
//     if (l2 == 0.0) return distance(p, v);
//     double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
//         (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
//         l2;
//     t = t.clamp(0.0, 1.0);
//     LatLng projection = LatLng(
//         v.latitude + t * (w.latitude - v.latitude),
//         v.longitude + t * (w.longitude - v.longitude));
//     return distance(p, projection);
//   }
//
//   Future<void> pickAndUploadMedia({
//     required LatLng location,
//     required int osmWayId,
//     required String streetName,
//   }) async {
//     final picker = ImagePicker();
//     String? choice = await showModalBottomSheet<String>(
//       context: context,
//       builder: (context) {
//         return SafeArea(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ListTile(
//                     leading: const Icon(Icons.camera_alt),
//                     title: const Text('Take Photo'),
//                     onTap: () => Navigator.pop(context, 'camera_photo')),
//                 ListTile(
//                     leading: const Icon(Icons.videocam),
//                     title: const Text('Record Video'),
//                     onTap: () => Navigator.pop(context, 'camera_video')),
//                 ListTile(
//                     leading: const Icon(Icons.photo_library),
//                     title: const Text('Choose Photo from Gallery'),
//                     onTap: () => Navigator.pop(context, 'gallery_photo')),
//                 ListTile(
//                     leading: const Icon(Icons.video_library),
//                     title: const Text('Choose Video from Gallery'),
//                     onTap: () => Navigator.pop(context, 'gallery_video')),
//               ],
//             ));
//       },
//     );
//
//     if (choice == null) return;
//
//     XFile? file;
//     try {
//       if (choice == 'camera_photo')
//         file = await picker.pickImage(source: ImageSource.camera);
//       else if (choice == 'gallery_photo')
//         file = await picker.pickImage(source: ImageSource.gallery);
//       else if (choice == 'camera_video')
//         file = await picker.pickVideo(source: ImageSource.camera);
//       else if (choice == 'gallery_video')
//         file = await picker.pickVideo(source: ImageSource.gallery);
//     } catch (e) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Error picking media: $e')));
//       return;
//     }
//     if (file == null) return;
//
//     setState(() {
//       _isProcessingVideo = true;
//       _uploadProgress = 0;
//       _processingStatus = "Uploading...";
//     });
//
//     try {
//       final uri = Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//       final req = http.MultipartRequest('POST', uri);
//       req.files.add(await http.MultipartFile.fromPath('file', file.path));
//       req.fields['osm_way_id'] = osmWayId.toString();
//       req.fields['street_name'] = streetName;
//       req.fields['latitude'] = location.latitude.toString();
//       req.fields['longitude'] = location.longitude.toString();
//       req.fields['survey_date'] = DateTime.now().toIso8601String();
//
//       final streamedResponse = await req.send();
//       final response = await http.Response.fromStream(streamedResponse);
//
//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         final String? taskId = data['task_id'];
//         if (taskId != null) {
//           _pollProcessingStatus(taskId);
//         } else {
//           setState(() => _isProcessingVideo = false);
//           ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Upload complete but no processing task found')));
//         }
//       } else {
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Upload failed with code ${response.statusCode}')));
//       }
//     } catch (e) {
//       setState(() => _isProcessingVideo = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Upload error: $e')));
//     }
//   }
//
//   void _pollProcessingStatus(String taskId) {
//     const pollingInterval = Duration(seconds: 1);
//
//     Timer.periodic(pollingInterval, (timer) async {
//       try {
//         final statusResponse = await http.get(Uri.parse(
//             'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
//         if (statusResponse.statusCode == 200) {
//           final statusData = jsonDecode(statusResponse.body);
//           final String status = statusData['status'];
//           final int progress = statusData['progress'] ?? 0;
//
//           setState(() {
//             _uploadProgress = progress / 100;
//             _processingStatus = status;
//           });
//
//           if (status == 'completed' || status == 'error') {
//             timer.cancel();
//             setState(() => _isProcessingVideo = false);
//
//             if (status == 'completed') {
//               final result = statusData['result'];
//               if (result != null && result['osm_way_id'] != null) {
//                 final int osmWayId = result['osm_way_id'];
//                 setState(() {
//                   for (var road in _roads) {
//                     if (road['osm_id'] == osmWayId) {
//                       road['potholecount'] = result['pothole_count'] ?? 0;
//                       // Custom severity logic
//                       final severity = result['severity'] ?? {};
//                       if ((severity['high'] ?? 0) > 0 || (result['pothole_count'] ?? 0) > 5) {
//                         road['severity'] = "high";
//                       } else if ((severity['medium'] ?? 0) > 0 || (result['pothole_count'] ?? 0) > 2) {
//                         road['severity'] = "moderate";
//                       } else if ((result['pothole_count'] ?? 0) > 0) {
//                         road['severity'] = "low";
//                       } else {
//                         road['severity'] = "none";
//                       }
//                       road['details'] = {
//                         'breakdown': severity,
//                         'analytics': result['processing_stats'] ?? {},
//                       };
//                       break;
//                     }
//                   }
//                 });
//                 _showProcessingResults(result);
//               }
//               // Refresh all map data for complete sync
//               _refreshRoads();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                     content: Text('Video processed and map updated!'),
//                     backgroundColor: Colors.green),
//               );
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Video processing failed')),
//               );
//             }
//           }
//         } else {
//           timer.cancel();
//           setState(() => _isProcessingVideo = false);
//         }
//       } catch (e) {
//         timer.cancel();
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context)
//             .showSnackBar(SnackBar(content: Text('Status poll error: $e')));
//       }
//     });
//   }
//
//   void _showProcessingResults(Map<String, dynamic> result) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Detection Results'),
//         content: SingleChildScrollView(
//           child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text('Street: ${result['street_name'] ?? 'Unknown'}'),
//                 const SizedBox(height: 8),
//                 Text('Total Potholes: ${result['pothole_count'] ?? 0}',
//                     style: const TextStyle(fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 8),
//                 const Text('Severity:', style: TextStyle(fontWeight: FontWeight.bold)),
//                 if (result['severity'] != null) ...[
//                   Text('  • High: ${result['severity']['high'] ?? 0}'),
//                   Text('  • Medium: ${result['severity']['medium'] ?? 0}'),
//                   Text('  • Low: ${result['severity']['low'] ?? 0}'),
//                 ],
//                 const SizedBox(height: 8),
//                 if (result['processing_stats'] != null) ...[
//                   const Text('Processing Stats:', style: TextStyle(fontWeight: FontWeight.bold)),
//                   Text('  • Frames Processed: ${result['processing_stats']['frames_processed'] ?? 0}'),
//                   Text('  • Total Frames: ${result['processing_stats']['total_frames'] ?? 0}'),
//                 ]
//               ]),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showRoadCard(Map<String, dynamic> road) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//       builder: (_) => Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   road['severity'] == 'high'
//                       ? Icons.warning_rounded
//                       : road['severity'] == 'moderate'
//                       ? Icons.error_outline_rounded
//                       : road['severity'] == 'low'
//                       ? Icons.check_circle_rounded
//                       : Icons.verified_rounded,
//                   color: road['severity'] == 'high'
//                       ? Colors.red
//                       : road['severity'] == 'moderate'
//                       ? Colors.orange
//                       : road['severity'] == 'low'
//                       ? Colors.yellow
//                       : Colors.green,
//                   size: 32,
//                 ),
//                 const SizedBox(width: 12),
//                 Text(road['name'] ?? "Unnamed road", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//                 const Spacer(),
//                 Chip(
//                   label: Text('${road['severity']}'.toUpperCase(),
//                       style: TextStyle(color: Colors.white)),
//                   backgroundColor: road['severity'] == 'high'
//                       ? Colors.red
//                       : road['severity'] == 'moderate'
//                       ? Colors.orange
//                       : road['severity'] == 'low'
//                       ? Colors.yellow
//                       : Colors.green,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text("Potholes: ${road['potholecount']}"),
//             if (road['details'] is Map && (road['details']['breakdown'] ?? {}).isNotEmpty)
//               Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 6),
//                     Text("Breakdown: ${road['details']['breakdown'].toString()}"),
//                     if (road['details']['analytics'] != null)
//                       Text("Analytics: ${road['details']['analytics'].toString()}")
//                   ]),
//             const SizedBox(height: 18),
//             ElevatedButton.icon(
//               icon: const Icon(Icons.upload_rounded),
//               label: const Text("Upload/Record New Video"),
//               onPressed: () {
//                 Navigator.pop(context);
//                 pickAndUploadMedia(
//                   location: road['points'].first,
//                   osmWayId: road['osm_id'],
//                   streetName: road['name'],
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSearchField(TextEditingController controller, String hint, Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       child: TypeAheadField<String>(
//         controller: controller,
//         suggestionsCallback: (pattern) => _searchHistory.where((item) => item.toLowerCase().contains(pattern.toLowerCase())).toList(),
//         itemBuilder: (context, suggestion) => ListTile(title: Text(suggestion)),
//         onSelected: (suggestion) async {
//           controller.text = suggestion;
//           final pos = await _searchPlace(suggestion);
//           if (pos != null) onSelected(pos);
//         },
//         builder: (context, textEditingController, focusNode) {
//           return TextField(
//             controller: textEditingController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildMapTypeButton() {
//     return Positioned(
//       bottom: 92,
//       right: 16,
//       child: FloatingActionButton(
//         heroTag: 'mapTypeFab',
//         mini: true,
//         backgroundColor: Colors.white,
//         onPressed: () {
//           showModalBottomSheet(
//             context: context,
//             shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
//             builder: (_) => Padding(
//               padding: const EdgeInsets.all(18),
//               child: Wrap(
//                 children: _mapTypes.keys
//                     .map((t) => ListTile(
//                   leading: Icon(t == 'Default'
//                       ? Icons.map
//                       : t == 'Satellite'
//                       ? Icons.satellite
//                       : Icons.terrain),
//                   title: Text(t),
//                   trailing: (_selectedMapType == t)
//                       ? const Icon(Icons.check, color: Colors.blue)
//                       : null,
//                   onTap: () {
//                     setState(() => _selectedMapType = t);
//                     Navigator.pop(context);
//                   },
//                 ))
//                     .toList(),
//               ),
//             ),
//           );
//         },
//         child: const Icon(Icons.layers, color: Colors.deepPurple),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final tileUrl = _mapTypes[_selectedMapType]!;
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Pothole Map'),
//         backgroundColor: Colors.deepOrange,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//                 center: _userLocation ?? LatLng(18.51553, 73.85827),
//                 zoom: 16,
//                 maxZoom: 18.0,
//                 onMapEvent: (e) async {
//                   if (e is MapEventMoveEnd) await _refreshRoads();
//                 },
//                 onTap: (tapPos, tapLatLng) {
//                   for (int i = 0; i < _roads.length; i++) {
//                     if (_isPointNearPolyline(tapLatLng, _roads[i]["points"], 20)) {
//                       setState(() => _selectedRoadIndex = i);
//                       _showRoadCard(_roads[i]);
//                       break;
//                     }
//                   }
//                 }),
//             children: [
//               TileLayer(
//                 urlTemplate: tileUrl,
//                 userAgentPackageName: 'com.example.potholeapp',
//               ),
//               if (_userLocation != null)
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       point: _userLocation!,
//                       width: 40,
//                       height: 40,
//                       child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//                     ),
//                   ],
//                 ),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(
//                   polylines: [
//                     Polyline(points: _routePoints, strokeWidth: 4, color: Colors.blue),
//                   ],
//                 ),
//               PolylineLayer(
//                 polylines: _roads
//                     .map((road) {
//                   Color color = Colors.green;
//                   if (road['severity'] == 'high') color = Colors.red;
//                   else if (road['severity'] == 'moderate') color = Colors.orange;
//                   else if (road['severity'] == 'low') color = Colors.yellow;
//                   else color = Colors.green;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth: _selectedRoadIndex != null && _roads.indexOf(road) == _selectedRoadIndex ? 8 : 6,
//                     color: color,
//                   );
//                 })
//                     .toList(),
//               ),
//               MarkerLayer(
//                 markers: _roads.where((road) => (road['potholecount'] ?? 0) > 0).map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final center = LatLng(
//                     (points.first.latitude + points.last.latitude) / 2,
//                     (points.first.longitude + points.last.longitude) / 2,
//                   );
//                   Color markerColor = Colors.green;
//                   if (road['severity'] == 'high') markerColor = Colors.red;
//                   else if (road['severity'] == 'moderate') markerColor = Colors.orange;
//                   else if (road['severity'] == 'low') markerColor = Colors.yellow;
//                   else markerColor = Colors.green;
//                   return Marker(
//                     point: center,
//                     width: 40,
//                     height: 40,
//                     child: GestureDetector(
//                       onTap: () => _showRoadCard(road),
//                       child: Icon(
//                         road['severity'] == 'high'
//                             ? Icons.warning
//                             : road['severity'] == 'moderate'
//                             ? Icons.error_outline
//                             : road['severity'] == 'low'
//                             ? Icons.check_circle
//                             : Icons.verified,
//                         color: markerColor,
//                         size: 32,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//           if (_isProcessingVideo)
//             Positioned.fill(
//                 child: Container(
//                     color: Colors.black54,
//                     child: Center(
//                       child: Card(
//                         margin: const EdgeInsets.all(20),
//                         child: Padding(
//                           padding: const EdgeInsets.all(20),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               CircularProgressIndicator(
//                                 value: _uploadProgress,
//                                 strokeWidth: 6,
//                               ),
//                               const SizedBox(height: 20),
//                               Text(
//                                 '${(_uploadProgress * 100).toStringAsFixed(1)}%',
//                                 style: const TextStyle(
//                                   fontSize: 24,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               Text(
//                                 _processingStatus,
//                                 style: const TextStyle(fontSize: 16),
//                                 textAlign: TextAlign.center,
//                               ),
//                               const SizedBox(height: 20),
//                               if (_currentTaskId != null)
//                                 Text(
//                                   'Task ID: $_currentTaskId',
//                                   style: const TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                               const SizedBox(height: 10),
//                               TextButton(
//                                 onPressed: () {
//                                   setState(() {
//                                     _isProcessingVideo = false;
//                                     _processingStatus = '';
//                                   });
//                                 },
//                                 child: const Text('Cancel'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ))),
//           _buildMapTypeButton(),
//           Positioned(
//               top: 16,
//               left: 12,
//               right: 12,
//               child: Column(children: [
//                 _buildSearchField(_sourceController, 'Enter source location', (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null) getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination', (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null) getRoute(_source!, _destination!);

//-------------------------------------------------x--------------x------------------x--------------------------------x-------------------------------x-----------------------------x-----------------------------x------------------------------x------------------------------

// tanishk pro working best code everything is working
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:collection/collection.dart'; // add this import

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late MapController _mapController;
  final TextEditingController _sourceController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();

  LatLng? _userLocation;
  LatLng? _source;
  LatLng? _destination;

  List<LatLng> _routePoints = [];
  List<String> _searchHistory = [];
  bool _followUser = true;
  List<Map<String, dynamic>> _roads = [];
  int? _selectedRoadIndex;

  final String _orsKey = "YOUR_OPENROUTESERVICE_KEY_HERE";
  String _selectedMapType = "Default";

  bool _isProcessingVideo = false;
  double _uploadProgress = 0;
  String _processingStatus = '';
  String? _currentTaskId;

  final Map<String, String> _mapTypes = {
    "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
    "Satellite":
        "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
    "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
  };

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _initLocationAndSearch();
  }

  Future<void> getRoute(LatLng from, LatLng to) async {
    final String apiKey = _orsKey;
    final url =
        'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final coords = data['features'][0]['geometry']['coordinates'];
      setState(() {
        _routePoints = coords.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not fetch route!')),
      );
    }
  }

  Future<void> _initLocationAndSearch() async {
    await _getUserLocationLive();
    await _loadSearchHistory();
  }

  Future<void> _getUserLocationLive() async {
    await Geolocator.requestPermission();
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 2,
      ),
    ).listen((Position position) {
      setState(() {
        _userLocation = LatLng(position.latitude, position.longitude);
        if (_followUser) {
          _mapController.move(_userLocation!, _mapController.zoom);
        }
      });
    });
  }

  Future<void> _loadSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _searchHistory = prefs.getStringList('searchHistory') ?? [];
    });
  }

  Future<void> _addToHistory(String term) async {
    if (!_searchHistory.contains(term)) {
      _searchHistory.insert(0, term);
      if (_searchHistory.length > 5) {
        _searchHistory = _searchHistory.sublist(0, 5);
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('searchHistory', _searchHistory);
    }
  }

  Future<LatLng?> _searchPlace(String query) async {
    final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final results = jsonDecode(res.body);
      if (results.isNotEmpty) {
        await _addToHistory(query);
        return LatLng(
            double.parse(results[0]['lat']), double.parse(results[0]['lon']));
      }
    }
    return null;
  }

  // Future<void> _refreshRoads() async {
  //   final bounds = _mapController.camera.visibleBounds;
  //   if (bounds != null) {
  //     final roads = await fetchRoads(bounds);
  //     setState(() => _roads = roads);
  //   }
  // }
  Future<void> _refreshRoads() async {
    final bounds = _mapController.camera.visibleBounds;
    if (bounds != null) {
      final fetchedRoads = await fetchRoads(bounds);

      for (var road in fetchedRoads) {
        Map<String, dynamic>? oldRoad = _roads.firstWhereOrNull(
          (r) => r['osm_id'] == road['osm_id'],
        );
        if (oldRoad != null) {
          road['potholecount'] = oldRoad['potholecount'] ?? 0;
          road['severity'] = oldRoad['severity'] ?? 'low';
          road['details'] = oldRoad['details'] ?? {};
        }
      }

      setState(() => _roads = fetchedRoads);
    }
  }

  Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
    final overpassQuery = """
    [out:json];
    way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});
    out geom;
    """;
    final url = Uri.parse("https://overpass-api.de/api/interpreter");
    final response = await http.post(url, body: {"data": overpassQuery});
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<Map<String, dynamic>> roads = [];
      for (var element in data["elements"]) {
        if (element["type"] == "way" && element["geometry"] != null) {
          List<LatLng> points = element["geometry"]
              .map<LatLng>((g) => LatLng(g["lat"], g["lon"]))
              .toList();
          roads.add({
            "osm_id": element["id"],
            "name": element["tags"]?["name"] ?? "Unnamed Road",
            "points": points,
            "severity": "low",
            "details": {},
            "potholecount": 0
          });
        }
      }
      return roads;
    } else {
      throw Exception("Failed to fetch roads");
    }
  }

  bool _isPointNearPolyline(
      LatLng point, List<LatLng> polyline, double thresholdMeters) {
    final Distance distance = const Distance();
    for (int i = 0; i < polyline.length - 1; i++) {
      double dist = _distancePointToSegment(
          point, polyline[i], polyline[i + 1], distance);
      if (dist < thresholdMeters) return true;
    }
    return false;
  }

  double _distancePointToSegment(
      LatLng p, LatLng v, LatLng w, Distance distance) {
    double l2 = distance(v, w) * distance(v, w);
    if (l2 == 0.0) return distance(p, v);
    double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
            (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
        l2;
    t = t.clamp(0.0, 1.0);
    LatLng projection = LatLng(v.latitude + t * (w.latitude - v.latitude),
        v.longitude + t * (w.longitude - v.longitude));
    return distance(p, projection);
  }

  Future<void> pickAndUploadMedia({
    required LatLng location,
    required int osmWayId,
    required String streetName,
  }) async {
    final picker = ImagePicker();
    String? choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) {
        return SafeArea(
            child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take Photo'),
                onTap: () => Navigator.pop(context, 'camera_photo')),
            ListTile(
                leading: const Icon(Icons.videocam),
                title: const Text('Record Video'),
                onTap: () => Navigator.pop(context, 'camera_video')),
            ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose Photo from Gallery'),
                onTap: () => Navigator.pop(context, 'gallery_photo')),
            ListTile(
                leading: const Icon(Icons.video_library),
                title: const Text('Choose Video from Gallery'),
                onTap: () => Navigator.pop(context, 'gallery_video')),
          ],
        ));
      },
    );

    if (choice == null) return;

    XFile? file;
    try {
      if (choice == 'camera_photo')
        file = await picker.pickImage(source: ImageSource.camera);
      else if (choice == 'gallery_photo')
        file = await picker.pickImage(source: ImageSource.gallery);
      else if (choice == 'camera_video')
        file = await picker.pickVideo(source: ImageSource.camera);
      else if (choice == 'gallery_video')
        file = await picker.pickVideo(source: ImageSource.gallery);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error picking media: $e')));
      return;
    }
    if (file == null) return;

    setState(() {
      _isProcessingVideo = true;
      _uploadProgress = 0;
      _processingStatus = "Uploading...";
    });

    try {
      final uri =
          Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
      final req = http.MultipartRequest('POST', uri);
      req.files.add(await http.MultipartFile.fromPath('file', file.path));
      req.fields['osm_way_id'] = osmWayId.toString();
      req.fields['street_name'] = streetName;
      req.fields['latitude'] = location.latitude.toString();
      req.fields['longitude'] = location.longitude.toString();
      req.fields['survey_date'] = DateTime.now().toIso8601String();

      final streamedResponse = await req.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String? taskId = data['task_id'];
        if (taskId != null) {
          _pollProcessingStatus(taskId);
        } else {
          setState(() => _isProcessingVideo = false);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Upload complete but no processing task found')));
        }
      } else {
        setState(() => _isProcessingVideo = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Upload failed with code ${response.statusCode}')));
      }
    } catch (e) {
      setState(() => _isProcessingVideo = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Upload error: $e')));
    }
  }

  void _pollProcessingStatus(String taskId) {
    const pollingInterval = Duration(seconds: 1);

    Timer.periodic(pollingInterval, (timer) async {
      try {
        final statusResponse = await http.get(Uri.parse(
            'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
        if (statusResponse.statusCode == 200) {
          final statusData = jsonDecode(statusResponse.body);
          final String status = statusData['status'];
          final int progress = statusData['progress'] ?? 0;

          setState(() {
            _uploadProgress = progress / 100;
            _processingStatus = status;
          });

          if (status == 'completed' || status == 'error') {
            timer.cancel();
            setState(() => _isProcessingVideo = false);

            if (status == 'completed') {
              final result = statusData['result'];
              if (result != null && result['osm_way_id'] != null) {
                final int osmWayId = result['osm_way_id'];
                setState(() {
                  for (var road in _roads) {
                    if (road['osm_id'] == osmWayId) {
                      road['potholecount'] = result['pothole_count'] ?? 0;
                      // Custom severity logic
                      final severity = result['severity'] ?? {};
                      if ((severity['high'] ?? 0) > 0 ||
                          (result['pothole_count'] ?? 0) > 5) {
                        road['severity'] = "high";
                      } else if ((severity['medium'] ?? 0) > 0 ||
                          (result['pothole_count'] ?? 0) > 2) {
                        road['severity'] = "moderate";
                      } else if ((result['pothole_count'] ?? 0) > 0) {
                        road['severity'] = "low";
                      } else {
                        road['severity'] = "none";
                      }
                      road['details'] = {
                        'breakdown': severity,
                        'analytics': result['processing_stats'] ?? {},
                      };
                      break;
                    }
                  }
                });
                _showProcessingResults(result);
              }
              // Refresh all map data for complete sync
              _refreshRoads();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Video processed and map updated!'),
                    backgroundColor: Colors.green),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Video processing failed')),
              );
            }
          }
        } else {
          timer.cancel();
          setState(() => _isProcessingVideo = false);
        }
      } catch (e) {
        timer.cancel();
        setState(() => _isProcessingVideo = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Status poll error: $e')));
      }
    });
  }

  void _showProcessingResults(Map<String, dynamic> result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Detection Results'),
        content: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Street: ${result['street_name'] ?? 'Unknown'}'),
                const SizedBox(height: 8),
                Text('Total Potholes: ${result['pothole_count'] ?? 0}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Severity:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                if (result['severity'] != null) ...[
                  Text('  • High: ${result['severity']['high'] ?? 0}'),
                  Text('  • Medium: ${result['severity']['medium'] ?? 0}'),
                  Text('  • Low: ${result['severity']['low'] ?? 0}'),
                ],
                const SizedBox(height: 8),
                if (result['processing_stats'] != null) ...[
                  const Text('Processing Stats:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                      '  • Frames Processed: ${result['processing_stats']['frames_processed'] ?? 0}'),
                  Text(
                      '  • Total Frames: ${result['processing_stats']['total_frames'] ?? 0}'),
                ]
              ]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showRoadCard(Map<String, dynamic> road) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  road['severity'] == 'high'
                      ? Icons.warning_rounded
                      : road['severity'] == 'moderate'
                          ? Icons.error_outline_rounded
                          : road['severity'] == 'low'
                              ? Icons.check_circle_rounded
                              : Icons.verified_rounded,
                  color: road['severity'] == 'high'
                      ? Colors.red
                      : road['severity'] == 'moderate'
                          ? Colors.orange
                          : road['severity'] == 'low'
                              ? Colors.yellow
                              : Colors.green,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Text(road['name'] ?? "Unnamed road",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const Spacer(),
                Chip(
                  label: Text('${road['severity']}'.toUpperCase(),
                      style: TextStyle(color: Colors.white)),
                  backgroundColor: road['severity'] == 'high'
                      ? Colors.red
                      : road['severity'] == 'moderate'
                          ? Colors.orange
                          : road['severity'] == 'low'
                              ? Colors.yellow
                              : Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text("Potholes: ${road['potholecount']}"),
            if (road['details'] is Map &&
                (road['details']['breakdown'] ?? {}).isNotEmpty)
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: 6),
                Text("Breakdown: ${road['details']['breakdown'].toString()}"),
                if (road['details']['analytics'] != null)
                  Text("Analytics: ${road['details']['analytics'].toString()}")
              ]),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              icon: const Icon(Icons.upload_rounded),
              label: const Text("Upload/Record New Video"),
              onPressed: () {
                Navigator.pop(context);
                pickAndUploadMedia(
                  location: road['points'].first,
                  osmWayId: road['osm_id'],
                  streetName: road['name'],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(TextEditingController controller, String hint,
      Function(LatLng) onSelected) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(8),
      child: TypeAheadField<String>(
        controller: controller,
        suggestionsCallback: (pattern) => _searchHistory
            .where((item) => item.toLowerCase().contains(pattern.toLowerCase()))
            .toList(),
        itemBuilder: (context, suggestion) => ListTile(title: Text(suggestion)),
        onSelected: (suggestion) async {
          controller.text = suggestion;
          final pos = await _searchPlace(suggestion);
          if (pos != null) onSelected(pos);
        },
        builder: (context, textEditingController, focusNode) {
          return TextField(
            controller: textEditingController,
            focusNode: focusNode,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMapTypeButton() {
    return Positioned(
      bottom: 92,
      right: 16,
      child: FloatingActionButton(
        heroTag: 'mapTypeFab',
        mini: true,
        backgroundColor: Colors.white,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
            builder: (_) => Padding(
              padding: const EdgeInsets.all(18),
              child: Wrap(
                children: _mapTypes.keys
                    .map((t) => ListTile(
                          leading: Icon(t == 'Default'
                              ? Icons.map
                              : t == 'Satellite'
                                  ? Icons.satellite
                                  : Icons.terrain),
                          title: Text(t),
                          trailing: (_selectedMapType == t)
                              ? const Icon(Icons.check, color: Colors.blue)
                              : null,
                          onTap: () {
                            setState(() => _selectedMapType = t);
                            Navigator.pop(context);
                          },
                        ))
                    .toList(),
              ),
            ),
          );
        },
        child: const Icon(Icons.layers, color: Colors.deepPurple),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tileUrl = _mapTypes[_selectedMapType]!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Pothole Map'),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
                center: _userLocation ?? LatLng(18.51553, 73.85827),
                zoom: 16,
                maxZoom: 18.0,
                onMapEvent: (e) async {
                  if (e is MapEventMoveEnd) await _refreshRoads();
                },
                onTap: (tapPos, tapLatLng) {
                  for (int i = 0; i < _roads.length; i++) {
                    if (_isPointNearPolyline(
                        tapLatLng, _roads[i]["points"], 20)) {
                      setState(() => _selectedRoadIndex = i);
                      _showRoadCard(_roads[i]);
                      break;
                    }
                  }
                }),
            children: [
              TileLayer(
                urlTemplate: tileUrl,
                userAgentPackageName: 'com.example.potholeapp',
              ),
              if (_userLocation != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _userLocation!,
                      width: 40,
                      height: 40,
                      child: const Icon(Icons.my_location,
                          color: Colors.blue, size: 36),
                    ),
                  ],
                ),
              if (_routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                        points: _routePoints,
                        strokeWidth: 4,
                        color: Colors.blue),
                  ],
                ),
              PolylineLayer(
                polylines: _roads.map((road) {
                  Color color = Colors.green;
                  if (road['severity'] == 'high')
                    color = Colors.red;
                  else if (road['severity'] == 'moderate')
                    color = Colors.orange;
                  else if (road['severity'] == 'low')
                    color = Colors.yellow;
                  else
                    color = Colors.green;
                  return Polyline(
                    points: List<LatLng>.from(road['points']),
                    strokeWidth: _selectedRoadIndex != null &&
                            _roads.indexOf(road) == _selectedRoadIndex
                        ? 8
                        : 6,
                    color: color,
                  );
                }).toList(),
              ),
              MarkerLayer(
                markers: _roads
                    .where((road) => (road['potholecount'] ?? 0) > 0)
                    .map((road) {
                  final points = List<LatLng>.from(road['points']);
                  final center = LatLng(
                    (points.first.latitude + points.last.latitude) / 2,
                    (points.first.longitude + points.last.longitude) / 2,
                  );
                  Color markerColor = Colors.green;
                  if (road['severity'] == 'high')
                    markerColor = Colors.red;
                  else if (road['severity'] == 'moderate')
                    markerColor = Colors.orange;
                  else if (road['severity'] == 'low')
                    markerColor = Colors.yellow;
                  else
                    markerColor = Colors.green;
                  return Marker(
                    point: center,
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () => _showRoadCard(road),
                      child: Icon(
                        road['severity'] == 'high'
                            ? Icons.warning
                            : road['severity'] == 'moderate'
                                ? Icons.error_outline
                                : road['severity'] == 'low'
                                    ? Icons.check_circle
                                    : Icons.verified,
                        color: markerColor,
                        size: 32,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          if (_isProcessingVideo)
            Positioned.fill(
                child: Container(
                    color: Colors.black54,
                    child: Center(
                      child: Card(
                        margin: const EdgeInsets.all(20),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(
                                value: _uploadProgress,
                                strokeWidth: 6,
                              ),
                              const SizedBox(height: 20),
                              Text(
                                '${(_uploadProgress * 100).toStringAsFixed(1)}%',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                _processingStatus,
                                style: const TextStyle(fontSize: 16),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 20),
                              if (_currentTaskId != null)
                                Text(
                                  'Task ID: $_currentTaskId',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              const SizedBox(height: 10),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    _isProcessingVideo = false;
                                    _processingStatus = '';
                                  });
                                },
                                child: const Text('Cancel'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ))),
          _buildMapTypeButton(),
          Positioned(
              top: 16,
              left: 12,
              right: 12,
              child: Column(children: [
                _buildSearchField(_sourceController, 'Enter source location',
                    (pos) {
                  setState(() => _source = pos);
                  if (_source != null && _destination != null)
                    getRoute(_source!, _destination!);
                }),
                const SizedBox(height: 8),
                _buildSearchField(_destinationController, 'Enter destination',
                    (pos) {
                  setState(() => _destination = pos);
                  if (_source != null && _destination != null)
                    getRoute(_source!, _destination!);
                }),
              ])),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'gpsLoc',
        child: const Icon(Icons.my_location),
        onPressed: () {
          setState(() => _followUser = true);
          if (_userLocation != null) _mapController.move(_userLocation!, 16);
        },
      ),
    );
  }
}

//
// //---------------------------
// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:collection/collection.dart';
// import 'package:vibration/vibration.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class MapScreen extends StatefulWidget {
//   const MapScreen({Key? key}) : super(key: key);
//
//   @override
//   State<MapScreen> createState() => _MapScreenState();
// }
//
// class _MapScreenState extends State<MapScreen> {
//   final MapController _mapController = MapController();
//
//   final TextEditingController _sourceController = TextEditingController();
//   final TextEditingController _destinationController = TextEditingController();
//
//   LatLng? _userLocation, _source, _destination;
//   List<LatLng> _routePoints = [];
//   List<String> _searchHistory = [];
//
//   bool _navigationStarted = false;
//   bool _followUser = false;
//
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;
//
//   final FlutterTts _tts = FlutterTts();
//   bool _alertActive = false;
//   Timer? _debounceTimer;
//
//   // Your OpenRouteService API key
//   final String _orsApiKey = 'eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImY5Y2VkNTlkNmM1NDQ0OWY5ZmI3YWE1Y2M0ODc3NzhjIiwiaCI6Im11cm11cjY0In0=';
//
//   final Map<String, String> _mapTypes = {
//     'Default': 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//     'Satellite': 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
//     'Terrain': 'https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png',
//   };
//
//   String _selectedMapType = 'Default';
//
//   static const int hazardDistanceMeters = 100;
//
//   @override
//   void initState() {
//     super.initState();
//     _initLocation();
//     _loadSearchHistory();
//   }
//
//   @override
//   void dispose() {
//     _tts.stop();
//     _debounceTimer?.cancel();
//     super.dispose();
//   }
//
//   Future<void> _initLocation() async {
//     var permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.deniedForever) return;
//     }
//     Geolocator.getPositionStream(
//       locationSettings: LocationSettings(accuracy: LocationAccuracy.best, distanceFilter: 2),
//     ).listen((Position pos) {
//       final newUserLoc = LatLng(pos.latitude, pos.longitude);
//       setState(() {
//         _userLocation = newUserLoc;
//         if (_followUser || _navigationStarted) {
//           _mapController.move(newUserLoc, _mapController.zoom);
//           if (_navigationStarted) _checkHazards(newUserLoc);
//         }
//       });
//     });
//   }
//
//   Future<void> _loadSearchHistory() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _searchHistory = prefs.getStringList('searchHistory') ?? [];
//     });
//   }
//
//   Future<void> _addSearchHistory(String term) async {
//     if (!_searchHistory.contains(term)) {
//       _searchHistory.insert(0, term);
//       if (_searchHistory.length > 5) _searchHistory = _searchHistory.sublist(0, 5);
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setStringList('searchHistory', _searchHistory);
//     }
//   }
//
//   Future<LatLng?> _searchPlace(String query) async {
//     final url = Uri.parse('https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5');
//     final res = await http.get(url);
//     if (res.statusCode == 200) {
//       final List<dynamic> results = jsonDecode(res.body);
//       if (results.isNotEmpty) {
//         final first = results.first;
//         double? lat = double.tryParse(first['lat']);
//         double? lon = double.tryParse(first['lon']);
//         if (lat != null && lon != null) {
//           await _addSearchHistory(query);
//           return LatLng(lat, lon);
//         }
//       }
//     }
//     return null;
//   }
//
//   Future<void> getRoute(LatLng start, LatLng end) async {
//     final url = 'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$_orsApiKey&start=${start.longitude},${start.latitude}&end=${end.longitude},${end.latitude}';
//     final response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final coords = (data['features'][0]['geometry']['coordinates'] as List<dynamic>).map((c) => LatLng(c[1], c[0])).toList();
//       setState(() {
//         _routePoints = coords;
//         _navigationStarted = true;
//         _followUser = true;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to fetch route')));
//     }
//   }
//
//   Future<void> _refreshRoads() async {
//     final bounds = _mapController.bounds;
//     if (bounds == null) return;
//
//     final freshRoads = await fetchRoads(bounds);
//
//     for (var road in freshRoads) {
//       final existing = _roads.firstWhereOrNull((r) => r['osm_id'] == road['osm_id']);
//       if (existing != null) {
//         road['potholecount'] = existing['potholecount'] ?? 0;
//         road['severity'] = existing['severity'] ?? 'low';
//         road['details'] = existing['details'] ?? {};
//       }
//     }
//
//     setState(() => _roads = freshRoads);
//   }
//
//   Future<List<Map<String, dynamic>>> fetchRoads(LatLngBounds bounds) async {
//     const overpassUrl = 'https://overpass-api.de/api/interpreter';
//     final query = '[out:json];way[highway](${bounds.south},${bounds.west},${bounds.north},${bounds.east});out geom;';
//     final response = await http.post(Uri.parse(overpassUrl), body: {'data': query});
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final List<dynamic> elements = data['elements'];
//       return elements.where((e) => e['type'] == 'way' && e['geometry'] != null).map((e) {
//         return {
//           'osm_id': e['id'],
//           'name': e['tags']?['name'] ?? 'Unnamed',
//           'points': (e['geometry'] as List).map<LatLng>((p) => LatLng(p['lat'], p['lon'])).toList(),
//           'severity': 'low',
//           'potholecount': 0,
//           'details': {},
//         };
//       }).toList();
//     }
//     throw Exception('Failed to fetch roads');
//   }
//
//   void _checkHazards(LatLng userLoc) {
//     if (_alertActive) return;
//     for (final road in _roads) {
//       if ((road['potholecount'] ?? 0) == 0) continue;
//       final points = road['points'] as List<LatLng>;
//       final center = LatLng(
//         (points.first.latitude + points.last.latitude) / 2,
//         (points.first.longitude + points.last.longitude) / 2,
//       );
//       final dist = Distance().as(LengthUnit.Meter, userLoc, center);
//       if (dist <= hazardDistanceMeters) {
//         _issueHazardAlert(dist.toInt(), road['severity'] ?? 'low');
//         break;
//       }
//     }
//   }
//
//   void _issueHazardAlert(int metersAway, String severity) {
//     _alertActive = true;
//     final message = "Pothole ahead in $metersAway meter${metersAway != 1 ? 's' : ''}!";
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       content: Text(message, style: const TextStyle(fontWeight: FontWeight.bold)),
//       backgroundColor: severity == 'high' ? Colors.red : Colors.orange,
//       duration: const Duration(seconds: 3),
//     ));
//     _tts.speak("Danger! Pothole ahead in $metersAway meters.");
//     if (severity == 'high') {
//       Vibration.vibrate(pattern: [0, 500, 100, 500]);
//     }
//     Future.delayed(const Duration(seconds: 10), () {
//       _alertActive = false;
//     });
//   }
//
//   bool _isPointNearPolyline(LatLng point, List<LatLng> polyline, double thresholdMeters) {
//     final Distance distance = const Distance();
//     for (int i = 0; i < polyline.length - 1; i++) {
//       double dist = _distancePointToSegment(point, polyline[i], polyline[i + 1], distance);
//       if (dist < thresholdMeters) return true;
//     }
//     return false;
//   }
//
//   double _distancePointToSegment(LatLng p, LatLng v, LatLng w, Distance distance) {
//     double l2 = distance(v, w) * distance(v, w);
//     if (l2 == 0.0) return distance(p, v);
//     double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
//         (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
//         l2;
//     t = t.clamp(0, 1);
//     LatLng proj = LatLng(v.latitude + t * (w.latitude - v.latitude), v.longitude + t * (w.longitude - v.longitude));
//     return distance(p, proj);
//   }
//
//   Widget _buildInputField(TextEditingController controller, String hint, Function(LatLng) onSelected) {
//     return Material(
//       elevation: 6,
//       borderRadius: BorderRadius.circular(8),
//       // child: TypeAheadField<String>(
//       //   textFieldConfiguration: TextFieldConfiguration(
//       //     controller: controller,
//       //     decoration: InputDecoration(
//       //       hintText: hint,
//       //       prefixIcon: Icon(Icons.search),
//       //       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//       //       filled: true,
//       //       fillColor: Colors.white,
//       //     ),
//       //   ),
//       //   suggestionsCallback: (pattern) => _searchHistory.where((item) => item.toLowerCase().contains(pattern.toLowerCase())).toList(),
//       //   itemBuilder: (context, String suggestion) {
//       //     return ListTile(title: Text(suggestion));
//       //   },
//       //   onSuggestionSelected: (String suggestion) async {
//       //     controller.text = suggestion;
//       //     final pos = await _searchPlace(suggestion);
//       //     if (pos != null) onSelected(pos);
//       //   },
//       // )
//
//
//
//     );
//   }
//
//   void _showRoadCard(Map<String, dynamic> road) {
//     showModalBottomSheet(
//         context: context,
//         shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//         builder: (_) {
//           return Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
//               Row(children: [
//                 Icon(
//                   road['severity'] == 'high' ? Icons.warning_rounded :
//                   road['severity'] == 'moderate' ? Icons.error_outline :
//                   road['severity'] == 'low' ? Icons.check_circle : Icons.verified,
//                   color: road['severity'] == 'high' ? Colors.red :
//                   road['severity'] == 'moderate' ? Colors.orange :
//                   road['severity'] == 'low' ? Colors.yellow : Colors.green,
//                   size: 32,
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(child: Text(road['name'] ?? 'Unnamed', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
//                 Chip(
//                   label: Text(road['severity']?.toUpperCase() ?? 'N/A', style: const TextStyle(color: Colors.white)),
//                   backgroundColor: road['severity'] == 'high' ? Colors.red :
//                   road['severity'] == 'moderate' ? Colors.orange :
//                   road['severity'] == 'low' ? Colors.yellow : Colors.green,
//                 )
//               ],),
//               const SizedBox(height: 10),
//               Text("Potholes: ${road['potholecount']}"),
//               if(road['details'] != null && (road['details'] as Map).isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 8),
//                   child: Text("Details: ${(road['details'] as Map).toString()}"),
//                 ),
//               const SizedBox(height: 18),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   Navigator.pop(context);
//                   _pickAndUploadMedia(road);
//                 },
//                 icon: const Icon(Icons.upload_file),
//                 label: const Text("Upload New Evidence"),
//               )
//             ]),
//           );
//         }
//     );
//   }
//
//   Future<void> _pickAndUploadMedia(Map<String, dynamic> road) async {
//     final picker = ImagePicker();
//     final choice = await showModalBottomSheet<String>(
//       context: context,
//       builder: (_) => SafeArea(
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           ListTile(
//             leading: const Icon(Icons.camera_alt),
//             title: const Text('Take Photo'),
//             onTap: () => Navigator.pop(context, 'camera_photo'),
//           ),
//           ListTile(
//             leading: const Icon(Icons.videocam),
//             title: const Text('Record Video'),
//             onTap: () => Navigator.pop(context, 'camera_video'),
//           ),
//           ListTile(
//             leading: const Icon(Icons.photo_library),
//             title: const Text('Choose Photo'),
//             onTap: () => Navigator.pop(context, 'gallery_photo'),
//           ),
//           ListTile(
//             leading: const Icon(Icons.video_library),
//             title: const Text('Choose Video'),
//             onTap: () => Navigator.pop(context, 'gallery_video'),
//           ),
//         ]),
//       ),
//     );
//
//     if (choice == null) return;
//
//     XFile? file;
//     try {
//       if (choice == 'camera_photo')
//         file = await picker.pickImage(source: ImageSource.camera);
//       else if (choice == 'camera_video')
//         file = await picker.pickVideo(source: ImageSource.camera);
//       else if (choice == 'gallery_photo')
//         file = await picker.pickImage(source: ImageSource.gallery);
//       else if (choice == 'gallery_video')
//         file = await picker.pickVideo(source: ImageSource.gallery);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error picking media: $e')));
//       return;
//     }
//     if (file == null) return;
//
//     // Upload logic here:
//     try {
//       final uri = Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
//       var request = http.MultipartRequest('POST', uri);
//       request.files.add(await http.MultipartFile.fromPath('file', file.path));
//       request.fields['osm_way_id'] = road['osm_id'].toString();
//       request.fields['street_name'] = road['name'] ?? '';
//       request.fields['latitude'] = (road['points'][0] as LatLng).latitude.toString();
//       request.fields['longitude'] = (road['points'][0] as LatLng).longitude.toString();
//       request.fields['survey_date'] = DateTime.now().toIso8601String();
//
//       final response = await request.send();
//       final responseBody = await response.stream.bytesToString();
//
//       if (response.statusCode == 200) {
//         final responseData = jsonDecode(responseBody);
//         final taskId = responseData['task_id'];
//         if (taskId != null) {
//           _pollProcessingStatus(taskId);
//           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Upload successful, processing started')));
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Upload succeeded but no task ID returned')));
//         }
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload failed: HTTP ${response.statusCode}')));
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Upload error: $e')));
//     }
//   }
//
//   void _pollProcessingStatus(String taskId) {
//     Timer.periodic(const Duration(seconds: 1), (timer) async {
//       try {
//         final res = await http.get(Uri.parse('https://pothole-detection-zj7l.onrender.com/status/$taskId'));
//         if (res.statusCode == 200) {
//           final mapData = jsonDecode(res.body);
//
//           setState(() {
//             if (mapData['status'] != null) {
//              String _processingStatus = mapData['status'];
//             }
//           });
//
//           if (mapData['status'] == 'completed') {
//             timer.cancel();
//             final result = mapData['result'];
//             if (result != null && result['osm_way_id'] != null) {
//               setState(() {
//                 for (var road in _roads) {
//                   if (road['osm_id'] == result['osm_way_id']) {
//                     road['potholecount'] = result['pothole_count'] ?? 0;
//                     final severity = result['severity'] ?? {};
//                     if ((severity['high'] ?? 0) > 0 || (result['pothole_count'] ?? 0) > 5) {
//                       road['severity'] = "high";
//                     } else if ((severity['medium'] ?? 0) > 0 || (result['pothole_count'] ?? 0) > 2) {
//                       road['severity'] = "moderate";
//                     } else if ((result['pothole_count'] ?? 0) > 0) {
//                       road['severity'] = "low";
//                     } else {
//                       road['severity'] = "none";
//                     }
//                     road['details'] = {
//                       'breakdown': severity,
//                       'analytics': result['processing_stats'] ?? {},
//                     };
//                     break;
//                   }
//                 }
//               });
//               _showProcessingResults(result);
//               _refreshRoads();
//             }
//           } else if (mapData['status'] == 'error') {
//             timer.cancel();
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Processing error: ${mapData['message'] ?? 'Unknown error'}')));
//           }
//         } else {
//           timer.cancel();
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to get status from server')));
//         }
//       } catch (e) {
//         timer.cancel();
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error polling status: $e')));
//       }
//     });
//   }
//
//   void _showProcessingResults(Map<String, dynamic> result) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('Detection Results'),
//         content: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Street: ${result['street_name'] ?? 'Unknown'}'),
//               const SizedBox(height: 8),
//               Text('Total Potholes: ${result['pothole_count'] ?? 0}', style: const TextStyle(fontWeight: FontWeight.bold)),
//               const SizedBox(height: 8),
//               const Text('Severity:', style: TextStyle(fontWeight: FontWeight.bold)),
//               if (result['severity'] != null) ...[
//                 Text('  • High: ${result['severity']['high'] ?? 0}'),
//                 Text('  • Medium: ${result['severity']['medium'] ?? 0}'),
//                 Text('  • Low: ${result['severity']['low'] ?? 0}'),
//               ],
//               const SizedBox(height: 8),
//               if (result['processing_stats'] != null) ...[
//                 const Text('Processing Stats:', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('  • Frames Processed: ${result['processing_stats']['frames_processed'] ?? 0}'),
//                 Text('  • Total Frames: ${result['processing_stats']['total_frames'] ?? 0}'),
//               ]
//             ],
//           ),
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text('OK')),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final tileUrl = _mapTypes[_selectedMapType]!;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Smart Pothole Map'),
//         backgroundColor: Colors.blueGrey,
//         centerTitle: true,
//       ),
//       body: Stack(
//         children: [
//           FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               center: _userLocation ?? LatLng(18.5204, 73.8567),
//               zoom: 16,
//               maxZoom: 18,
//               onPositionChanged: (pos, hasGesture) {
//                 if (hasGesture) {
//                   if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
//                   _debounceTimer = Timer(const Duration(milliseconds: 800), () {
//                     _refreshRoads();
//                   });
//                 }
//                 if (_navigationStarted && _userLocation != null) {
//                   _checkHazards(_userLocation!);
//                 }
//               },
//               onTap: (tapPos, latlng) {
//                 for (int i = 0; i < _roads.length; i++) {
//                   if (_isPointNearPolyline(latlng, _roads[i]['points'], 20)) {
//                     setState(() => _selectedRoadIndex = i);
//                     _showRoadCard(_roads[i]);
//                     break;
//                   }
//                 }
//               },
//             ),
//             children: [
//               TileLayer(
//                 urlTemplate: tileUrl,
//                 userAgentPackageName: "pothole_app",
//               ),
//               if (_selectedMapType == 'Satellite')
//                 // TileLayer(
//                 //   urlTemplate:
//                 //   'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
//                 //   opacity: 0.8,
//                 // ),
//                 Opacity(
//                   opacity: 0.8,
//                   child: TileLayer(urlTemplate:
//                        'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',)
//                 ),
//
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(
//                   polylines: [
//                     Polyline(
//                       points: _routePoints,
//                       strokeWidth: 5,
//                       color: Colors.blueAccent,
//                     ),
//                   ],
//                 ),
//               PolylineLayer(
//                 polylines: _roads.map((road) {
//                   Color lineColor = Colors.green;
//                   final severity = road['severity'] ?? 'low';
//                   if (severity == 'high') lineColor = Colors.red;
//                   else if (severity == 'moderate') lineColor = Colors.orange;
//                   else if (severity == 'low') lineColor = Colors.yellow;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth:
//                     _selectedRoadIndex == _roads.indexOf(road) ? 8 : 6,
//                     color: lineColor,
//                   );
//                 }).toList(),
//               ),
//               MarkerLayer(
//                 markers: [
//                   if (_userLocation != null)
//                     Marker(
//                       point: _userLocation!,
//                       width: 40,
//                       height: 40,
//                       child: const Icon(Icons.my_location,
//                           color: Colors.blue, size: 36),
//                     ),
//                   ..._roads
//                       .where((r) => (r['potholecount'] ?? 0) > 0)
//                       .map(
//                         (road) => Marker(
//                       point: LatLng(
//                           (road['points'][0] as LatLng).latitude +
//                               ((road['points'].last.latitude -
//                                   (road['points'][0] as LatLng)
//                                       .latitude) /
//                                   2),
//                           (road['points'][0] as LatLng).longitude +
//                               ((road['points'].last.longitude -
//                                   (road['points'][0] as LatLng)
//                                       .longitude) /
//                                   2)),
//                       width: 40,
//                       height: 40,
//                       child: GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             _selectedRoadIndex = _roads.indexOf(road);
//                           });
//                           _showRoadCard(road);
//                         },
//                         child: Icon(
//                           road['severity'] == 'high'
//                               ? Icons.warning_rounded
//                               : road['severity'] == 'moderate'
//                               ? Icons.error_outline
//                               : Icons.check_circle_rounded,
//                           color: road['severity'] == 'high'
//                               ? Colors.red
//                               : road['severity'] == 'moderate'
//                               ? Colors.orange
//                               : Colors.yellow,
//                           size: 36,
//                         ),
//                       ),
//                     ),
//                   )
//                       .toList()
//                 ],
//               ),
//             ],
//           ),
//           Positioned(
//               top: 56,
//               left: 24,
//               right: 24,
//               child: Column(
//                 children: [
//                   _buildInputField(_sourceController, 'Source Location', (pos) {
//                     setState(() {
//                       _source = pos;
//                       _followUser = false;
//                       _navigationStarted = false;
//                       _routePoints.clear();
//                     });
//                   }),
//                   const SizedBox(height: 8),
//                   _buildInputField(_destinationController, 'Destination Location',
//                           (pos) {
//                         setState(() {
//                           _destination = pos;
//                           _followUser = false;
//                           _navigationStarted = false;
//                           _routePoints.clear();
//                         });
//                       }),
//                   const SizedBox(height: 8),
//                   ElevatedButton(
//                     onPressed: () {
//                       if (_source != null && _destination != null) {
//                         getRoute(_source!, _destination!);
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//                             content:
//                             Text('Please enter both source and destination')));
//                       }
//                     },
//                     child: const Text('Start Navigation'),
//                   )
//                 ],
//               )),
//           if (_navigationStarted && _userLocation != null)
//             Positioned(
//               bottom: 24,
//               left: 24,
//               right: 24,
//               child: Container(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                 decoration: BoxDecoration(
//                     color: Colors.red.shade700,
//                     borderRadius: BorderRadius.circular(8)),
//                 child: Text(
//                   'Navigating...\nCurrent location: ${_userLocation!.latitude.toStringAsFixed(5)}, ${_userLocation!.longitude.toStringAsFixed(5)}',
//                   style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white),
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         heroTag: 'btn_locate',
//         child: const Icon(Icons.my_location),
//         onPressed: () {
//           if (_userLocation != null) {
//             _mapController.move(_userLocation!, 17);
//             _followUser = true;
//           }
//         },
//       ),
//     );
//   }
// }
//
