// // tanishk pro working
// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:collection/collection.dart'; // add this import

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class MapScreen extends StatefulWidget {
//   const MapScreen({Key? key}) : super(key: key);

//   @override
//   State<MapScreen> createState() => _MapScreenState();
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
//   String _processingStatus = '';
//   String? _currentTaskId;

//   final Map<String, String> _mapTypes = {
//     "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//     "Satellite":
//         "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
//     "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
//   };

//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _initLocationAndSearch();
//   }

//   Future<void> getRoute(LatLng from, LatLng to) async {
//     final String apiKey = _orsKey;
//     final url =
//         'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${from.longitude},${from.latitude}&end=${to.longitude},${to.latitude}';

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

//   Future<void> _initLocationAndSearch() async {
//     await _getUserLocationLive();
//     await _loadSearchHistory();
//   }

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
//         return LatLng(
//             double.parse(results[0]['lat']), double.parse(results[0]['lon']));
//       }
//     }
//     return null;
//   }

//   // Future<void> _refreshRoads() async {
//   //   final bounds = _mapController.camera.visibleBounds;
//   //   if (bounds != null) {
//   //     final roads = await fetchRoads(bounds);
//   //     setState(() => _roads = roads);
//   //   }
//   // }
//   Future<void> _refreshRoads() async {
//     final bounds = _mapController.camera.visibleBounds;
//     if (bounds != null) {
//       final fetchedRoads = await fetchRoads(bounds);

//       for (var road in fetchedRoads) {
//         Map<String, dynamic>? oldRoad = _roads.firstWhereOrNull(
//           (r) => r['osm_id'] == road['osm_id'],
//         );
//         if (oldRoad != null) {
//           road['potholecount'] = oldRoad['potholecount'] ?? 0;
//           road['severity'] = oldRoad['severity'] ?? 'low';
//           road['details'] = oldRoad['details'] ?? {};
//         }
//       }

//       setState(() => _roads = fetchedRoads);
//     }
//   }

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
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//                 leading: const Icon(Icons.camera_alt),
//                 title: const Text('Take Photo'),
//                 onTap: () => Navigator.pop(context, 'camera_photo')),
//             ListTile(
//                 leading: const Icon(Icons.videocam),
//                 title: const Text('Record Video'),
//                 onTap: () => Navigator.pop(context, 'camera_video')),
//             ListTile(
//                 leading: const Icon(Icons.photo_library),
//                 title: const Text('Choose Photo from Gallery'),
//                 onTap: () => Navigator.pop(context, 'gallery_photo')),
//             ListTile(
//                 leading: const Icon(Icons.video_library),
//                 title: const Text('Choose Video from Gallery'),
//                 onTap: () => Navigator.pop(context, 'gallery_video')),
//           ],
//         ));
//       },
//     );

//     if (choice == null) return;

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

//     setState(() {
//       _isProcessingVideo = true;
//       _uploadProgress = 0;
//       _processingStatus = "Uploading...";
//     });

//     try {
//       final uri =
//           Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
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
//           _pollProcessingStatus(taskId);
//         } else {
//           setState(() => _isProcessingVideo = false);
//           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//               content: Text('Upload complete but no processing task found')));
//         }
//       } else {
//         setState(() => _isProcessingVideo = false);
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//             content: Text('Upload failed with code ${response.statusCode}')));
//       }
//     } catch (e) {
//       setState(() => _isProcessingVideo = false);
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Upload error: $e')));
//     }
//   }

//   void _pollProcessingStatus(String taskId) {
//     const pollingInterval = Duration(seconds: 1);

//     Timer.periodic(pollingInterval, (timer) async {
//       try {
//         final statusResponse = await http.get(Uri.parse(
//             'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
//         if (statusResponse.statusCode == 200) {
//           final statusData = jsonDecode(statusResponse.body);
//           final String status = statusData['status'];
//           final int progress = statusData['progress'] ?? 0;

//           setState(() {
//             _uploadProgress = progress / 100;
//             _processingStatus = status;
//           });

//           if (status == 'completed' || status == 'error') {
//             timer.cancel();
//             setState(() => _isProcessingVideo = false);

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
//                 const Text('Severity:',
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 if (result['severity'] != null) ...[
//                   Text('  • High: ${result['severity']['high'] ?? 0}'),
//                   Text('  • Medium: ${result['severity']['medium'] ?? 0}'),
//                   Text('  • Low: ${result['severity']['low'] ?? 0}'),
//                 ],
//                 const SizedBox(height: 8),
//                 if (result['processing_stats'] != null) ...[
//                   const Text('Processing Stats:',
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                   Text(
//                       '  • Frames Processed: ${result['processing_stats']['frames_processed'] ?? 0}'),
//                   Text(
//                       '  • Total Frames: ${result['processing_stats']['total_frames'] ?? 0}'),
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

//   void _showRoadCard(Map<String, dynamic> road) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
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
//                           ? Icons.error_outline_rounded
//                           : road['severity'] == 'low'
//                               ? Icons.check_circle_rounded
//                               : Icons.verified_rounded,
//                   color: road['severity'] == 'high'
//                       ? Colors.red
//                       : road['severity'] == 'moderate'
//                           ? Colors.orange
//                           : road['severity'] == 'low'
//                               ? Colors.yellow
//                               : Colors.green,
//                   size: 32,
//                 ),
//                 const SizedBox(width: 12),
//                 Text(road['name'] ?? "Unnamed road",
//                     style:
//                         TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//                 const Spacer(),
//                 Chip(
//                   label: Text('${road['severity']}'.toUpperCase(),
//                       style: TextStyle(color: Colors.white)),
//                   backgroundColor: road['severity'] == 'high'
//                       ? Colors.red
//                       : road['severity'] == 'moderate'
//                           ? Colors.orange
//                           : road['severity'] == 'low'
//                               ? Colors.yellow
//                               : Colors.green,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text("Potholes: ${road['potholecount']}"),
//             if (road['details'] is Map &&
//                 (road['details']['breakdown'] ?? {}).isNotEmpty)
//               Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                 const SizedBox(height: 6),
//                 Text("Breakdown: ${road['details']['breakdown'].toString()}"),
//                 if (road['details']['analytics'] != null)
//                   Text("Analytics: ${road['details']['analytics'].toString()}")
//               ]),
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
//               border:
//                   OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             ),
//           );
//         },
//       ),
//     );
//   }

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
//             shape: const RoundedRectangleBorder(
//                 borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
//             builder: (_) => Padding(
//               padding: const EdgeInsets.all(18),
//               child: Wrap(
//                 children: _mapTypes.keys
//                     .map((t) => ListTile(
//                           leading: Icon(t == 'Default'
//                               ? Icons.map
//                               : t == 'Satellite'
//                                   ? Icons.satellite
//                                   : Icons.terrain),
//                           title: Text(t),
//                           trailing: (_selectedMapType == t)
//                               ? const Icon(Icons.check, color: Colors.blue)
//                               : null,
//                           onTap: () {
//                             setState(() => _selectedMapType = t);
//                             Navigator.pop(context);
//                           },
//                         ))
//                     .toList(),
//               ),
//             ),
//           );
//         },
//         child: const Icon(Icons.layers, color: Colors.deepPurple),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final tileUrl = _mapTypes[_selectedMapType]!;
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
//                 center: _userLocation ?? LatLng(18.51553, 73.85827),
//                 zoom: 16,
//                 maxZoom: 18.0,
//                 onMapEvent: (e) async {
//                   if (e is MapEventMoveEnd) await _refreshRoads();
//                 },
//                 onTap: (tapPos, tapLatLng) {
//                   for (int i = 0; i < _roads.length; i++) {
//                     if (_isPointNearPolyline(
//                         tapLatLng, _roads[i]["points"], 20)) {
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
//                       child: const Icon(Icons.my_location,
//                           color: Colors.blue, size: 36),
//                     ),
//                   ],
//                 ),
//               if (_routePoints.isNotEmpty)
//                 PolylineLayer(
//                   polylines: [
//                     Polyline(
//                         points: _routePoints,
//                         strokeWidth: 4,
//                         color: Colors.blue),
//                   ],
//                 ),
//               PolylineLayer(
//                 polylines: _roads.map((road) {
//                   Color color = Colors.green;
//                   if (road['severity'] == 'high')
//                     color = Colors.red;
//                   else if (road['severity'] == 'moderate')
//                     color = Colors.orange;
//                   else if (road['severity'] == 'low')
//                     color = Colors.yellow;
//                   else
//                     color = Colors.green;
//                   return Polyline(
//                     points: List<LatLng>.from(road['points']),
//                     strokeWidth: _selectedRoadIndex != null &&
//                             _roads.indexOf(road) == _selectedRoadIndex
//                         ? 8
//                         : 6,
//                     color: color,
//                   );
//                 }).toList(),
//               ),
//               MarkerLayer(
//                 markers: _roads
//                     .where((road) => (road['potholecount'] ?? 0) > 0)
//                     .map((road) {
//                   final points = List<LatLng>.from(road['points']);
//                   final center = LatLng(
//                     (points.first.latitude + points.last.latitude) / 2,
//                     (points.first.longitude + points.last.longitude) / 2,
//                   );
//                   Color markerColor = Colors.green;
//                   if (road['severity'] == 'high')
//                     markerColor = Colors.red;
//                   else if (road['severity'] == 'moderate')
//                     markerColor = Colors.orange;
//                   else if (road['severity'] == 'low')
//                     markerColor = Colors.yellow;
//                   else
//                     markerColor = Colors.green;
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
//                                 ? Icons.error_outline
//                                 : road['severity'] == 'low'
//                                     ? Icons.check_circle
//                                     : Icons.verified,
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
//                 _buildSearchField(_sourceController, 'Enter source location',
//                     (pos) {
//                   setState(() => _source = pos);
//                   if (_source != null && _destination != null)
//                     getRoute(_source!, _destination!);
//                 }),
//                 const SizedBox(height: 8),
//                 _buildSearchField(_destinationController, 'Enter destination',
//                     (pos) {
//                   setState(() => _destination = pos);
//                   if (_source != null && _destination != null)
//                     getRoute(_source!, _destination!);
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
// // }
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_fonts/google_fonts.dart';

// class CameraMapScreen extends StatefulWidget {
//   const CameraMapScreen({super.key});

//   @override
//   State<CameraMapScreen> createState() => _CameraMapScreenState();
// }

// class _CameraMapScreenState extends State<CameraMapScreen>
//     with TickerProviderStateMixin {
//   // Camera states
//   File? _capturedMedia;
//   bool _isVideo = false;
//   bool _previewing = false;
//   bool _isFrontCamera = false;
//   bool _isNightMode = false;
//   bool _isRecording = false;
//   bool _flashOn = false;

//   String _detectedResult = '';
//   List<DetectionBox> _detectedBoxes = [];
//   int _totalPotholes = 0;

//   // Hazard type and annotation UI
//   final List<String> _hazardTypes = [
//     'Pothole',
//     'Speed Breaker',
//     'Reflector',
//     'Lane Marking',
//     'Other'
//   ];
//   String _selectedHazardType = 'Pothole';
//   TextEditingController _otherHazardController = TextEditingController();
//   double _severity = 0.5; // low=0, med=0.5, high=1
//   TextEditingController _notesController = TextEditingController();

//   // Map states
//   late MapController _mapController;
//   LatLng? _userLocation;
//   List<Marker> _hazardMarkers = [];

//   // UI verbiage and colors
//   final faintBlue = const Color(0xFFE0F0FF);
//   final lightBlue = const Color(0xFFDAEBFF);
//   final navyText = const Color(0xFF222B45);

//   final ImagePicker _picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();
//     _mapController = MapController();
//     _initializeLocation();
//   }

//   Future<void> _initializeLocation() async {
//     LocationPermission permission = await Geolocator.requestPermission();
//     if (permission == LocationPermission.deniedForever) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//           content: Text("Location permissions are permanently denied.")));
//       return;
//     }
//     final position = await Geolocator.getCurrentPosition();
//     setState(() {
//       _userLocation = LatLng(position.latitude, position.longitude);
//     });
//   }

//   // Open camera to capture photo
//   Future<void> _captureImage() async {
//     final XFile? file = await _picker.pickImage(
//       source: ImageSource.camera,
//       preferredCameraDevice:
//           _isFrontCamera ? CameraDevice.front : CameraDevice.rear,
//     );
//     if (file != null) {
//       setState(() {
//         _capturedMedia = File(file.path);
//         _isVideo = false;
//         _previewing = true;
//         _detectedResult = '';
//         _detectedBoxes.clear();
//         _totalPotholes = 1; // Simulated result
//       });
//       // BACKEND: Call API to detect potholes in image and update results + boxes + severity here.
//     }
//   }

//   // Upload from gallery
//   Future<void> _pickFromGallery() async {
//     final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
//     if (file != null) {
//       setState(() {
//         _capturedMedia = File(file.path);
//         _isVideo = false;
//         _previewing = true;
//         _detectedResult = '';
//         _detectedBoxes.clear();
//         _totalPotholes = 1; // Simulated
//       });
//       // BACKEND: Call detection on uploaded image
//     }
//   }

//   // Video capture (feature UI only, not hooked to backend/video saving)
//   Future<void> _recordVideo() async {
//     final XFile? file = await _picker.pickVideo(source: ImageSource.camera);
//     if (file != null) {
//       setState(() {
//         _capturedMedia = File(file.path);
//         _isVideo = true;
//         _previewing = true;
//         _detectedResult = '';
//         _detectedBoxes.clear();
//         _totalPotholes = 2; // Simulated result
//       });
//       // BACKEND: Run video frame detection/upload logic
//     }
//   }

//   void _confirmCapture() {
//     // BACKEND: Save/upload file, annotation, location, notes here!
//     // Add marker to map
//     if (_userLocation != null) {
//       setState(() {
//         _hazardMarkers.add(
//           Marker(
//             point: _userLocation!,
//             width: 48,
//             height: 48,
//             child: Icon(
//               Icons.warning,
//               color: _getMarkerColor(_severity),
//               size: 46,
//               semanticLabel: "Pothole Level ${_getSeverityLabel(_severity)}",
//             ),
//           ),
//         );
//         _previewing = false;
//         _capturedMedia = null;
//         _notesController.clear();
//         _otherHazardController.clear();
//         _severity = 0.5;
//         _detectedResult = '';
//         _totalPotholes = 0;
//       });
//     }
//     ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Hazard capture confirmed! Marker added.")));
//   }

//   void _retakeCapture() {
//     setState(() {
//       _previewing = false;
//       _capturedMedia = null;
//       _notesController.clear();
//       _otherHazardController.clear();
//       _severity = 0.5;
//       _detectedResult = '';
//       _totalPotholes = 0;
//     });
//   }

//   // Helper: marker color by severity
//   Color _getMarkerColor(double severity) {
//     if (severity >= 0.8) return Colors.red;
//     if (severity >= 0.4) return Colors.orange;
//     return Colors.yellow.shade700;
//   }

//   // Helper: convert severity to label
//   String _getSeverityLabel(double severity) {
//     if (severity >= 0.8) return "High";
//     if (severity >= 0.4) return "Medium";
//     return "Low";
//   }

//   // Build detection overlay (simulate with a red box for now if available)
//   Widget _buildDetectionOverlay(BoxConstraints constraints) {
//     if (_capturedMedia == null || _detectedBoxes.isEmpty)
//       return SizedBox.shrink();
//     return Stack(
//       children: _detectedBoxes.map((box) {
//         final left = box.xMin * constraints.maxWidth;
//         final top = box.yMin * constraints.maxHeight;
//         final width = (box.xMax - box.xMin) * constraints.maxWidth;
//         final height = (box.yMax - box.yMin) * constraints.maxHeight;
//         return Positioned(
//           left: left,
//           top: top,
//           width: width,
//           height: height,
//           child: Container(
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.red, width: 2),
//               borderRadius: BorderRadius.circular(8),
//               color: Colors.red.withOpacity(0.12),
//             ),
//             child: Align(
//               alignment: Alignment.topLeft,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 color: Colors.red,
//                 child: Text(
//                   '${box.label} ${(box.confidence * 100).toStringAsFixed(1)}%',
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: isDark ? Colors.black : lightBlue,
//         title: Text("Pothole Capture & Map",
//             style: GoogleFonts.poppins(
//                 color: navyText, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios, color: navyText),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         actions: [
//           IconButton(
//             tooltip: "Switch Camera",
//             icon: Icon(_isFrontCamera ? Icons.camera_rear : Icons.camera_front,
//                 color: Colors.deepOrange),
//             onPressed: () => setState(() => _isFrontCamera = !_isFrontCamera),
//           ),
//           IconButton(
//             tooltip: _flashOn ? "Flash On" : "Flash Off",
//             icon: Icon(_flashOn ? Icons.flash_on : Icons.flash_off,
//                 color: Colors.orange),
//             onPressed: () => setState(() => _flashOn = !_flashOn),
//           ),
//           IconButton(
//             tooltip: "Gallery Upload",
//             icon: Icon(Icons.image, color: navyText),
//             onPressed: _pickFromGallery,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Camera preview area with overlay
//           Expanded(
//             flex: 3,
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 color: faintBlue.withOpacity(0.25),
//                 borderRadius: BorderRadius.circular(22),
//                 boxShadow: [
//                   BoxShadow(color: faintBlue.withOpacity(0.5), blurRadius: 12)
//                 ],
//               ),
//               child: Stack(
//                 children: [
//                   if (_capturedMedia == null)
//                     Center(
//                       child: Icon(Icons.camera_alt_outlined,
//                           size: 90, color: Colors.deepOrange.shade200),
//                     )
//                   else if (_isVideo)
//                     Center(
//                         child: Icon(Icons.videocam,
//                             size: 60, color: Colors.deepOrange))
//                   else
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(22),
//                       child: Image.file(_capturedMedia!,
//                           width: double.infinity, fit: BoxFit.cover),
//                     ),
//                   // Guide overlay
//                   Positioned.fill(
//                     child: IgnorePointer(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           border: Border.all(
//                               color: faintBlue.withOpacity(0.7), width: 3),
//                           borderRadius: BorderRadius.circular(21),
//                         ),
//                       ),
//                     ),
//                   ),
//                   // Detection overlays (UI only)
//                   if (_capturedMedia != null)
//                     LayoutBuilder(
//                         builder: (context, constraints) =>
//                             _buildDetectionOverlay(constraints)),
//                   // Camera action buttons (bottom)
//                   if (!_previewing)
//                     Positioned(
//                       bottom: 16,
//                       left: 0,
//                       right: 0,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           // Video Record button
//                           IconButton(
//                             icon: Icon(Icons.videocam,
//                                 color: Colors.deepPurple, size: 38),
//                             tooltip: 'Record Video',
//                             onPressed: _recordVideo,
//                           ),
//                           // Capture
//                           GestureDetector(
//                             onTap: _captureImage,
//                             child: Container(
//                               width: 70,
//                               height: 70,
//                               decoration: BoxDecoration(
//                                 color: Colors.deepOrange,
//                                 shape: BoxShape.circle,
//                                 boxShadow: [
//                                   BoxShadow(
//                                       color: Colors.deepOrange.withOpacity(0.3),
//                                       blurRadius: 10)
//                                 ],
//                               ),
//                               child: Center(
//                                   child: Icon(Icons.camera,
//                                       color: Colors.white, size: 34)),
//                             ),
//                           ),
//                           // Upload
//                           IconButton(
//                             icon: Icon(Icons.file_upload,
//                                 color: Colors.deepPurple, size: 38),
//                             tooltip: 'Upload Image/Video',
//                             onPressed: _pickFromGallery,
//                           ),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//           // Hazard type selector
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 6.0),
//             child: SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: _hazardTypes.map((type) {
//                   final selected = _selectedHazardType == type;
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 5),
//                     child: ChoiceChip(
//                       label: Text(type),
//                       selected: selected,
//                       selectedColor: Colors.deepOrange,
//                       backgroundColor: faintBlue,
//                       labelStyle: GoogleFonts.poppins(
//                           color: selected ? Colors.white : navyText,
//                           fontWeight: FontWeight.w600),
//                       onSelected: (val) =>
//                           setState(() => _selectedHazardType = type),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//           ),
//           if (_selectedHazardType == 'Other')
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: TextField(
//                 controller: _otherHazardController,
//                 decoration: InputDecoration(
//                   labelText: "Describe other hazard",
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//             ),
//           // Annotation / severity slider & notes
//           if (_previewing)
//             Card(
//               margin: const EdgeInsets.all(12),
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16)),
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text("Severity:",
//                             style: GoogleFonts.poppins(
//                                 fontWeight: FontWeight.bold)),
//                         Text(_getSeverityLabel(_severity),
//                             style: GoogleFonts.poppins(
//                                 fontWeight: FontWeight.bold,
//                                 color: _getMarkerColor(_severity))),
//                       ],
//                     ),
//                     Slider(
//                       value: _severity,
//                       onChanged: (val) => setState(() => _severity = val),
//                       divisions: 2,
//                       min: 0,
//                       max: 1,
//                       label: _getSeverityLabel(_severity),
//                     ),
//                     TextField(
//                       controller: _notesController,
//                       maxLines: 2,
//                       decoration: InputDecoration(
//                         labelText: "Notes/Description",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           // Confirm & Retake buttons after preview
//           if (_previewing)
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 32),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   ElevatedButton.icon(
//                     icon: Icon(Icons.check),
//                     label: Text("Confirm"),
//                     onPressed: _confirmCapture,
//                     style:
//                         ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                   ),
//                   OutlinedButton.icon(
//                     icon: Icon(Icons.refresh),
//                     label: Text("Retake"),
//                     onPressed: _retakeCapture,
//                   ),
//                 ],
//               ),
//             ),
//           // Map section
//           Expanded(
//             flex: 3,
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: FlutterMap(
//                 mapController: _mapController,
//                 options: MapOptions(
//                   center: _userLocation ?? LatLng(18.5204, 73.8567),
//                   zoom: 16,
//                   maxZoom: 18,
//                 ),
//                 children: [
//                   TileLayer(
//                     urlTemplate:
//                         "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                     userAgentPackageName: "com.example.potholeapp",
//                   ),
//                   if (_userLocation != null)
//                     MarkerLayer(
//                       markers: [
//                         Marker(
//                           point: _userLocation!,
//                           width: 40,
//                           height: 40,
//                           child: Icon(Icons.my_location,
//                               color: Colors.blue, size: 36),
//                         )
//                       ],
//                     ),
//                   MarkerLayer(markers: _hazardMarkers),
//                 ],
//               ),
//             ),
//           ),
//           // Summary panel
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Icon(Icons.warning, color: Colors.deepOrange, size: 32),
//                 const SizedBox(width: 10),
//                 Text(
//                   "Potholes Detected: $_totalPotholes",
//                   style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.bold, color: navyText),
//                 ),
//                 const Spacer(),
//                 Icon(Icons.cloud_upload, color: Colors.grey),
//                 Text(" Sync: Ready", style: GoogleFonts.poppins(fontSize: 12)),
//                 // BACKEND: update sync status
//               ],
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           if (_userLocation != null) {
//             _mapController.move(_userLocation!, 18);
//           }
//         },
//         tooltip: "Center to Current Location",
//         child: Icon(Icons.my_location),
//       ),
//     );
//   }
// }

// // Simulated detection box. Adjust as per API output
// class DetectionBox {
//   final double xMin, yMin, xMax, yMax;
//   final String label;
//   final double confidence;
//   DetectionBox(
//       this.xMin, this.yMin, this.xMax, this.yMax, this.label, this.confidence);
// }
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CameraMapScreen extends StatefulWidget {
  const CameraMapScreen({super.key});

  @override
  State<CameraMapScreen> createState() => _CameraMapScreenState();
}

class _CameraMapScreenState extends State<CameraMapScreen>
    with TickerProviderStateMixin {
  File? _capturedMedia;
  bool _isVideo = false;
  bool _previewing = false;
  bool _isFrontCamera = false;
  bool _isRecording = false;
  bool _flashOn = false;
  bool _loading = false;

  String _detectedResult = '';
  int _totalPotholes = 0;

  late MapController _mapController;
  LatLng? _userLocation;
  List<Marker> _hazardMarkers = [];
  List<Map<String, dynamic>> _potholeHistory = [];

  final faintBlue = const Color(0xFFE0F0FF);
  final lightBlue = const Color(0xFFDAEBFF);
  final navyText = const Color(0xFF222B45);

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _initializeLocation();
    _loadHistory();
  }

  Future<void> _initializeLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Location permission denied")));
      return;
    }
    final position = await Geolocator.getCurrentPosition();
    setState(() {
      _userLocation = LatLng(position.latitude, position.longitude);
    });
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('pothole_history');
    if (data != null) {
      final decoded = json.decode(data) as List;
      setState(() {
        _potholeHistory = List<Map<String, dynamic>>.from(decoded);
        _hazardMarkers = _potholeHistory.map((e) {
          return Marker(
            point: LatLng(e['lat'], e['lng']),
            width: 48,
            height: 48,
            child: Icon(Icons.warning, color: Colors.orangeAccent, size: 40),
          );
        }).toList();
      });
    }
  }

  Future<void> _saveToHistory(
      double lat, double lng, int count, String severity) async {
    final prefs = await SharedPreferences.getInstance();
    _potholeHistory.add({
      'lat': lat,
      'lng': lng,
      'count': count,
      'severity': severity,
      'time': DateTime.now().toIso8601String(),
    });
    await prefs.setString('pothole_history', json.encode(_potholeHistory));
  }

  Future<void> _captureImage() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.camera);
    if (file != null) {
      setState(() {
        _capturedMedia = File(file.path);
        _isVideo = false;
        _previewing = true;
      });
    }
  }

  Future<void> _pickFromGallery() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        _capturedMedia = File(file.path);
        _isVideo = false;
        _previewing = true;
      });
    }
  }

  Future<void> _recordVideo() async {
    final XFile? file = await _picker.pickVideo(source: ImageSource.camera);
    if (file != null) {
      setState(() {
        _capturedMedia = File(file.path);
        _isVideo = true;
        _previewing = true;
      });
    }
  }

  Future<void> _uploadAndDetect() async {
    if (_capturedMedia == null || _userLocation == null) return;

    setState(() => _loading = true);
    try {
      final uri =
          Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
      var req = http.MultipartRequest('POST', uri);
      req.files
          .add(await http.MultipartFile.fromPath('file', _capturedMedia!.path));
      final res = await req.send();

      if (res.statusCode == 200) {
        final body = json.decode(await res.stream.bytesToString());
        final taskId = body['task_id'];

        await _pollProcessingStatus(taskId);
      } else {
        throw Exception('Upload failed');
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error uploading: $e")));
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _pollProcessingStatus(String taskId) async {
    String status = "processing";
    Map<String, dynamic>? result;

    while (status == "processing") {
      final statusRes = await http.get(Uri.parse(
          'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
      if (statusRes.statusCode == 200) {
        final data = json.decode(statusRes.body);
        status = data['status'];
        if (status == 'completed') result = data['result'];
      }
      await Future.delayed(const Duration(seconds: 3));
    }

    if (result != null && _userLocation != null) {
      final count = result['pothole_count'] ?? 0;
      final severity = _getSeverityFromResult(result['severity']);

      setState(() {
        _totalPotholes = count;
        _hazardMarkers.add(Marker(
          point: _userLocation!,
          width: 48,
          height: 48,
          child:
              Icon(Icons.warning, color: _getMarkerColor(severity), size: 46),
        ));
      });

      await _saveToHistory(
        _userLocation!.latitude,
        _userLocation!.longitude,
        count,
        severity,
      );

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Detected $count potholes ($severity severity)")));
    }
  }

  String _getSeverityFromResult(dynamic severityData) {
    if (severityData is Map) {
      int high = severityData['high'] ?? 0;
      if (high > 0) return "High";
      int med = severityData['medium'] ?? 0;
      if (med > 0) return "Medium";
    }
    return "Low";
  }

  Color _getMarkerColor(String severity) {
    switch (severity) {
      case "High":
        return Colors.red;
      case "Medium":
        return Colors.orange;
      default:
        return Colors.yellow.shade700;
    }
  }

  void _confirmCapture() async {
    await _uploadAndDetect();
    setState(() {
      _previewing = false;
      _capturedMedia = null;
    });
  }

  void _retakeCapture() {
    setState(() {
      _capturedMedia = null;
      _previewing = false;
      _totalPotholes = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : lightBlue,
        title: Text("Smart Pothole Map",
            style: GoogleFonts.poppins(
                color: navyText, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: faintBlue.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: _capturedMedia == null
                      ? Center(
                          child: Icon(Icons.camera_alt_outlined,
                              size: 90, color: Colors.deepOrange.shade200),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: _isVideo
                              ? const Icon(Icons.videocam,
                                  color: Colors.deepOrange, size: 60)
                              : Image.file(_capturedMedia!,
                                  width: double.infinity, fit: BoxFit.cover),
                        ),
                ),
              ),
              if (_previewing)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.check),
                        label: const Text("Confirm"),
                        onPressed: _confirmCapture,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                      ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.refresh),
                        label: const Text("Retake"),
                        onPressed: _retakeCapture,
                      ),
                    ],
                  ),
                ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      center: _userLocation ?? LatLng(18.5204, 73.8567),
                      zoom: 16,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                        userAgentPackageName: "com.example.potholeapp",
                      ),
                      MarkerLayer(markers: _hazardMarkers),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_loading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _captureImage,
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
