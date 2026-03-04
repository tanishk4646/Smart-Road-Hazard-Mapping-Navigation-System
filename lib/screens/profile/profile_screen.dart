// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';

// import '../../core/services/auth_provider.dart';
// import '../../core/services/profile_service.dart';
// import '../../core/services/notification_provider.dart';
// import 'edit_profile_screen.dart';
// import 'report_issue_screen.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen>
//     with SingleTickerProviderStateMixin {
//   Map<String, dynamic>? _profileData;
//   bool _isLoading = true;
//   bool _isUpdating = false;
//   File? _profileImage;
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _loadProfile();

//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );
//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeInOut,
//     );
//   }

//   Future<void> _loadProfile() async {
//     setState(() => _isLoading = true);
//     try {
//       final auth = context.read<AuthProvider>();
//       if (auth.userId != null && auth.token != null) {
//         final data =
//             await ProfileService.getUserProfile(auth.userId!, auth.token!);
//         _profileImage = null;
//         setState(() {
//           _profileData = data;
//           _isLoading = false;
//         });
//         _fadeController.forward();
//       } else {
//         setState(() => _isLoading = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('User not authenticated')),
//         );
//       }
//     } catch (e) {
//       setState(() => _isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to load profile: $e')),
//       );
//     }
//   }

//   Future<void> _pickProfileImage() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => _profileImage = File(picked.path));
//       // Optionally upload immediately or wait till save in edit screen
//     }
//   }

//   Future<void> _refreshProfile() async {
//     await _loadProfile();
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     if (_isLoading) {
//       return Scaffold(
//         backgroundColor: isDark ? Colors.grey[900] : Colors.grey[50],
//         body: const Center(child: CircularProgressIndicator()),
//       );
//     }

//     final auth = context.watch<AuthProvider>();

//     // Fallbacks for user data fields
//     String fullName =
//         _profileData?['full_name'] ?? auth.user?.name ?? 'Unknown User';
//     String email =
//         _profileData?['email'] ?? auth.user?.email ?? 'no-email@example.com';
//     String phone = _profileData?['phone'] ?? auth.user?.phone ?? 'N/A';
//     String role = _profileData?['role'] ?? auth.user?.role ?? 'User';
//     String? vehicleNumber = _profileData?['vehicle_number'];
//     int totalReports = _profileData?['total_reports'] ?? 0;
//     bool locationAccess = _profileData?['location_access'] ?? false;

//     List<dynamic> recentActivities = _profileData?['recent_activities'] ?? [];

//     return Scaffold(
//       backgroundColor: isDark ? Colors.grey[900] : Colors.grey[50],
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         centerTitle: true,
//         title: Text(
//           'Profile',
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//             letterSpacing: 1.1,
//             color: isDark ? Colors.white : Colors.black87,
//           ),
//         ),
//         actions: [
//           IconButton(
//             tooltip: 'Edit Profile',
//             icon: Icon(Icons.edit, color: Colors.deepOrange.shade400, size: 28),
//             onPressed: () async {
//               final updated = await Navigator.push<bool>(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => EditProfileScreen(
//                     profileData: _profileData!,
//                     currentImageFile: _profileImage,
//                   ),
//                 ),
//               );
//               if (updated == true) {
//                 _refreshProfile();
//               }
//             },
//           )
//         ],
//       ),
//       body: FadeTransition(
//         opacity: _fadeAnimation,
//         child: RefreshIndicator(
//           onRefresh: _refreshProfile,
//           edgeOffset: 100,
//           color: Colors.deepOrange.shade400,
//           child: SingleChildScrollView(
//             physics: const AlwaysScrollableScrollPhysics(),
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // Profile Picture + Edit Button
//                 Stack(
//                   alignment: Alignment.bottomRight,
//                   children: [
//                     CircleAvatar(
//                       radius: 66,
//                       backgroundColor: Colors.deepOrange.shade100,
//                       backgroundImage: _profileImage != null
//                           ? FileImage(_profileImage!)
//                           : (_profileData?['profile_image'] != null
//                               ? NetworkImage(_profileData!['profile_image'])
//                               : null) as ImageProvider<Object>?,
//                       child: _profileImage == null &&
//                               _profileData?['profile_image'] == null
//                           ? Icon(Icons.person,
//                               size: 70, color: Colors.deepOrange.shade400)
//                           : null,
//                     ),
//                     InkWell(
//                       borderRadius: BorderRadius.circular(20),
//                       onTap: _pickProfileImage,
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.deepOrange.shade400,
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(
//                                 color:
//                                     Colors.deepOrange.shade400.withOpacity(0.5),
//                                 blurRadius: 8),
//                           ],
//                         ),
//                         padding: const EdgeInsets.all(10),
//                         child: const Icon(
//                           Icons.camera_alt_rounded,
//                           color: Colors.white,
//                           size: 22,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),

//                 Text(
//                   fullName,
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 26,
//                     color: isDark ? Colors.white70 : Colors.black87,
//                     letterSpacing: 0.8,
//                   ),
//                 ),

//                 const SizedBox(height: 6),

//                 Text(
//                   role.toUpperCase(),
//                   style: GoogleFonts.poppins(
//                     color: Colors.deepOrange.shade700,
//                     fontWeight: FontWeight.w600,
//                     letterSpacing: 2,
//                     fontSize: 14,
//                   ),
//                 ),

//                 const SizedBox(height: 28),

//                 // Info Cards
//                 _infoCard(
//                   icon: Icons.email_outlined,
//                   label: 'Email Address',
//                   value: email,
//                 ),
//                 _infoCard(
//                   icon: Icons.phone_outlined,
//                   label: 'Phone Number',
//                   value: phone,
//                 ),
//                 if (vehicleNumber != null && vehicleNumber.isNotEmpty)
//                   _infoCard(
//                     icon: Icons.directions_car_outlined,
//                     label: 'Vehicle Number',
//                     value: vehicleNumber,
//                   ),
//                 _infoCard(
//                   icon: Icons.report_outlined,
//                   label: 'Total Reports Submitted',
//                   value: totalReports.toString(),
//                 ),
//                 _infoCard(
//                   icon: locationAccess ? Icons.location_on : Icons.location_off,
//                   label: 'Location Access',
//                   value: locationAccess ? 'Enabled' : 'Disabled',
//                   valueColor: locationAccess ? Colors.green : Colors.redAccent,
//                 ),

//                 const SizedBox(height: 28),

//                 // Recent Activities Section
//                 _sectionHeader('Recent Activities'),
//                 recentActivities.isEmpty
//                     ? Text(
//                         'No recent activities',
//                         style: GoogleFonts.poppins(
//                           fontStyle: FontStyle.italic,
//                           color: Colors.grey.shade600,
//                         ),
//                       )
//                     : ListView.separated(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemCount: recentActivities.length,
//                         separatorBuilder: (_, __) => const SizedBox(height: 12),
//                         itemBuilder: (context, index) {
//                           final act = recentActivities[index];
//                           return _activityTile(act);
//                         },
//                       ),

//                 const SizedBox(height: 36),

//                 // Report Issue Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton.icon(
//                     icon: const Icon(Icons.report_problem_outlined, size: 28),
//                     label: Text(
//                       'Report an Issue',
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.bold, fontSize: 20),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.deepOrange.shade600,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30)),
//                       elevation: 10,
//                       shadowColor: Colors.deepOrangeAccent.shade400,
//                     ),
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (_) => const ReportIssueScreen()),
//                       );
//                     },
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 // Logout Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: OutlinedButton.icon(
//                     icon: Icon(Icons.logout,
//                         size: 26, color: Colors.deepOrange.shade700),
//                     label: Text(
//                       'Logout',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                         color: Colors.deepOrange.shade700,
//                       ),
//                     ),
//                     style: OutlinedButton.styleFrom(
//                       side: BorderSide(
//                           color: Colors.deepOrange.shade700, width: 2),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(28)),
//                     ),
//                     onPressed: () {
//                       showDialog<bool>(
//                         context: context,
//                         builder: (context) => AlertDialog(
//                           title: const Text('Confirm Logout'),
//                           content:
//                               const Text('Are you sure you want to logout?'),
//                           actions: [
//                             TextButton(
//                               child: const Text('Cancel'),
//                               onPressed: () => Navigator.of(context).pop(false),
//                             ),
//                             TextButton(
//                               child: const Text('Logout'),
//                               onPressed: () {
//                                 Navigator.of(context).pop(true);
//                                 context.read<AuthProvider>().logout();
//                                 Navigator.of(context)
//                                     .pushNamedAndRemoveUntil('/', (_) => false);
//                               },
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _infoCard({
//     required IconData icon,
//     required String label,
//     required String value,
//     Color? valueColor,
//   }) {
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Card(
//       elevation: 6,
//       shadowColor: Colors.deepOrange.withOpacity(0.3),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       margin: const EdgeInsets.only(bottom: 18),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
//         child: Row(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.deepOrange.shade100,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               padding: const EdgeInsets.all(12),
//               child: Icon(icon, size: 28, color: Colors.deepOrange.shade600),
//             ),
//             const SizedBox(width: 20),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     label,
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 14,
//                       color: isDark ? Colors.white60 : Colors.black54,
//                       letterSpacing: 0.2,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     value,
//                     style: GoogleFonts.poppins(
//                       fontWeight: FontWeight.w700,
//                       fontSize: 17,
//                       color: valueColor ??
//                           (isDark ? Colors.white70 : Colors.black87),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _sectionHeader(String title) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 12),
//         child: Text(
//           title,
//           style: GoogleFonts.poppins(
//             fontSize: 20,
//             fontWeight: FontWeight.w700,
//             color: Colors.deepOrange.shade700,
//             letterSpacing: 0.4,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _activityTile(dynamic activity) {
//     // Expect activity maps with fields: 'type', 'description', 'date'
//     String type = activity['type'] ?? 'Activity';
//     String description = activity['description'] ?? '';
//     String date = activity['date'] ?? '';

//     IconData icon;
//     Color iconColor;

//     switch (type.toLowerCase()) {
//       case 'pothole report':
//         icon = Icons.report_problem_outlined;
//         iconColor = Colors.deepOrange.shade600;
//         break;
//       case 'detection':
//         icon = Icons.search;
//         iconColor = Colors.blue.shade600;
//         break;
//       case 'complaint':
//         icon = Icons.feedback_outlined;
//         iconColor = Colors.green.shade600;
//         break;
//       default:
//         icon = Icons.history;
//         iconColor = Colors.grey.shade700;
//     }

//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       elevation: 4,
//       shadowColor: Colors.black26,
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: iconColor.withOpacity(0.15),
//           child: Icon(icon, color: iconColor),
//         ),
//         title: Text(
//           type,
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//         ),
//         subtitle: Text(
//           description,
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//           style: GoogleFonts.poppins(color: Colors.grey.shade600),
//         ),
//         trailing: Text(
//           date,
//           style: GoogleFonts.poppins(
//             fontSize: 12,
//             color: Colors.grey.shade500,
//           ),
//         ),
//       ),
//     );
//   }
// }import 'dart:io';

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:potholes_predictor/screens/profile/widgets/profile_picture.dart';
// import 'package:potholes_predictor/screens/profile/widgets/recent_activity_tile.dart';

// // Import your services and controllers
// import '../../services/profile_service.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen>
//     with SingleTickerProviderStateMixin {
//   Map<String, dynamic>? _profileData;
//   Map<String, dynamic>? _userStats;
//   bool _isLoading = true;
//   bool _isLoggingOut = false;
//   File? _profileImage;
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _fetchProfileData();

//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 900),
//     );
//     _fadeAnimation =
//         CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
//   }

//   Future<void> _fetchProfileData() async {
//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       // Fetch user profile data and stats from API(service or controller)
//       final profile =
//           await ProfileService.getUserProfile('currentUserId', 'token');
//       final stats = {
//         'totalReports': 22,
//         'totalResolved': 18,
//         'detectionStatus': 'Active',
//       };

//       setState(() {
//         _profileData = profile;
//         _userStats = stats;
//         _isLoading = false;
//       });
//       _fadeController.forward();
//     } catch (e) {
//       setState(() {
//         _isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to load profile: $e')),
//       );
//     }
//   }

//   void _navigateToEditProfile() async {
//     // Navigate to EditProfile screen and refresh on return if changed
//     final changed =
//         await Navigator.pushNamed(context, '/edit_profile') as bool?;
//     if (changed == true) {
//       await _fetchProfileData();
//     }
//   }

//   void _reportIssueShortcut() {
//     Navigator.pushNamed(context, '/camera');
//   }

//   Future<bool> _showLogoutConfirmation() async {
//     return await showDialog<bool>(
//           context: context,
//           builder: (_) => AlertDialog(
//             title: const Text('Confirm Logout'),
//             content: const Text('Are you sure you want to log out?'),
//             actions: [
//               TextButton(
//                   onPressed: () => Navigator.pop(context, false),
//                   child: const Text('Cancel')),
//               TextButton(
//                   onPressed: () => Navigator.pop(context, true),
//                   child: const Text('Logout')),
//             ],
//           ),
//         ) ??
//         false;
//   }

//   Future<void> _handleLogout() async {
//     final confirm = await _showLogoutConfirmation();
//     if (!confirm) return;

//     setState(() {
//       _isLoggingOut = true;
//     });

//     // TODO: call your logout logic here (API, clearing user state etc)
//     await Future.delayed(const Duration(seconds: 1)); // simulate delay

//     setState(() {
//       _isLoggingOut = false;
//     });

//     Navigator.pushReplacementNamed(context, '/login');
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     const primaryPurple = Color(0xFF4F197B);
//     const secondaryPurple = Color(0xFF6223A3);
//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Scaffold(
//       backgroundColor: isDark ? const Color(0xFF1A1A2E) : Colors.grey[100],
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [primaryPurple, secondaryPurple],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//         title: Text('Profile',
//             style:
//                 GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 24)),
//         centerTitle: true,
//         elevation: 3,
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         label: const Text('Report Issue'),
//         icon: const Icon(Icons.report_problem),
//         backgroundColor: primaryPurple,
//         onPressed: _reportIssueShortcut,
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : FadeTransition(
//               opacity: _fadeAnimation,
//               child: RefreshIndicator(
//                 onRefresh: _fetchProfileData,
//                 child: CustomScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   slivers: [
//                     SliverPadding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 20, vertical: 16),
//                       sliver: SliverToBoxAdapter(
//                         child: Column(
//                           children: [
//                             _buildProfileHeader(primaryPurple),
//                             const SizedBox(height: 24),
//                             _buildStatsPanel(),
//                             const SizedBox(height: 32),
//                             _buildRecentActivities(),
//                             const SizedBox(height: 40),
//                             _buildActionButtons(primaryPurple),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget _buildProfileHeader(Color primaryPurple) {
//     final p = _profileData;
//     return Card(
//       elevation: 8,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       color: Colors.white.withOpacity(0.1),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Row(
//           children: [
//             ProfilePicture(
//               radius: 60,
//               imageFile: _profileImage,
//               imageUrl: p?['profile_image'],
//               onEditPressed: () {
//                 // TODO: Image picker logic for profile update
//               },
//               overlayColor: primaryPurple,
//             ),
//             const SizedBox(width: 24),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(p?['full_name'] ?? 'Unknown User',
//                       style: GoogleFonts.poppins(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 22)),
//                   const SizedBox(height: 6),
//                   Text(p?['role'] ?? 'User',
//                       style: GoogleFonts.poppins(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.deepPurpleAccent.shade100)),
//                   const SizedBox(height: 10),
//                   Text(p?['email'] ?? '',
//                       style: GoogleFonts.poppins(color: Colors.white70)),
//                   const SizedBox(height: 6),
//                   Text(p?['phone'] ?? '',
//                       style: GoogleFonts.poppins(color: Colors.white70)),
//                   if ((p?['vehicle_number'] ?? '').isNotEmpty) ...[
//                     const SizedBox(height: 6),
//                     Text('Vehicle: ${p?['vehicle_number']}',
//                         style: GoogleFonts.poppins(color: Colors.white70)),
//                   ]
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatsPanel() {
//     final stats = _userStats ?? {};
//     final textStyle = GoogleFonts.poppins(
//         color: Colors.white,
//         fontWeight: FontWeight.bold,
//         fontSize: 18,
//         letterSpacing: 0.2);

//     Widget _statCard(String label, String value) {
//       return Expanded(
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 8),
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(24),
//             color: Colors.white.withOpacity(0.12),
//             boxShadow: [
//               BoxShadow(
//                   color: Colors.deepPurpleAccent.withOpacity(0.26),
//                   blurRadius: 14,
//                   offset: const Offset(0, 8))
//             ],
//           ),
//           child: Column(
//             children: [
//               Text(value, style: textStyle),
//               const SizedBox(height: 8),
//               Text(label,
//                   style: GoogleFonts.poppins(
//                       color: Colors.white70, fontWeight: FontWeight.w600)),
//             ],
//           ),
//         ),
//       );
//     }

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _statCard('Reports Submitted', '${stats['totalReports'] ?? 0}'),
//         _statCard('Issues Resolved', '${stats['totalResolved'] ?? 0}'),
//         _statCard('Detection Status', stats['detectionStatus'] ?? 'Inactive'),
//       ],
//     );
//   }

//   Widget _buildRecentActivities() {
//     final activities =
//         (_profileData?['recent_activities'] as List<dynamic>?) ?? [];

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Recent Activity',
//             style: GoogleFonts.poppins(
//                 color: Colors.deepPurpleAccent,
//                 fontWeight: FontWeight.w700,
//                 fontSize: 22,
//                 letterSpacing: 0.6)),
//         const SizedBox(height: 16),
//         if (activities.isEmpty)
//           Text('No recent activities found.',
//               style: GoogleFonts.poppins(color: Colors.white54, fontSize: 16)),
//         ...activities.map((act) {
//           return RecentActivityTile(
//             type: act['type'] ?? 'Activity',
//             description: act['description'] ?? '',
//             date: act['date'] ?? '',
//             color: Colors.deepPurpleAccent,
//           );
//         }).toList(),
//       ],
//     );
//   }

//   Widget _buildActionButtons(Color primaryPurple) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         ElevatedButton.icon(
//           icon: const Icon(Icons.edit),
//           label: const Text('Edit Profile'),
//           style: ElevatedButton.styleFrom(
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             backgroundColor: primaryPurple,
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//             textStyle:
//                 GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
//           ),
//           onPressed: _navigateToEditProfile,
//         ),
//         const SizedBox(height: 16),
//         OutlinedButton.icon(
//           icon: const Icon(Icons.logout, color: Colors.deepPurpleAccent),
//           label: const Text('Logout', style: TextStyle(color: Colors.white)),
//           style: OutlinedButton.styleFrom(
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             side: const BorderSide(color: Colors.deepPurpleAccent, width: 2),
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//           ),
//           onPressed: _isLoggingOut ? null : _handleLogout,
//         ),
//       ],
//     );
//   }
// }
//without backendimport 'dart:io';






//
//
//
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:potholes_predictor/screens/profile/widgets/profile_picture.dart';
// import 'package:potholes_predictor/screens/profile/widgets/recent_activity_tile.dart';
//
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen>
//     with SingleTickerProviderStateMixin {
//   Map<String, dynamic>? _profileData;
//   Map<String, dynamic>? _userStats;
//   bool _isLoading = true;
//   bool _isLoggingOut = false;
//   File? _profileImage;
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadMockProfileData();
//
//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 900),
//     );
//     _fadeAnimation =
//         CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
//   }
//
//   Future<void> _loadMockProfileData() async {
//     setState(() {
//       _isLoading = true;
//     });
//
//     await Future.delayed(const Duration(milliseconds: 600));
//     final mockProfile = {
//       'profile_image': null,
//       'full_name': 'A. User',
//       'role': 'Field Surveyor',
//       'email': 'user@example.com',
//       'phone': '+91 9876543210',
//       'vehicle_number': 'MH12XY7890',
//       'recent_activities': [
//         {
//           'type': 'Report',
//           'description': 'Submitted report for NH4',
//           'date': '2025-10-05'
//         },
//         {
//           'type': 'Resolved',
//           'description': 'Resolved issue at Market Road',
//           'date': '2025-10-04'
//         },
//       ],
//     };
//     final mockStats = {
//       'totalReports': 22,
//       'totalResolved': 18,
//       'detectionStatus': 'Active',
//     };
//
//     setState(() {
//       _profileData = mockProfile;
//       _userStats = mockStats;
//       _isLoading = false;
//     });
//     _fadeController.forward();
//   }
//
//   void _navigateToEditProfile() async {
//     final changed =
//         await Navigator.pushNamed(context, '/edit_profile') as bool?;
//     if (changed == true) {
//       await _loadMockProfileData();
//     }
//   }
//
//   void _reportIssueShortcut() {
//     Navigator.pushNamed(context, '/camera');
//   }
//
//   Future<bool> _showLogoutConfirmation() async {
//     return await showDialog<bool>(
//           context: context,
//           builder: (_) => AlertDialog(
//             title: const Text('Confirm Logout'),
//             content: const Text('Are you sure you want to log out?'),
//             actions: [
//               TextButton(
//                   onPressed: () => Navigator.pop(context, false),
//                   child: const Text('Cancel')),
//               TextButton(
//                   onPressed: () => Navigator.pop(context, true),
//                   child: const Text('Logout')),
//             ],
//           ),
//         ) ??
//         false;
//   }
//
//   Future<void> _handleLogout() async {
//     final confirm = await _showLogoutConfirmation();
//     if (!confirm) return;
//
//     setState(() {
//       _isLoggingOut = true;
//     });
//
//     await Future.delayed(const Duration(seconds: 1));
//
//     setState(() {
//       _isLoggingOut = false;
//     });
//
//     Navigator.pushReplacementNamed(context, '/login');
//   }
//
//   @override
//   void dispose() {
//     _fadeController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const faintBlue1 = Color(0xFFE0F0FF);
//     const faintBlue2 = Color(0xFFDAEBFF);
//     const navyText = Color(0xFF222B45);
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 2,
//         backgroundColor: faintBlue2,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: navyText),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Profile',
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//             color: navyText,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         label: const Text('Report Issue'),
//         icon: const Icon(Icons.report_problem_outlined),
//         backgroundColor: faintBlue2,
//         foregroundColor: navyText,
//         onPressed: _reportIssueShortcut,
//       ),
//       body: _isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : FadeTransition(
//               opacity: _fadeAnimation,
//               child: RefreshIndicator(
//                 onRefresh: _loadMockProfileData,
//                 child: CustomScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   slivers: [
//                     SliverPadding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 20, vertical: 16),
//                       sliver: SliverToBoxAdapter(
//                         child: Column(
//                           children: [
//                             _buildProfileHeader(
//                                 navyText, faintBlue1, faintBlue2),
//                             const SizedBox(height: 24),
//                             _buildStatsPanel(navyText, faintBlue2),
//                             const SizedBox(height: 32),
//                             _buildRecentActivities(navyText, faintBlue2),
//                             const SizedBox(height: 40),
//                             _buildActionButtons(faintBlue2, navyText),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }
//
//   Widget _buildProfileHeader(
//       Color navyText, Color faintBlue1, Color faintBlue2) {
//     final p = _profileData;
//     return Card(
//       elevation: 6,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//       color: faintBlue1.withOpacity(0.27),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Row(
//           children: [
//             ProfilePicture(
//               radius: 60,
//               imageFile: _profileImage,
//               imageUrl: p?['profile_image'],
//               onEditPressed: () {},
//               overlayColor: faintBlue2,
//             ),
//             const SizedBox(width: 24),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     p?['full_name'] ?? 'Unknown User',
//                     style: GoogleFonts.poppins(
//                       color: navyText,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 22,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     p?['role'] ?? 'User',
//                     style: GoogleFonts.poppins(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: faintBlue2,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(p?['email'] ?? '',
//                       style: GoogleFonts.poppins(
//                           color: navyText.withOpacity(0.8))),
//                   const SizedBox(height: 6),
//                   Text(p?['phone'] ?? '',
//                       style: GoogleFonts.poppins(
//                           color: navyText.withOpacity(0.7))),
//                   if ((p?['vehicle_number'] ?? '').isNotEmpty) ...[
//                     const SizedBox(height: 6),
//                     Text(
//                       'Vehicle: ${p?['vehicle_number']}',
//                       style:
//                           GoogleFonts.poppins(color: navyText.withOpacity(0.7)),
//                     )
//                   ],
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStatsPanel(Color navyText, Color accent) {
//     final stats = _userStats ?? {};
//     final textStyle = GoogleFonts.poppins(
//       color: navyText,
//       fontWeight: FontWeight.bold,
//       fontSize: 19,
//       letterSpacing: 0.2,
//     );
//
//     Widget _statCard(String label, String value, Color color) {
//       return Expanded(
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 8),
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(24),
//             color: color.withOpacity(0.10),
//             boxShadow: [
//               BoxShadow(
//                 color: color.withOpacity(0.13),
//                 blurRadius: 14,
//                 offset: const Offset(0, 8),
//               )
//             ],
//           ),
//           child: Column(
//             children: [
//               Text(value, style: textStyle),
//               const SizedBox(height: 8),
//               Text(label,
//                   style: GoogleFonts.poppins(
//                       color: navyText.withOpacity(0.70),
//                       fontWeight: FontWeight.w600)),
//             ],
//           ),
//         ),
//       );
//     }
//
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _statCard('Reports Submitted', '${stats['totalReports'] ?? 0}', accent),
//         _statCard('Issues Resolved', '${stats['totalResolved'] ?? 0}', accent),
//         _statCard(
//             'Detection Status', stats['detectionStatus'] ?? 'Inactive', accent),
//       ],
//     );
//   }
//
//   Widget _buildRecentActivities(Color navyText, Color accent) {
//     final activities =
//         (_profileData?['recent_activities'] as List<dynamic>?) ?? [];
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Recent Activity',
//             style: GoogleFonts.poppins(
//                 color: accent,
//                 fontWeight: FontWeight.w700,
//                 fontSize: 22,
//                 letterSpacing: 0.5)),
//         const SizedBox(height: 16),
//         if (activities.isEmpty)
//           Text('No recent activities found.',
//               style: GoogleFonts.poppins(
//                   color: navyText.withOpacity(0.5), fontSize: 16)),
//         ...activities.map((act) {
//           return RecentActivityTile(
//             type: act['type'] ?? 'Activity',
//             description: act['description'] ?? '',
//             date: act['date'] ?? '',
//             color: accent,
//           );
//         }).toList(),
//       ],
//     );
//   }
//
//   Widget _buildActionButtons(Color accent, Color navyText) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         ElevatedButton.icon(
//           icon: const Icon(Icons.edit),
//           label: const Text('Edit Profile'),
//           style: ElevatedButton.styleFrom(
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             backgroundColor: accent,
//             foregroundColor: navyText,
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//             textStyle:
//                 GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
//           ),
//           onPressed: _navigateToEditProfile,
//         ),
//         const SizedBox(height: 16),
//         OutlinedButton.icon(
//           icon: Icon(Icons.logout, color: accent),
//           label: Text('Logout', style: TextStyle(color: navyText)),
//           style: OutlinedButton.styleFrom(
//             padding: const EdgeInsets.symmetric(vertical: 14),
//             side: BorderSide(color: accent, width: 2),
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
//           ),
//           onPressed: _isLoggingOut ? null : _handleLogout,
//         ),
//       ],
//     );
//   }
// }



import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:potholes_predictor/screens/profile/widgets/profile_picture.dart';
//import 'package:potholes_predictor/screens/profile/widgets/recent_activity.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  Map<String, dynamic>? _profileData;
  Map<String, dynamic>? _userStats;
  bool _isLoading = true;
  bool _isLoggingOut = false;
  File? _profileImage;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _loadMockProfileData();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
  }

  Future<void> _loadMockProfileData() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(milliseconds: 600));
    final mockProfile = {
      'profile_image': null,
      'full_name': 'A. User',
      'role': 'Field Surveyor',
      'email': 'user@example.com',
      'phone': '+91 9876543210',
      'vehicle_number': 'MH12XY7890',
      'recent_activity': [
        {
          'type': 'Report',
          'description': 'Submitted report for NH4',
          'date': '2025-05-10'
        },
        {
          'type': 'Resolved',
          'description': 'Resolved issue at Market Road',
          'date': '2025-04-10'
        },
      ],
    };
    final mockStats = {
      'totalReports': 22,
      'totalResolved': 18,
      'detectionStatus': 'Active',
    };

    setState(() {
      _profileData = mockProfile;
      _userStats = mockStats;
      _isLoading = false;
    });
    _fadeController.forward();
  }

  void _navigateToEditProfile() {
    // Implement navigation to edit profile screen here
  }

  void _reportIssueShortcut() {
    // Implement navigation to reporting screen here
  }

  Future<bool> _showLogoutConfirmation() async {
    return await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Logout')),
        ],
      ),
    ) ??
        false;
  }

  Future<void> _handleLogout() async {
    final logoutConfirmed = await _showLogoutConfirmation();
    if (!logoutConfirmed) return;

    setState(() {
      _isLoggingOut = true;
    });

    // Add logout logic here, like clearing session, etc.

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoggingOut = false;
    });

    // Navigate to login screen:
    Navigator.of(context).pushReplacementNamed('/login');
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = Colors.white;
    final Color faintBlueLight = const Color(0xFFE4F0FF);
    final Color faintBlue = const Color(0xFF659cef);
    final Color darkerText = Colors.black87;
    final Color lighterText = Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        elevation: 2,
        backgroundColor: faintBlueLight,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: darkerText),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: darkerText,
          ),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Report Issue'),
        icon: const Icon(Icons.report_problem_outlined),
        backgroundColor: faintBlue,
        foregroundColor: lighterText,
        onPressed: _reportIssueShortcut,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : FadeTransition(
        opacity: _fadeAnimation,
        child: RefreshIndicator(
          onRefresh: _loadMockProfileData,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildProfileHeader(darkerText, faintBlueLight, faintBlue),
                    const SizedBox(height: 24),
                    _buildStatsPanel(darkerText, faintBlue),
                    const SizedBox(height: 32),
                    _buildRecentActivity(darkerText, faintBlue),
                    const SizedBox(height: 40),
                    _buildActionButtons(faintBlue, lighterText),
                  ]),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(Color textColor, Color bgLight, Color accent) {
    final profile = _profileData;

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      color: bgLight.withOpacity(0.35),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: accent.withOpacity(0.3),
              backgroundImage: _profileImage != null
                  ? FileImage(_profileImage!)
                  : null,
              child: _profileImage == null
                  ? Icon(Icons.account_circle_rounded, size: 80, color: accent)
                  : null,
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile?['full_name'] ?? "Unknown User",
                    style: GoogleFonts.poppins(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      shadows: const [Shadow(color: Colors.white, blurRadius: 4)],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    profile?['role'] ?? "User",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                      shadows: const [Shadow(color: Colors.white, blurRadius: 2)],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(profile?['email'] ?? "",
                      style: GoogleFonts.poppins(color: Colors.black87)),
                  const SizedBox(height: 6),
                  Text(profile?['phone'] ?? "",
                      style: GoogleFonts.poppins(color: Colors.black87)),
                  if ((profile?['vehicle_number'] ?? "").isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Text(
                        "Vehicle: ${profile?['vehicle_number']}",
                        style: GoogleFonts.poppins(color: Colors.black87),
                      ),
                    )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsPanel(Color textColor, Color accent) {
    final stats = _userStats ?? {};
    TextStyle statNumberStyle = GoogleFonts.poppins(
      color: Colors.black87,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    );
    TextStyle statLabelStyle = GoogleFonts.poppins(
      color: Colors.black54,
      fontWeight: FontWeight.w500,
      fontSize: 14,
    );

    Widget panelItem(String label, String value, Color background) {
      return Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: background.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(value, style: statNumberStyle),
              const SizedBox(height: 6),
              Text(label, style: statLabelStyle),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        panelItem("Submitted Reports", "${stats['totalReports'] ?? 0}", accent),
        panelItem("Resolved Issues", "${stats['totalResolved'] ?? 0}", accent),
        panelItem("Status", stats['detectionStatus'] ?? "Inactive", accent),
      ],
    );
  }

  Widget _buildRecentActivity(Color textColor, Color accent) {
    final activities = (_profileData?['recent_activity'] ?? []) as List<dynamic>;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        if (activities.isEmpty)
          Text(
            'No recent activity found.',
            style: GoogleFonts.poppins(color: Colors.grey, fontSize: 16),
          ),
        ...activities.map((act) {
          String activityType = act['type'] ?? 'Activity';
          String description = act['description'] ?? '';
          String date = act['date'] ?? '';
          IconData iconData = activityType == 'Report'
              ? Icons.report
              : activityType == 'Resolved'
              ? Icons.check_circle
              : Icons.help_outline;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  iconData,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        description,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        date,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );

  }

  Widget _buildActionButtons(Color accent, Color textColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: _navigateToEditProfile,
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            textStyle: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          child: const Text("Edit Profile"),
        ),
        const SizedBox(height: 16),
        OutlinedButton(
            onPressed: _isLoggingOut ? null : _handleLogout,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: accent, width: 2),
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text("Logout",
                style: GoogleFonts.poppins(
                    color: accent, fontWeight: FontWeight.w700, fontSize: 16)))
      ],
    );
  }
}

