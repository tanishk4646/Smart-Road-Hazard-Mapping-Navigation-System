//working tanishk
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../services/api_service.dart';

// class CameraScreen extends StatefulWidget {
//   const CameraScreen({super.key});

//   @override
//   State<CameraScreen> createState() => _CameraScreenState();
// }

// class _CameraScreenState extends State<CameraScreen> {
//   File? _image;
//   String _result = '';

//   Future<void> pickImage() async {
//     final picked = await ImagePicker().pickImage(source: ImageSource.camera);
//     if (picked != null) {
//       setState(() => _image = File(picked.path));
//       final result = await ApiService.detectPothole(_image!);
//       setState(() => _result = result);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Detect Pothole')),
//       body: Column(
//         children: [
//           const SizedBox(height: 20),
//           ElevatedButton(onPressed: pickImage, child: const Text('Capture Image')),
//           const SizedBox(height: 20),
//           if (_image != null) Image.file(_image!, height: 200),
//           if (_result.isNotEmpty) Text('Result: $_result', style: const TextStyle(fontSize: 16)),
//         ],
//       ),
//     );
//   }
// }

// //mayur modify
// import 'dart:io';
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../services/api_service.dart';

// class CameraScreen extends StatefulWidget {
//   const CameraScreen({super.key});

//   @override
//   State<CameraScreen> createState() => _CameraScreenState();
// }

// class _CameraScreenState extends State<CameraScreen>
//     with SingleTickerProviderStateMixin {
//   File? _image;
//   String _result = '';
//   bool _isFrontCamera = false;
//   bool _isNightMode = false;
//   bool _isRecording = false;

//   final picker = ImagePicker();

//   // Simulated bounding boxes for UI overlay (replace with YOLOv4 output)
//   final List<DetectionBox> _detectedBoxes = [];

//   Future<void> pickImage() async {
//     final picked = await picker.pickImage(
//         source: ImageSource.camera,
//         preferredCameraDevice:
//             _isFrontCamera ? CameraDevice.front : CameraDevice.rear);
//     if (picked != null) {
//       setState(() {
//         _image = File(picked.path);
//         _result = '';
//         _detectedBoxes.clear();
//       });

//       final result = await ApiService.detectPothole(_image!);

//       // Simulate parsing returned detections:
//       // (You should replace this parsing logic by your actual ML output)
//       setState(() {
//         _result = result;
//         // Example bounding box added for demo:
//         _detectedBoxes.add(
//           DetectionBox(0.2, 0.3, 0.5, 0.6, 'Pothole', 0.87),
//         );
//       });
//     }
//   }

//   Widget _buildDetectionOverlay(BoxConstraints constraints) {
//     if (_image == null || _detectedBoxes.isEmpty) return const SizedBox();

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
//               border: Border.all(color: Colors.deepOrangeAccent, width: 3),
//               borderRadius: BorderRadius.circular(12),
//               color: Colors.deepOrangeAccent.withOpacity(0.2),
//             ),
//             child: Align(
//               alignment: Alignment.topLeft,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.deepOrangeAccent.withOpacity(0.8),
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(12),
//                     bottomRight: Radius.circular(12),
//                   ),
//                 ),
//                 child: Text(
//                   '${box.label} ${(box.confidence * 100).toStringAsFixed(1)}%',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w700,
//                     fontSize: 14,
//                     shadows: [
//                       Shadow(
//                         blurRadius: 4,
//                         color: Colors.black45,
//                         offset: const Offset(1, 1),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }

//   Future<void> toggleRecording() async {
//     setState(() {
//       _isRecording = !_isRecording;
//     });
//     // Hook into your actual video capture logic (optional)
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         centerTitle: true,
//         title: Text(
//           'Detect Pothole',
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//             color: isDark ? Colors.white : Colors.black87,
//           ),
//         ),
//         actions: [
//           IconButton(
//             tooltip: 'Toggle Front/Rear Camera',
//             onPressed: () => setState(() => _isFrontCamera = !_isFrontCamera),
//             icon: Icon(
//               _isFrontCamera ? Icons.camera_rear : Icons.camera_front,
//               size: 28,
//               color: Colors.deepOrange.shade400,
//             ),
//           ),
//           IconButton(
//             tooltip: 'Toggle Night Mode Filter',
//             onPressed: () => setState(() => _isNightMode = !_isNightMode),
//             icon: Icon(
//               Icons.nights_stay_outlined,
//               size: 28,
//               color:
//                   _isNightMode ? Colors.amber.shade400 : Colors.grey.shade400,
//             ),
//           ),
//         ],
//       ),
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: isDark
//                 ? [Colors.black87, Colors.grey.shade900]
//                 : [Colors.orange.shade50, Colors.deepOrange.shade100],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Camera preview with overlays in a card
//             Expanded(
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(24),
//                 child: Stack(
//                   fit: StackFit.expand,
//                   children: [
//                     _image == null
//                         ? Center(
//                             child: Icon(
//                               Icons.camera_alt_outlined,
//                               size: 120,
//                               color: Colors.deepOrange.shade200,
//                             ),
//                           )
//                         : ColorFiltered(
//                             colorFilter: _isNightMode
//                                 ? const ColorFilter.mode(
//                                     Colors.black54, BlendMode.multiply)
//                                 : const ColorFilter.mode(
//                                     Colors.transparent, BlendMode.multiply),
//                             child: Image.file(
//                               _image!,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                     if (_image != null)
//                       LayoutBuilder(
//                         builder: (context, constraints) =>
//                             _buildDetectionOverlay(constraints),
//                       ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 24),

//             // Mini-map preview card (placeholder)
//             Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20)),
//               elevation: 6,
//               shadowColor: Colors.deepOrangeAccent.withOpacity(0.3),
//               child: Container(
//                 height: 120,
//                 padding: const EdgeInsets.all(16),
//                 width: double.infinity,
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.map_outlined,
//                       size: 40,
//                       color: Colors.deepOrange.shade400,
//                     ),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: const [
//                           Text(
//                             'Current Location',
//                             style: TextStyle(
//                                 fontSize: 18, fontWeight: FontWeight.bold),
//                           ),
//                           Text(
//                             'Loading location...',
//                             style: TextStyle(fontSize: 14, color: Colors.grey),
//                           ),
//                         ],
//                       ),
//                     ),
//                     IconButton(
//                       tooltip: 'Refresh Location',
//                       onPressed: () {
//                         // Add location update function here
//                       },
//                       icon: Icon(
//                         Icons.refresh,
//                         color: Colors.deepOrange.shade400,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 24),

//             // Action buttons
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 // Capture Image Button
//                 ElevatedButton.icon(
//                   icon: const Icon(Icons.camera_alt, size: 26),
//                   label: const Text('Capture Image'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepOrange,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 24, vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(18),
//                     ),
//                     elevation: 8,
//                     textStyle: GoogleFonts.poppins(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   onPressed: pickImage,
//                 ),

//                 // Record Video Button
//                 ElevatedButton.icon(
//                   icon: Icon(
//                     _isRecording ? Icons.stop_circle : Icons.videocam,
//                     size: 26,
//                   ),
//                   label: Text(_isRecording ? 'Stop Recording' : 'Record Video'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor:
//                         _isRecording ? Colors.redAccent : Colors.deepOrange,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 24, vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(18),
//                     ),
//                     elevation: 8,
//                     textStyle: GoogleFonts.poppins(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   onPressed: toggleRecording,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // Result & Reporting Card
//             if (_result.isNotEmpty || _image != null)
//               Card(
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20)),
//                 elevation: 6,
//                 shadowColor: Colors.deepOrangeAccent.withOpacity(0.25),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 24,
//                     vertical: 20,
//                   ),
//                   child: Column(
//                     children: [
//                       if (_result.isNotEmpty)
//                         Text(
//                           'Detection Result:\n$_result',
//                           textAlign: TextAlign.center,
//                           style: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.deepOrange.shade700,
//                           ),
//                         ),
//                       const SizedBox(height: 12),
//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.report_problem_outlined),
//                         label: const Text('Report Issue to Authorities'),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.deepOrange.shade700,
//                           foregroundColor: Colors.white,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 20, vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(18),
//                           ),
//                           elevation: 6,
//                           textStyle: GoogleFonts.poppins(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                         onPressed: () {
//                           // Hook your reporting logic here (upload detection + image + GPS)
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DetectionBox {
//   final double xMin, yMin, xMax, yMax;
//   final String label;
//   final double confidence;

//   DetectionBox(
//       this.xMin, this.yMin, this.xMax, this.yMax, this.label, this.confidence);
// }
// //after adding featureimport 'dart:async';
// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:google_fonts/google_fonts.dart';

// // A combined screen for camera capture + map display for pothole app.

// class CameraMapScreen extends StatefulWidget {
//   const CameraMapScreen({super.key});

//   @override
//   State<CameraMapScreen> createState() => _CameraMapScreenState();
// }

// class _CameraMapScreenState extends State<CameraMapScreen>
//     with TickerProviderStateMixin {
//   // --- Camera States ---
//   File? _capturedImage;
//   bool _previewing = false;
//   bool _isFrontCamera = false;
//   bool _isNightMode = false;
//   bool _isRecording = false;
//   String _detectedResult = '';
//   List<DetectionBox> _detectedBoxes = [];
//   // Hazard selection
//   final List<String> _hazardTypes = [
//     'Pothole',
//     'Speed Breaker',
//     'Reflector',
//     'Lane Marking',
//     'Other'
//   ];
//   String _selectedHazardType = 'Pothole';
//   TextEditingController _otherHazardController = TextEditingController();
//   double _severity = 0.5;
//   TextEditingController _notesController = TextEditingController();

//   // --- Map States ---
//   late MapController _mapController;
//   LatLng? _userLocation;
//   bool _followUser = true;
//   List<Map<String, dynamic>> _roads = [];
//   int? _selectedRoadIndex;
//   List<Marker> _hazardMarkers = [];
//   List<Polyline> _roadPolylines = [];
//   List<LatLng> _routePoints = [];

//   // Map types
//   final Map<String, String> _mapTypes = {
//     "Default": "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//     "Satellite":
//         "https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",
//     "Terrain": "https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png",
//   };
//   String _selectedMapType = "Default";

//   // Controllers
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;

//   final ImagePicker _picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();

//     _mapController = MapController();
//     _fadeController =
//         AnimationController(vsync: this, duration: Duration(milliseconds: 900));
//     _fadeAnimation =
//         CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);

//     _initializeLocationAndData();
//   }

//   Future<void> _initializeLocationAndData() async {
//     await _initLocationTracking();
//     _fadeController.forward();
//     // Add fetch of existing hazards/roads here
//     await _fetchRoadsInView();
//   }

//   Future<void> _initLocationTracking() async {
//     LocationPermission permission = await Geolocator.requestPermission();
//     if (permission == LocationPermission.deniedForever) {
//       // Handle permission denied fully
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//           content: Text("Location permissions are permanently denied.")));
//       return;
//     }

//     Position position = await Geolocator.getCurrentPosition();
//     setState(() {
//       _userLocation = LatLng(position.latitude, position.longitude);
//     });

//     Geolocator.getPositionStream(
//       locationSettings: const LocationSettings(
//         accuracy: LocationAccuracy.high,
//         distanceFilter: 5,
//       ),
//     ).listen((pos) {
//       setState(() {
//         _userLocation = LatLng(pos.latitude, pos.longitude);
//         if (_followUser && _userLocation != null) {
//           _mapController.move(_userLocation!, _mapController.zoom);
//         }
//       });
//     });
//   }

//   void _switchMapType() {
//     List<String> keys = _mapTypes.keys.toList();
//     int currentIndex = keys.indexOf(_selectedMapType);
//     int nextIndex = (currentIndex + 1) % keys.length;
//     setState(() {
//       _selectedMapType = keys[nextIndex];
//     });
//   }

//   // Future<void> _fetchRoadsInView() async {
//   //   if (_mapController.ready) {
//   //     var bounds = _mapController.bounds;
//   //     if (bounds != null) {
//   //       // TODO: call API or Overpass here to fetch new roads in bounds
//   //       // For now simulate empty list
//   //       setState(() {
//   //         _roads = [];
//   //         // Or update roads list with fetched data
//   //       });
//   //     }
//   //   }
//   // }
//   Future<void> _fetchRoadsInView() async {
//     // Safely check if bounds exist before fetching data
//     try {
//       final bounds = _mapController.bounds;
//       if (bounds == null) {
//         // Bounds not available yet, can log or delay retry
//         return;
//       }

//       // Convert bounds to required format for API call (e.g. bounding box)
//       // var bbox = '${bounds.south},${bounds.west},${bounds.north},${bounds.east}';

//       // BACKEND: Call your API or Overpass to fetch roads within bounds here
//       // final fetchedRoads = await fetchRoadsAPI(bbox);

//       // For now simulate empty fetch/reset
//       setState(() {
//         _roads = [];
//         // Instead of empty, assign fetchedRoads if API available
//       });
//     } catch (e) {
//       // Map controller not ready or error occurred
//       debugPrint('Error fetching roads in view: $e');
//     }
//   }

//   Future<void> _pickImage() async {
//     final XFile? file = await _picker.pickImage(
//       source: ImageSource.camera,
//       preferredCameraDevice:
//           _isFrontCamera ? CameraDevice.front : CameraDevice.rear,
//     );
//     if (file != null) {
//       setState(() {
//         _capturedImage = File(file.path);
//         _previewing = true;
//         _detectedResult = '';
//         _detectedBoxes.clear();
//       });

//       // TODO: Backend call to detection API with _capturedImage & update _detectedResult and _detectedBoxes
//       setState(() {
//         _detectedResult = 'Pothole detected'; // mock
//         _detectedBoxes.add(DetectionBox(0.2, 0.3, 0.5, 0.6, 'Pothole', 0.87));
//       });
//     }
//   }

//   void _confirmCapture() {
//     // TODO: Backend upload of image + annotations + location + hazard type
//     setState(() {
//       _previewing = false;
//       _capturedImage = null;
//       _notesController.clear();
//       _otherHazardController.clear();
//       _severity = 0.5;
//       _selectedHazardType = 'Pothole';
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Capture confirmed. Data will be uploaded.")));
//     // TODO: after confirmation, update map markers accordingly
//   }

//   void _retakeCapture() {
//     setState(() {
//       _previewing = false;
//       _capturedImage = null;
//       _notesController.clear();
//       _otherHazardController.clear();
//       _severity = 0.5;
//       _selectedHazardType = 'Pothole';
//       _detectedBoxes.clear();
//       _detectedResult = '';
//     });
//   }

//   Widget _buildDetectionOverlay(BoxConstraints constraints) {
//     if (_capturedImage == null || _detectedBoxes.isEmpty)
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
//               border: Border.all(color: Colors.deepOrangeAccent, width: 3),
//               borderRadius: BorderRadius.circular(12),
//               color: Colors.deepOrangeAccent.withOpacity(0.2),
//             ),
//             child: Align(
//               alignment: Alignment.topLeft,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.deepOrangeAccent.withOpacity(0.8),
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(12),
//                     bottomRight: Radius.circular(12),
//                   ),
//                 ),
//                 child: Text(
//                   '${box.label} ${(box.confidence * 100).toStringAsFixed(1)}%',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w700,
//                     fontSize: 14,
//                     shadows: const [
//                       Shadow(
//                         blurRadius: 4,
//                         color: Colors.black45,
//                         offset: Offset(1, 1),
//                       ),
//                     ],
//                   ),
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
//     const faintBlue = Color(0xFFE0F0FF);
//     const lightBlue = Color(0xFFDAEBFF);
//     const navyText = Color(0xFF222B45);
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: isDark ? Colors.black : lightBlue,
//         title: Text(
//           "Pothole Capture & Map",
//           style: GoogleFonts.poppins(
//               color: navyText, fontWeight: FontWeight.bold, fontSize: 22),
//         ),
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
//             tooltip: "Toggle Night Mode",
//             icon: Icon(Icons.nights_stay_outlined,
//                 color: _isNightMode ? Colors.amber : Colors.grey),
//             onPressed: () => setState(() => _isNightMode = !_isNightMode),
//           ),
//           IconButton(
//             tooltip: "Map Type",
//             icon: Icon(Icons.layers, color: navyText),
//             onPressed: _switchMapType,
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(24),
//               child: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   _capturedImage == null
//                       ? Container(
//                           color: faintBlue.withOpacity(0.3),
//                           child: Center(
//                               child: Icon(
//                             Icons.camera_alt_outlined,
//                             size: 120,
//                             color: Colors.deepOrange.shade200,
//                           )),
//                         )
//                       : ColorFiltered(
//                           colorFilter: _isNightMode
//                               ? ColorFilter.mode(
//                                   Colors.black54, BlendMode.multiply)
//                               : ColorFilter.mode(
//                                   Colors.transparent, BlendMode.multiply),
//                           child: Image.file(_capturedImage!, fit: BoxFit.cover),
//                         ),
//                   Positioned.fill(
//                     child: IgnorePointer(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           border: Border.all(
//                               color: faintBlue.withOpacity(0.5), width: 2),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                       ),
//                     ),
//                   ),
//                   if (_capturedImage != null)
//                     LayoutBuilder(
//                         builder: (ctx, constraints) =>
//                             _buildDetectionOverlay(constraints)),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//           SizedBox(
//             height: 60,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: _hazardTypes.length,
//               itemBuilder: (ctx, idx) {
//                 final type = _hazardTypes[idx];
//                 bool isSelected = _selectedHazardType == type;
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 4),
//                   child: ChoiceChip(
//                     selectedColor: Colors.deepOrange,
//                     labelStyle: GoogleFonts.poppins(
//                         color: isSelected ? Colors.white : navyText),
//                     backgroundColor: faintBlue,
//                     label: Text(type),
//                     selected: isSelected,
//                     onSelected: (val) {
//                       setState(() => _selectedHazardType = type);
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//           if (_selectedHazardType == 'Other')
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: TextField(
//                 controller: _otherHazardController,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(),
//                   labelText: "Describe other hazard",
//                 ),
//                 maxLines: 2,
//               ),
//             ),
//           if (_previewing)
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Column(
//                   children: [
//                     Card(
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16)),
//                       elevation: 4,
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Column(
//                           children: [
//                             Text(
//                               "Severity: ${(_severity * 100).toInt()}%",
//                               style: GoogleFonts.poppins(
//                                   fontSize: 18, fontWeight: FontWeight.bold),
//                             ),
//                             Slider(
//                               value: _severity,
//                               onChanged: (val) =>
//                                   setState(() => _severity = val),
//                               min: 0,
//                               max: 1,
//                             ),
//                             TextField(
//                               controller: _notesController,
//                               maxLines: 3,
//                               decoration: InputDecoration(
//                                 labelText: 'Additional notes',
//                                 border: OutlineInputBorder(),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         ElevatedButton.icon(
//                           icon: Icon(Icons.check),
//                           label: Text("Confirm"),
//                           onPressed: _confirmCapture,
//                           style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.deepOrange),
//                         ),
//                         OutlinedButton.icon(
//                           icon: Icon(Icons.refresh),
//                           label: Text("Retake"),
//                           onPressed: _retakeCapture,
//                         ),
//                         OutlinedButton.icon(
//                           icon: Icon(Icons.cancel),
//                           label: Text("Cancel"),
//                           onPressed: () {
//                             setState(() {
//                               _previewing = false;
//                               _capturedImage = null;
//                               _detectedResult = '';
//                               _detectedBoxes.clear();
//                               _severity = 0.5;
//                               _notesController.clear();
//                               _otherHazardController.clear();
//                               _selectedHazardType = 'Pothole';
//                             });
//                           },
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           Expanded(
//             child: FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 center: _userLocation ?? LatLng(18.5204, 73.8567),
//                 zoom: 16,
//                 maxZoom: 18,
//                 onPositionChanged: (pos, hasGesture) {
//                   if (hasGesture) _fetchRoadsInView();
//                 },
//                 onTap: (tapPos, latLng) {
//                   for (var road in _roads) {
//                     if (_isPointNearPolyline(latLng, road["points"], 20)) {
//                       setState(() => _selectedRoadIndex = _roads.indexOf(road));
//                       _showRoadDetails(road);
//                       break;
//                     }
//                   }
//                 },
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate: _mapTypes[_selectedMapType]!,
//                   userAgentPackageName: "com.example.potholeapp",
//                 ),
//                 if (_userLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: _userLocation!,
//                         width: 40,
//                         height: 40,
//                         child: Icon(
//                           Icons.my_location,
//                           color: Colors.blue,
//                           size: 36,
//                         ),
//                       ),
//                     ],
//                   ),
//                 PolylineLayer(
//                   polylines: _roadPolylines,
//                 ),
//                 MarkerLayer(
//                   markers: _hazardMarkers,
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 60), // Add spacing for FABs etc if needed
//           _buildMapTypeButton(),
//           _buildLocationButtons(),
//           // Add floating buttons for voice command, help, etc.
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           if (_userLocation != null) {
//             _mapController.move(_userLocation!, 18);
//             setState(() => _followUser = true);
//           }
//         },
//         tooltip: "Center to Current Location",
//         child: Icon(Icons.my_location),
//       ),
//     );
//   }

//   Widget _buildMapTypeButton() {
//     return Positioned(
//       bottom: 90,
//       right: 16,
//       child: FloatingActionButton(
//         mini: true,
//         tooltip: "Change Map Layer",
//         onPressed: () {
//           List<String> types = _mapTypes.keys.toList();
//           int idx = types.indexOf(_selectedMapType);
//           int nextIdx = (idx + 1) % types.length;
//           setState(() {
//             _selectedMapType = types[nextIdx];
//           });
//         },
//         child: Icon(Icons.layers),
//       ),
//     );
//   }

//   Widget _buildLocationButtons() {
//     return Positioned(
//       bottom: 150,
//       right: 16,
//       child: FloatingActionButton(
//         mini: true,
//         tooltip: "Toggle Location Follow",
//         backgroundColor: _followUser ? Colors.deepOrange : Colors.grey,
//         onPressed: () {
//           setState(() {
//             _followUser = !_followUser;
//           });
//         },
//         child: Icon(_followUser ? Icons.gps_fixed : Icons.gps_not_fixed),
//       ),
//     );
//   }

//   bool _isPointNearPolyline(
//       LatLng point, List<LatLng> polyline, double thresholdMeters) {
//     final distance = Distance();
//     for (int i = 0; i < polyline.length - 1; i++) {
//       double dist =
//           _distanceToSegment(point, polyline[i], polyline[i + 1], distance);
//       if (dist < thresholdMeters) return true;
//     }
//     return false;
//   }

//   double _distanceToSegment(LatLng p, LatLng v, LatLng w, Distance distance) {
//     double l2 = distance(v, w) * distance(v, w);
//     if (l2 == 0.0) return distance(p, v);
//     double t = ((p.latitude - v.latitude) * (w.latitude - v.latitude) +
//             (p.longitude - v.longitude) * (w.longitude - v.longitude)) /
//         l2;
//     t = t.clamp(0, 1);
//     LatLng projection = LatLng(v.latitude + t * (w.latitude - v.latitude),
//         v.longitude + t * (w.longitude - v.longitude));
//     return distance(p, projection);
//   }

//   void _showRoadDetails(Map<String, dynamic> road) {
//     showModalBottomSheet(
//         context: context,
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//         builder: (context) {
//           return Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ListTile(
//                   leading: Icon(
//                       road['severity'] == 'high'
//                           ? Icons.warning_rounded
//                           : road['severity'] == 'moderate'
//                               ? Icons.error_outline
//                               : road['severity'] == 'low'
//                                   ? Icons.check_circle
//                                   : Icons.verified,
//                       color: road['severity'] == 'high'
//                           ? Colors.red
//                           : road['severity'] == 'moderate'
//                               ? Colors.orange
//                               : road['severity'] == 'low'
//                                   ? Colors.yellow
//                                   : Colors.green),
//                   title: Text(road['name'] ?? 'Unnamed Road'),
//                   trailing: Chip(
//                     label: Text(
//                       (road['severity'] ?? '').toString().toUpperCase(),
//                       style: const TextStyle(color: Colors.white),
//                     ),
//                     backgroundColor: road['severity'] == 'high'
//                         ? Colors.red
//                         : road['severity'] == 'moderate'
//                             ? Colors.orange
//                             : road['severity'] == 'low'
//                                 ? Colors.yellow
//                                 : Colors.green,
//                   ),
//                 ),
//                 Text('Potholes Count: ${road['potholecount'] ?? 0}'),
//                 const SizedBox(height: 10),
//                 ElevatedButton.icon(
//                   icon: const Icon(Icons.upload_file),
//                   label: const Text("Upload Media"),
//                   onPressed: () {
//                     // Implement media upload flow
//                     // Pass road details + location + media
//                   },
//                 ),
//               ],
//             ),
//           );
//         });
//   }
// }

// class DetectionBox {
//   final double xMin, yMin, xMax, yMax;
//   final String label;
//   final double confidence;

//   DetectionBox(
//       this.xMin, this.yMin, this.xMax, this.yMax, this.label, this.confidence);
// }
// //modify map screen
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
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class CameraMapScreen extends StatefulWidget {
  const CameraMapScreen({super.key});

  @override
  State<CameraMapScreen> createState() => _CameraMapScreenState();
}

class _CameraMapScreenState extends State<CameraMapScreen>
    with TickerProviderStateMixin {
  // Camera states
  File? _capturedMedia;
  bool _isVideo = false;
  bool _previewing = false;
  bool _isFrontCamera = false;
  bool _isNightMode = false;
  bool _isRecording = false;
  bool _flashOn = false;

  String _detectedResult = '';
  List<DetectionBox> _detectedBoxes = [];
  int _totalPotholes = 0;

  // Hazard type and annotation UI
  final List<String> _hazardTypes = [
    'Pothole',
    'Speed Breaker',
    'Reflector',
    'Lane Marking',
    'Other'
  ];
  String _selectedHazardType = 'Pothole';
  TextEditingController _otherHazardController = TextEditingController();
  double _severity = 0.5; // low=0, med=0.5, high=1
  TextEditingController _notesController = TextEditingController();

  // Map states
  late MapController _mapController;
  LatLng? _userLocation;
  List<Marker> _hazardMarkers = [];

  // UI colors
  final faintBlue = const Color(0xFFE0F0FF);
  final lightBlue = const Color(0xFFDAEBFF);
  final navyText = const Color(0xFF222B45);

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _initializeLocation();
  }

  Future<void> _initializeLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Location permissions are permanently denied.")));
      return;
    }
    final position = await Geolocator.getCurrentPosition();
    setState(() {
      _userLocation = LatLng(position.latitude, position.longitude);
    });
  }

  // ---------------------- BACKEND FUNCTIONS ------------------------

  Future<void> _uploadAndDetect(File file) async {
    try {
      final uri =
          Uri.parse('https://pothole-detection-zj7l.onrender.com/upload');
      final req = http.MultipartRequest('POST', uri);
      req.files.add(await http.MultipartFile.fromPath('file', file.path));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Uploading media for detection...")),
      );

      final response = await req.send();
      final resBody = await response.stream.bytesToString();
      final data = jsonDecode(resBody);

      if (response.statusCode == 200 && data['task_id'] != null) {
        final taskId = data['task_id'];
        _pollProcessingStatus(taskId);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to start detection process.")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error during upload: $e")),
      );
    }
  }

  Future<void> _pollProcessingStatus(String taskId) async {
    try {
      bool completed = false;
      while (!completed) {
        await Future.delayed(const Duration(seconds: 3));
        final statusResponse = await http.get(Uri.parse(
            'https://pothole-detection-zj7l.onrender.com/status/$taskId'));
        if (statusResponse.statusCode != 200) continue;

        final result = jsonDecode(statusResponse.body);
        final status = result['status'];
        if (status == 'completed') {
          completed = true;

          final potholeCount = result['pothole_count'] ?? 0;
          final severity = result['severity'] ?? {};
          final high = severity['high'] ?? 0;
          final medium = severity['medium'] ?? 0;
          final low = severity['low'] ?? 0;

          setState(() {
            _totalPotholes = potholeCount;
            _detectedResult =
                "Detected $potholeCount potholes (High: $high, Medium: $medium, Low: $low)";
          });

          if (_userLocation != null) {
            _hazardMarkers.add(Marker(
              point: _userLocation!,
              width: 48,
              height: 48,
              child: Icon(
                Icons.warning,
                color: _getMarkerColor(high > 0
                    ? 1.0
                    : medium > 0
                        ? 0.6
                        : 0.3),
                size: 46,
              ),
            ));
          }

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Detection complete: $_detectedResult")),
          );
        } else if (status == 'error') {
          completed = true;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Detection failed. Try again.")),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error checking status: $e")),
      );
    }
  }

  // ---------------------- CAMERA FUNCTIONS ------------------------

  Future<void> _captureImage() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice:
          _isFrontCamera ? CameraDevice.front : CameraDevice.rear,
    );
    if (file != null) {
      setState(() {
        _capturedMedia = File(file.path);
        _isVideo = false;
        _previewing = true;
        _detectedResult = '';
        _detectedBoxes.clear();
        _totalPotholes = 0;
      });
      await _uploadAndDetect(File(file.path)); // Backend integration
    }
  }

  Future<void> _pickFromGallery() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        _capturedMedia = File(file.path);
        _isVideo = false;
        _previewing = true;
        _detectedResult = '';
        _detectedBoxes.clear();
        _totalPotholes = 0;
      });
      await _uploadAndDetect(File(file.path)); // Backend integration
    }
  }

  Future<void> _recordVideo() async {
    final XFile? file = await _picker.pickVideo(source: ImageSource.camera);
    if (file != null) {
      setState(() {
        _capturedMedia = File(file.path);
        _isVideo = true;
        _previewing = true;
        _detectedResult = '';
        _detectedBoxes.clear();
        _totalPotholes = 0;
      });
      await _uploadAndDetect(File(file.path)); // Backend integration
    }
  }

  void _confirmCapture() {
    if (_userLocation != null) {
      setState(() {
        _hazardMarkers.add(
          Marker(
            point: _userLocation!,
            width: 48,
            height: 48,
            child: Icon(
              Icons.warning,
              color: _getMarkerColor(_severity),
              size: 46,
            ),
          ),
        );
        _previewing = false;
        _capturedMedia = null;
        _notesController.clear();
        _otherHazardController.clear();
        _severity = 0.5;
        _detectedResult = '';
        _totalPotholes = 0;
      });
    }
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Hazard capture confirmed! Marker added.")));
  }

  void _retakeCapture() {
    setState(() {
      _previewing = false;
      _capturedMedia = null;
      _notesController.clear();
      _otherHazardController.clear();
      _severity = 0.5;
      _detectedResult = '';
      _totalPotholes = 0;
    });
  }

  Color _getMarkerColor(double severity) {
    if (severity >= 0.8) return Colors.red;
    if (severity >= 0.4) return Colors.orange;
    return Colors.yellow.shade700;
  }

  String _getSeverityLabel(double severity) {
    if (severity >= 0.8) return "High";
    if (severity >= 0.4) return "Medium";
    return "Low";
  }

  Widget _buildDetectionOverlay(BoxConstraints constraints) {
    if (_capturedMedia == null || _detectedBoxes.isEmpty)
      return SizedBox.shrink();
    return Stack(
      children: _detectedBoxes.map((box) {
        final left = box.xMin * constraints.maxWidth;
        final top = box.yMin * constraints.maxHeight;
        final width = (box.xMax - box.xMin) * constraints.maxWidth;
        final height = (box.yMax - box.yMin) * constraints.maxHeight;
        return Positioned(
          left: left,
          top: top,
          width: width,
          height: height,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.red, width: 2),
              borderRadius: BorderRadius.circular(8),
              color: Colors.red.withOpacity(0.12),
            ),
            child: Align(
              alignment: Alignment.topLeft,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: Colors.red,
                child: Text(
                  '${box.label} ${(box.confidence * 100).toStringAsFixed(1)}%',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : lightBlue,
        title: Text("Pothole Capture & Map",
            style: GoogleFonts.poppins(
                color: navyText, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: navyText),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            tooltip: "Switch Camera",
            icon: Icon(_isFrontCamera ? Icons.camera_rear : Icons.camera_front,
                color: Colors.deepOrange),
            onPressed: () => setState(() => _isFrontCamera = !_isFrontCamera),
          ),
          IconButton(
            tooltip: _flashOn ? "Flash On" : "Flash Off",
            icon: Icon(_flashOn ? Icons.flash_on : Icons.flash_off,
                color: Colors.orange),
            onPressed: () => setState(() => _flashOn = !_flashOn),
          ),
          IconButton(
            tooltip: "Gallery Upload",
            icon: Icon(Icons.image, color: navyText),
            onPressed: _pickFromGallery,
          ),
        ],
      ),
      body: Column(
        children: [
          // Camera preview area with overlay
          Expanded(
            flex: 3,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: faintBlue.withOpacity(0.25),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(color: faintBlue.withOpacity(0.5), blurRadius: 12)
                ],
              ),
              child: Stack(
                children: [
                  if (_capturedMedia == null)
                    Center(
                      child: Icon(Icons.camera_alt_outlined,
                          size: 90, color: Colors.deepOrange.shade200),
                    )
                  else if (_isVideo)
                    Center(
                        child: Icon(Icons.videocam,
                            size: 60, color: Colors.deepOrange))
                  else
                    ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.file(_capturedMedia!,
                          width: double.infinity, fit: BoxFit.cover),
                    ),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: faintBlue.withOpacity(0.7), width: 3),
                          borderRadius: BorderRadius.circular(21),
                        ),
                      ),
                    ),
                  ),
                  if (_capturedMedia != null)
                    LayoutBuilder(
                        builder: (context, constraints) =>
                            _buildDetectionOverlay(constraints)),
                  if (!_previewing)
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            icon: Icon(Icons.videocam,
                                color: Colors.deepPurple, size: 38),
                            tooltip: 'Record Video',
                            onPressed: _recordVideo,
                          ),
                          GestureDetector(
                            onTap: _captureImage,
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.deepOrange,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.deepOrange.withOpacity(0.3),
                                      blurRadius: 10)
                                ],
                              ),
                              child: Center(
                                  child: Icon(Icons.camera,
                                      color: Colors.white, size: 34)),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.file_upload,
                                color: Colors.deepPurple, size: 38),
                            tooltip: 'Upload Image/Video',
                            onPressed: _pickFromGallery,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Hazard type selector
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _hazardTypes.map((type) {
                  final selected = _selectedHazardType == type;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ChoiceChip(
                      label: Text(type),
                      selected: selected,
                      selectedColor: Colors.deepOrange,
                      backgroundColor: faintBlue,
                      labelStyle: GoogleFonts.poppins(
                          color: selected ? Colors.white : navyText,
                          fontWeight: FontWeight.w600),
                      onSelected: (val) =>
                          setState(() => _selectedHazardType = type),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          if (_selectedHazardType == 'Other')
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _otherHazardController,
                decoration: InputDecoration(
                  labelText: "Describe other hazard",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          if (_previewing)
            Card(
              margin: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Severity:",
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold)),
                        Text(_getSeverityLabel(_severity),
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: _getMarkerColor(_severity))),
                      ],
                    ),
                    Slider(
                      value: _severity,
                      onChanged: (val) => setState(() => _severity = val),
                      divisions: 2,
                      min: 0,
                      max: 1,
                      label: _getSeverityLabel(_severity),
                    ),
                    TextField(
                      controller: _notesController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: "Notes/Description",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_previewing)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.check),
                    label: Text("Confirm"),
                    onPressed: _confirmCapture,
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                  OutlinedButton.icon(
                    icon: Icon(Icons.refresh),
                    label: Text("Retake"),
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
                  maxZoom: 18,
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: "com.example.potholeapp",
                  ),
                  if (_userLocation != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: _userLocation!,
                          width: 40,
                          height: 40,
                          child: Icon(Icons.my_location,
                              color: Colors.blue, size: 36),
                        )
                      ],
                    ),
                  MarkerLayer(markers: _hazardMarkers),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.warning, color: Colors.deepOrange, size: 32),
                const SizedBox(width: 10),
                Text(
                  "Potholes Detected: $_totalPotholes",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, color: navyText),
                ),
                const Spacer(),
                Text(_detectedResult,
                    style: GoogleFonts.poppins(color: Colors.deepPurple)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DetectionBox {
  final double xMin, yMin, xMax, yMax;
  final String label;
  final double confidence;

  DetectionBox(
      {required this.xMin,
      required this.yMin,
      required this.xMax,
      required this.yMax,
      required this.label,
      required this.confidence});
}
