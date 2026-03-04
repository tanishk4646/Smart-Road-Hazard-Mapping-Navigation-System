// import 'package:flutter/material.dart';
// import 'camera_screen.dart';
// import 'map_screen.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Pothole Predictor'),
//         centerTitle: true,
//         backgroundColor: theme.colorScheme.primary,
//       ),
//       body: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               theme.colorScheme.primary.withOpacity(0.8),
//               theme.colorScheme.secondary.withOpacity(0.3),
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.aod, size: 100, color: Colors.orange),
//             const SizedBox(height: 20),
//             Text(
//               "Smart Pothole Detection",
//               style: theme.textTheme.headlineSmall?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 40),
//             ElevatedButton.icon(
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//                 backgroundColor: Colors.deepOrangeAccent,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//               icon: const Icon(Icons.camera_alt),
//               label: const Text("Detect Pothole"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const CameraScreen()),
//                 );
//               },
//             ),
//             const SizedBox(height: 20),
//             OutlinedButton.icon(
//               style: OutlinedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//                 side: BorderSide(color: theme.colorScheme.primary),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//               ),
//               icon: const Icon(Icons.map),
//               label: const Text("View Map"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const MapScreen()),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import 'camera_screen.dart';
// import 'map_screen.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Street Quality AI'),
//         centerTitle: true,
//         backgroundColor: theme.colorScheme.primary,
//         elevation: 2,
//       ),
//       body: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: isDark
//                 ? [Colors.black, Colors.grey[900]!]
//                 : [theme.colorScheme.primary.withOpacity(0.1), Colors.white],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: Card(
//             margin: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
//             elevation: 8,
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 36.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.traffic, size: 100, color: theme.colorScheme.primary),
//
//                   const SizedBox(height: 24),
//                   Text(
//                     "Smart Pothole & Speed Breaker Detection",
//                     style: theme.textTheme.titleLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 32),
//                   ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
//                       backgroundColor: theme.colorScheme.primary,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                     ),
//                     icon: const Icon(Icons.camera_alt),
//                     label: const Text("Capture & Detect"),
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => const CameraScreen()),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 16),
//                   OutlinedButton.icon(
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                       side: BorderSide(color: theme.colorScheme.primary),
//                     ),
//                     icon: const Icon(Icons.map_outlined),
//                     label: const Text("Open Map"),
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => const MapScreen()),
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

//Tanishk
// import 'package:flutter/material.dart';
// import 'camera_screen.dart';
// import 'map_screen.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;
//
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text("Pothole Predictor"),
//         centerTitle: true,
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: isDark
//                 ? [Colors.black, Colors.grey.shade900]
//                 : [Colors.blue.shade100, Colors.blue.shade50],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(Icons.directions_car, size: 100, color: Colors.deepOrange),
//                 const SizedBox(height: 20),
//                 Text(
//                   "Street Quality Detection",
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//                 ElevatedButton.icon(
//                   icon: const Icon(Icons.camera_alt_outlined),
//                   label: const Text("Capture & Detect"),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepOrange,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
//                     textStyle: const TextStyle(fontSize: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     elevation: 6,
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => const CameraScreen()),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 OutlinedButton.icon(
//                   icon: const Icon(Icons.map),
//                   label: const Text("View Map"),
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: Colors.deepOrange,
//                     side: const BorderSide(color: Colors.deepOrange),
//                     padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
//                     textStyle: const TextStyle(fontSize: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => const MapScreen()),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'camera_screen.dart';
// import 'map_screen.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;
//
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text(
//           "Pothole Predictor",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: isDark
//                 ? [Colors.black, Colors.grey.shade900]
//                 : [Colors.blue.shade300, Colors.blue.shade100],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // 🚗 Animated Icon
//                 Hero(
//                   tag: "carIcon",
//                   child: Icon(
//                     Icons.directions_car_rounded,
//                     size: 120,
//                     color: Colors.deepOrangeAccent.shade200,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//
//                 // Title
//                 Text(
//                   "Street Quality Detection",
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: isDark ? Colors.white70 : Colors.black87,
//                   ),
//                 ),
//
//                 const SizedBox(height: 40),
//
//                 // 🌟 Card container for buttons
//                 Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         blurRadius: 10,
//                         offset: const Offset(0, 5),
//                       ),
//                     ],
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.3),
//                       width: 1,
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       // 🎥 Capture Button
//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.camera_alt_outlined, size: 26),
//                         label: const Text("Capture & Detect"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.deepOrange,
//                           foregroundColor: Colors.white,
//                           minimumSize: const Size(double.infinity, 55),
//                           textStyle: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           elevation: 8,
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const CameraScreen()),
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 20),
//
//                       // 🗺️ Map Button
//                       OutlinedButton.icon(
//                         icon: const Icon(Icons.map, size: 26),
//                         label: const Text("View Map"),
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: Colors.deepOrange,
//                           side: const BorderSide(color: Colors.deepOrange, width: 2),
//                           minimumSize: const Size(double.infinity, 55),
//                           textStyle: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const MapScreen()),
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

//tanishkworking
// import 'package:flutter/material.dart';
// import 'camera_screen.dart';
// import 'map_screen.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text(
//           "Pothole Predictor",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: isDark
//                 ? [Colors.black, Colors.grey.shade900]
//                 : [Colors.blue.shade300, Colors.blue.shade100],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // 🚗 Animated Icon
//                 Hero(
//                   tag: "carIcon",
//                   child: Icon(
//                     Icons.directions_car_rounded,
//                     size: 120,
//                     color: Colors.deepOrangeAccent.shade200,
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Title
//                 Text(
//                   "Street Quality Detection",
//                   textAlign: TextAlign.center,
//                   style: theme.textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: isDark ? Colors.white70 : Colors.black87,
//                   ),
//                 ),

//                 // ✨ Motivational Quote / Tagline
//                 const SizedBox(height: 12),
//                 Text(
//                   "Plan your journey with safety in mind.\nAvoid potholes, prevent accidents 🚦",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontStyle: FontStyle.italic,
//                     color: Colors.deepOrange.shade700,
//                   ),
//                 ),

//                 const SizedBox(height: 40),

//                 // 🌟 Card container for buttons
//                 Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.15),
//                         blurRadius: 12,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                     border: Border.all(
//                       color: Colors.white.withOpacity(0.25),
//                       width: 1,
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       // 🎥 Capture Button
//                       ElevatedButton.icon(
//                         icon: const Icon(Icons.camera_alt_outlined, size: 26),
//                         label: const Text("Capture & Detect"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.deepOrange,
//                           foregroundColor: Colors.white,
//                           minimumSize: const Size(double.infinity, 55),
//                           textStyle: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           elevation: 8,
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const CameraScreen()),
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 20),

//                       // 🗺️ Map Button
//                       OutlinedButton.icon(
//                         icon: const Icon(Icons.map, size: 26),
//                         label: const Text("View Map"),
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: Colors.deepOrange,
//                           side: const BorderSide(color: Colors.deepOrange, width: 2),
//                           minimumSize: const Size(double.infinity, 55),
//                           textStyle: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const MapScreen()),
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 40),

//                 // 🔻 Footer small text
//                 Text(
//                   "Smart Roads • Safer Journeys • Better Cities",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: isDark ? Colors.white60 : Colors.black54,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// //modify homescreen mayur
// import 'dart:ui';

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'camera_screen.dart';
// import 'map_screen.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     // Gradient colors for brightness modes
//     final gradientColors = isDark
//         ? [Color(0xFF0D324D), Color(0xFF7F5A83)]
//         : [Color(0xFF56CCF2), Color(0xFF2F80ED)];

//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         centerTitle: true,
//         title: Text(
//           "Pothole Predictor",
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//             color: isDark ? Colors.white : Colors.black87,
//             letterSpacing: 1.2,
//             shadows: [
//               Shadow(
//                 color: Colors.black.withOpacity(0.25),
//                 blurRadius: 6,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//         ),
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: gradientColors,
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: Center(
//           child: Padding(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 28.0, vertical: 64.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Animated Car Icon with subtle scaling
//                 TweenAnimationBuilder<double>(
//                   tween: Tween(begin: 0.9, end: 1.05),
//                   duration: const Duration(seconds: 3),
//                   curve: Curves.easeInOut,
//                   builder: (context, scale, child) => Transform.scale(
//                     scale: scale,
//                     child: child,
//                   ),
//                   onEnd: () {},
//                   child: Hero(
//                     tag: "carIcon",
//                     child: Container(
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: RadialGradient(
//                           colors: [
//                             Colors.deepOrangeAccent.shade200.withOpacity(0.8),
//                             Colors.deepOrange.shade400.withOpacity(0.4)
//                           ],
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.deepOrange.shade300.withOpacity(0.6),
//                             blurRadius: 20,
//                             spreadRadius: 4,
//                             offset: const Offset(0, 8),
//                           ),
//                         ],
//                       ),
//                       padding: const EdgeInsets.all(24),
//                       child: const Icon(
//                         Icons.directions_car_rounded,
//                         size: 120,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 26),

//                 // Title with shadow and letter spacing
//                 Text(
//                   "Street Quality Detection",
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w800,
//                     fontSize: 28,
//                     color: isDark ? Colors.white70 : Colors.black87,
//                     letterSpacing: 0.9,
//                     shadows: [
//                       Shadow(
//                         color: Colors.black26,
//                         blurRadius: 5,
//                         offset: Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 14),

//                 // Motivational Tagline with gradient text
//                 ShaderMask(
//                   shaderCallback: (bounds) => LinearGradient(
//                     colors: [
//                       Colors.deepOrange.shade600,
//                       Colors.deepOrangeAccent.shade200,
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ).createShader(bounds),
//                   child: Text(
//                     "Plan your journey with safety in mind.\nAvoid potholes, prevent accidents 🚦",
//                     textAlign: TextAlign.center,
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontSize: 17,
//                       fontStyle: FontStyle.italic,
//                       fontWeight: FontWeight.w500,
//                       shadows: [
//                         Shadow(
//                           color: Colors.black38,
//                           blurRadius: 4,
//                           offset: Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 48),

//                 // Card container with buttons and layered blur effect
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(28),
//                   child: BackdropFilter(
//                     filter: ImageFilter.blur(sigmaX: 20.0, sigmaY: 20.0),
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 30, vertical: 34),
//                       decoration: BoxDecoration(
//                         color: isDark
//                             ? Colors.white.withOpacity(0.15)
//                             : Colors.white.withOpacity(0.4),
//                         borderRadius: BorderRadius.circular(28),
//                         border: Border.all(
//                           color: Colors.deepOrange.withOpacity(0.5),
//                           width: 1.5,
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.deepOrange.withOpacity(0.3),
//                             blurRadius: 30,
//                             offset: const Offset(0, 12),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         children: [
//                           // Capture & Detect Button
//                           ElevatedButton.icon(
//                             icon:
//                                 const Icon(Icons.camera_alt_outlined, size: 28),
//                             label: const Text("Capture & Detect"),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.deepOrange.shade600,
//                               foregroundColor: Colors.white,
//                               minimumSize: const Size(double.infinity, 60),
//                               textStyle: GoogleFonts.poppins(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               elevation: 10,
//                               shadowColor: Colors.deepOrangeAccent.shade400,
//                             ),
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (_) => const CameraScreen()),
//                               );
//                             },
//                           ),
//                           const SizedBox(height: 28),

//                           // View Map Button
//                           OutlinedButton.icon(
//                             icon: const Icon(Icons.map, size: 28),
//                             label: const Text("View Map"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: Colors.deepOrange.shade700,
//                               side: BorderSide(
//                                   color: Colors.deepOrange.shade700, width: 3),
//                               minimumSize: const Size(double.infinity, 60),
//                               textStyle: GoogleFonts.poppins(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               elevation: 4,
//                             ),
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (_) => const MapScreen()),
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 48),

//                 // Footer Text with subtle shadow
//                 Text(
//                   "Smart Roads • Safer Journeys • Better Cities",
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.poppins(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w600,
//                     color: isDark ? Colors.white70 : Colors.black54,
//                     shadows: [
//                       Shadow(
//                         color: Colors.black26,
//                         blurRadius: 3,
//                         offset: Offset(0, 1),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//homescreen ui working
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:potholes_predictor/screens/profile/profile_screen.dart';
// import 'package:potholes_predictor/screens/settings/settings_screen.dart';

// import 'map_screen.dart';
// import 'camera_screen.dart';
// // import your dashboard/stat controllers and data services as needed

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   // Example statistics (replace with your backend/controller data)
//   final int totalVideos = 42;
//   final int totalImages = 355;
//   final int detections = 64;
//   final int pending = 6;
//   final int resolved = 27;
//   final int totalStreets = 17;

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     // Colors
//     const deepPurple = Color(0xFF5B2C6F);
//     const violet = Color(0xFF7D3C98);
//     const blueAccent = Color(0xFF4A90E2);

//     final gradient = const LinearGradient(
//       colors: [deepPurple, violet],
//       begin: Alignment.topLeft,
//       end: Alignment.bottomRight,
//     );

//     return Scaffold(
//       extendBody: true,
//       backgroundColor: Colors.black,
//       // Modern Glassmorphic/Gradient App Bar
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(88),
//         child: SafeArea(
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 420),
//             decoration: BoxDecoration(
//               gradient: gradient,
//               boxShadow: const [
//                 BoxShadow(
//                   color: Colors.black38,
//                   blurRadius: 18,
//                   offset: Offset(0, 6),
//                 )
//               ],
//             ),
//             child: Row(
//               children: [
//                 const SizedBox(width: 12),
//                 // Profile Avatar
//                 GestureDetector(
//                   onTap: () => Navigator.push(context,
//                       MaterialPageRoute(builder: (_) => const ProfileScreen())),
//                   child: CircleAvatar(
//                     radius: 28,
//                     backgroundColor: violet.withOpacity(.2),
//                     child: ClipOval(
//                       child: Image.asset(
//                         'assets/user_avatar.png',
//                         width: 48,
//                         height: 48,
//                         fit: BoxFit.cover,
//                         errorBuilder: (c, e, s) => const Icon(Icons.person,
//                             size: 36, color: Colors.white70),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 // App name + Online/Offline Indicator
//                 Expanded(
//                   child: Center(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         // Online/Offline dot (this should be set from real backend status)
//                         Container(
//                           margin: const EdgeInsets.only(right: 7),
//                           width: 12,
//                           height: 12,
//                           decoration: BoxDecoration(
//                               color: Colors.greenAccent,
//                               shape: BoxShape.circle,
//                               border:
//                                   Border.all(color: Colors.white, width: 2)),
//                         ),
//                         Text(
//                           'Potholes Prediction',
//                           style: GoogleFonts.poppins(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w800,
//                               fontSize: 22,
//                               shadows: [
//                                 Shadow(
//                                     color: Colors.black.withOpacity(0.2),
//                                     blurRadius: 2,
//                                     offset: Offset(0, 2))
//                               ]),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 // Notification and Settings icons
//                 IconButton(
//                   icon: const Icon(Icons.notifications,
//                       color: Colors.white60, size: 28),
//                   onPressed: () {
//                     // TODO: Notification UI coming soon
//                   },
//                   tooltip: 'Notifications',
//                 ),
//                 IconButton(
//                   icon:
//                       const Icon(Icons.settings, color: Colors.white, size: 28),
//                   onPressed: () {
//                     Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (_) => const SettingsScreen()));
//                   },
//                   tooltip: 'Settings',
//                 ),
//                 const SizedBox(width: 12),
//               ],
//             ),
//           ),
//         ),
//       ),

//       body: Container(
//         width: double.infinity,
//         // Page background
//         decoration: BoxDecoration(
//           gradient: gradient,
//         ),
//         child: ListView(
//           padding: const EdgeInsets.only(bottom: 120),
//           children: [
//             const SizedBox(height: 26),
//             // 🗂 Stats Cards Grid (AnimatedCounters)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               child: Wrap(
//                 alignment: WrapAlignment.spaceEvenly,
//                 spacing: 14,
//                 runSpacing: 16,
//                 children: [
//                   _dashboardCard(
//                       'Total Videos Uploaded',
//                       totalVideos,
//                       Icons.videocam_rounded,
//                       blueAccent, () {/* nav/detail */}),
//                   _dashboardCard('Images Captured', totalImages,
//                       Icons.camera_outlined, violet, () {/* nav/detail */}),
//                   _dashboardCard(
//                       'Detections Found',
//                       detections,
//                       Icons.warning_amber_rounded,
//                       Colors.deepOrange, () {/* nav/detail */}),
//                   _dashboardCard(
//                       'Pending Reports',
//                       pending,
//                       Icons.mark_chat_unread_rounded,
//                       Colors.amber, () {/* nav/detail */}),
//                   _dashboardCard(
//                       'Resolved Reports',
//                       resolved,
//                       Icons.verified_rounded,
//                       Colors.greenAccent, () {/* nav/detail */}),
//                   _dashboardCard('Total Streets Covered', totalStreets,
//                       Icons.map_rounded, blueAccent, () {/* nav/detail */}),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 36),
//             // Optional: Map Preview Card (replace with your map card widget)
//             _mapPreviewCard(context, blueAccent, deepPurple),
//             const SizedBox(height: 22),
//             // Optional: Detection Mode Toggle and Status Bar
//             // _smartWidgetsRow(),
//             // Optional: Summary/Quick Report widgets...
//           ],
//         ),
//       ),

//       // Custom Curved Bottom Navigation Bar
//       bottomNavigationBar:
//           _customBottomBar(context, deepPurple, violet, blueAccent),
//     );
//   }

//   // Modern Dashboard Card Widget
//   Widget _dashboardCard(String title, int value, IconData icon, Color accent,
//       VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 440),
//         width: 170,
//         height: 130,
//         padding: const EdgeInsets.all(20),
//         margin: const EdgeInsets.all(4),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(26),
//           gradient: LinearGradient(
//             colors: [accent.withOpacity(0.15), Colors.white.withOpacity(0.045)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: accent.withOpacity(0.25),
//               blurRadius: 22,
//               offset: const Offset(0, 12),
//             ),
//           ],
//           border: Border.all(color: accent.withOpacity(0.10), width: 1.3),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Icon(icon, color: accent, size: 36),
//             const Spacer(),
//             TweenAnimationBuilder(
//               tween: IntTween(begin: 0, end: value),
//               duration: const Duration(seconds: 2),
//               builder: (context, int val, child) => Text(
//                 '$val',
//                 style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w900,
//                     fontSize: 28,
//                     color: accent,
//                     letterSpacing: 1,
//                     shadows: [Shadow(color: Colors.black26, blurRadius: 4)]),
//               ),
//             ),
//             Text(
//               title,
//               style: GoogleFonts.lato(
//                 fontSize: 15,
//                 color: Colors.white70,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Map Preview Card Widget
//   Widget _mapPreviewCard(BuildContext context, Color accent, Color deepPurple) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18),
//       child: Stack(
//         children: [
//           Container(
//             width: double.infinity,
//             height: 160,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(22),
//               color: Colors.black.withOpacity(0.6),
//               boxShadow: [
//                 BoxShadow(
//                     color: accent.withOpacity(0.22),
//                     blurRadius: 24,
//                     offset: const Offset(0, 12))
//               ],
//             ),
//           ),
//           Positioned.fill(
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(22),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 19, sigmaY: 19),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(22),
//                     gradient: LinearGradient(
//                       colors: [
//                         deepPurple.withOpacity(.7),
//                         accent.withOpacity(.3)
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                   ),
//                   child: Stack(
//                     children: [
//                       Center(
//                         child: Icon(Icons.map,
//                             color: Colors.blueGrey[100], size: 64),
//                       ),
//                       Positioned(
//                         left: 14,
//                         bottom: 10,
//                         child: Row(
//                           children: [
//                             Icon(Icons.gps_fixed,
//                                 color: Colors.greenAccent, size: 20),
//                             const SizedBox(width: 8),
//                             Text('GPS Active',
//                                 style: GoogleFonts.poppins(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w600)),
//                           ],
//                         ),
//                       ),
//                       Positioned(
//                         right: 18,
//                         top: 12,
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 11, vertical: 6),
//                           decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(14),
//                               color: Colors.black.withOpacity(0.52)),
//                           child: Text(
//                             'Last Updated: 12:19 PM',
//                             style: GoogleFonts.poppins(
//                                 color: Colors.white70,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w500),
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         right: 18,
//                         bottom: 12,
//                         child: OutlinedButton.icon(
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: Colors.white,
//                             side: BorderSide(color: accent, width: 2),
//                             backgroundColor: Colors.white.withOpacity(0.07),
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(16)),
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 16, vertical: 8),
//                           ),
//                           icon: Icon(Icons.open_in_new, color: accent),
//                           label: Text("View Full Map",
//                               style: GoogleFonts.poppins(
//                                   fontWeight: FontWeight.bold)),
//                           onPressed: () => Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (_) => const MapScreen())),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Custom (curved, glassmorphic effect) Bottom Navigation Bar
//   Widget _customBottomBar(
//       BuildContext context, Color deepPurple, Color violet, Color accent) {
//     return Container(
//       height: 82,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [deepPurple, violet],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: const [
//           BoxShadow(
//               color: Colors.black45, blurRadius: 22, offset: Offset(0, -10))
//         ],
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
//       ),
//       child: Stack(
//         children: [
//           // Curved Center button (Capture)
//           Align(
//             alignment: Alignment.topCenter,
//             child: Container(
//               height: 88,
//               width: 88,
//               margin: const EdgeInsets.only(top: 0),
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   // Glow effect
//                   boxShadow: [
//                     BoxShadow(
//                       color: accent.withOpacity(0.6),
//                       blurRadius: 24,
//                       spreadRadius: 1,
//                     ),
//                   ]),
//               child: FloatingActionButton(
//                 backgroundColor: accent,
//                 elevation: 12,
//                 onPressed: () => Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => const CameraScreen())),
//                 child: const Icon(Icons.camera, size: 38, color: Colors.white),
//               ),
//             ),
//           ),
//           // Navigation buttons
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               _navBarButton(
//                 context,
//                 Icons.route_rounded, // ✅ valid Material icon
//                 "Road Details",
//                 0,
//                 deepPurple,
//                 accent,
//                 () {
//                   // Navigate to Reports
//                 },
//               ),

//               _navBarButton(context, Icons.map, "Map", 1, deepPurple, accent,
//                   () {
//                 Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => const MapScreen()));
//               }),
//               const SizedBox(width: 88), // Center area for FAB
//               _navBarButton(context, Icons.analytics_rounded, "Analysis", 3,
//                   deepPurple, accent, () {/*Navigate to Analytics*/}),
//               _navBarButton(
//                   context, Icons.settings, "Settings", 4, deepPurple, accent,
//                   () {
//                 Navigator.push(context,
//                     MaterialPageRoute(builder: (_) => const SettingsScreen()));
//               }),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // Single Button for custom navbar
//   Widget _navBarButton(BuildContext context, IconData icon, String label,
//       int index, Color mainColor, Color activeAccent, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 18),
//           Icon(icon, color: Colors.white, size: 28),
//           const SizedBox(height: 3),
//           ShaderMask(
//             shaderCallback: (bounds) => LinearGradient(
//               colors: [mainColor, activeAccent.withOpacity(.7)],
//               begin: Alignment.bottomLeft,
//               end: Alignment.topRight,
//             ).createShader(bounds),
//             child: Text(
//               label,
//               style: GoogleFonts.lato(
//                 color: Colors.white,
//                 fontWeight: FontWeight.w700,
//                 fontSize: 13,
//                 letterSpacing: 0.1,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// // }


//tanishk: home screen working
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:potholes_predictor/screens/camera_screen.dart';
import 'package:potholes_predictor/screens/map_screen.dart';
import 'package:potholes_predictor/screens/profile/profile_screen.dart';
import 'package:potholes_predictor/screens/settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final int totalVideos = 42;
  final int totalImages = 355;
  final int detections = 64;
  final int pending = 6;
  final int resolved = 27;
  final int totalStreets = 17;

  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  int _selectedIndex = 2; // Capture as default active button

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateTo(int index) {
    setState(() => _selectedIndex = index);
    switch (index) {
      case 0:
        // TODO: Navigate to Road Details screen
        break;
      case 1:
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const MapScreen()));
        break;
      case 2:
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const CameraMapScreen()));
        break;
      case 3:
        // TODO: Navigate to Analysis screen
        break;
      case 4:
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Colors.white;
    const Color faintBlueLight = Color(0xFFE0F0FF);
    const Color faintBlueDark = Color(0xFFDAEBFF);
    const Color navyText = Color(0xFF222B45);

    return Scaffold(
      extendBody: true,
      backgroundColor: bgColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(88),
        child: SafeArea(
          child: Container(
            height: 88,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [faintBlueLight, faintBlueDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ProfileScreen()));
                  },
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: faintBlueDark,
                    child: ClipOval(
                      child: Image.asset('assets/user_avatar.png',
                          fit: BoxFit.cover,
                          width: 48,
                          height: 48,
                          errorBuilder: (_, __, ___) => const Icon(Icons.person,
                              size: 36, color: navyText)),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Center(
                    child: Text(
                      'Potholes Prediction',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                        color: navyText,
                        shadows: [
                          Shadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 2,
                              offset: const Offset(0, 2))
                        ],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_none,
                      color: navyText, size: 28),
                  onPressed: () {}, // Placeholder for future notifications
                ),
                IconButton(
                  icon: const Icon(Icons.settings, color: navyText, size: 28),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SettingsScreen()));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 20, bottom: 120),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Wrap(
              spacing: 14,
              runSpacing: 18,
              alignment: WrapAlignment.spaceAround,
              children: [
                _dashboardCard('Total Videos Uploaded', totalVideos,
                    Icons.videocam_rounded, Colors.blueAccent),
                _dashboardCard('Images Captured', totalImages,
                    Icons.camera_alt_outlined, Colors.cyan),
                _dashboardCard('Detections Found', detections,
                    Icons.warning_amber_rounded, Colors.orangeAccent),
                _dashboardCard('Pending Reports', pending,
                    Icons.pending_actions, Colors.amber),
                _dashboardCard('Resolved Reports', resolved,
                    Icons.verified_rounded, Colors.green),
                _dashboardCard('Total Streets Covered', totalStreets,
                    Icons.map_outlined, Colors.deepPurpleAccent),
              ],
            ),
          ),
          const SizedBox(height: 36),
          _mapPreview(context),
        ],
      ),
      bottomNavigationBar: _buildCurvedNavBar(),
    );
  }

  Widget _dashboardCard(String title, int value, IconData icon, Color color) {
    const Color navyText = Color(0xFF222B45);
    return GestureDetector(
      onTap: () {}, // Optional: add navigation here
      child: Container(
        width: 160,
        height: 130,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.28), Colors.white.withOpacity(0.12)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
                color: color.withOpacity(0.15),
                blurRadius: 18,
                offset: const Offset(0, 12))
          ],
          border: Border.all(color: color.withOpacity(0.20), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 36, color: color),
            const Spacer(),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: value),
              duration: const Duration(seconds: 2),
              builder: (context, val, _) => Text(
                '$val',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w900,
                  fontSize: 28,
                  color: color,
                  letterSpacing: 1,
                  shadows: [
                    Shadow(color: Colors.black.withOpacity(0.25), blurRadius: 5)
                  ],
                ),
              ),
            ),
            Text(
              title,
              style: GoogleFonts.lato(
                fontSize: 15,
                color: navyText.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapPreview(BuildContext context) {
    const Color navyText = Color(0xFF222B45);
    final Color faintBlueLight = const Color(0xFFE0F0FF);
    final Color faintBlueDark = const Color(0xFFDAEBFF);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Container(
        height: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: LinearGradient(colors: [
            faintBlueDark.withOpacity(0.7),
            faintBlueLight.withOpacity(0.4)
          ], begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: [
            BoxShadow(
                color: faintBlueLight.withOpacity(0.3),
                blurRadius: 22,
                offset: const Offset(0, 10))
          ],
        ),
        child: Stack(
          children: [
            const Center(
                child:
                    Icon(Icons.map_outlined, size: 74, color: Colors.blueGrey)),
            Positioned(
              left: 20,
              bottom: 18,
              child: Row(children: const [
                Icon(Icons.gps_fixed, color: Colors.lightBlueAccent, size: 22),
                SizedBox(width: 8),
                Text('GPS Active',
                    style: TextStyle(
                        color: Colors.black87, fontWeight: FontWeight.w700)),
              ]),
            ),
            Positioned(
              right: 18,
              top: 14,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white.withOpacity(0.35)),
                child: Text(
                  'Last Updated: 12:19 PM',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: navyText.withOpacity(0.8)),
                ),
              ),
            ),
            Positioned(
              right: 18,
              bottom: 14,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: navyText.withOpacity(0.85),
                  side: BorderSide(color: navyText.withOpacity(0.6), width: 2),
                  backgroundColor: Colors.white.withOpacity(0.18),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                icon: const Icon(Icons.open_in_new, size: 18),
                label:
                    const Text('View Full Map', style: TextStyle(fontSize: 14)),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const MapScreen()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurvedNavBar() {
    const bgColor = Colors.white;
    const shadowColor = Color(0xFFE0F0FF);
    final accentColor = Colors.blueAccent;
    final navyText = const Color(0xFF222B45);

    return Container(
      height: 88,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
              color: shadowColor.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, -3))
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -34,
            left: MediaQuery.of(context).size.width / 2 - 38,
            child: FloatingActionButton(
              backgroundColor: accentColor,
              elevation: 12,
              onPressed: () => _navigateTo(2),
              child:
                  const Icon(Icons.camera_alt, size: 36, color: Colors.white),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navBarItem(Icons.route_rounded, 'Roads', 0),
              _navBarItem(Icons.map_outlined, 'Map', 1),
              const SizedBox(width: 70),
              _navBarItem(Icons.analytics_outlined, 'Analysis', 3),
              _navBarItem(Icons.settings, 'Settings', 4),
            ],
          ),
        ],
      ),
    );
  }

  Widget _navBarItem(IconData icon, String label, int index) {
    final isSelected = index == _selectedIndex;
    final accentColor = Colors.blueAccent;
    final navyText = const Color(0xFF222B45);

    return GestureDetector(
      onTap: () => _navigateTo(index),
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Icon(icon,
                size: 28,
                color: isSelected ? accentColor : navyText.withOpacity(0.75)),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.lato(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: isSelected ? accentColor : navyText.withOpacity(0.7),
              ),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 6),
                height: 3,
                width: 24,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(
                        color: accentColor.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 2))
                  ],
                ),
              )
            else
              const SizedBox(height: 9),
          ],
        ),
      ),
    );
  }
}
