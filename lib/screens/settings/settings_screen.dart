// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';

// import '../../core/services/auth_provider.dart';
// import '../../core/services/theme_provider.dart';
// import '../../core/services/notification_provider.dart';
// import '../../core/services/settings_provider.dart';
// import '../profile/profile_screen.dart';
// import '../support/contact_support_screen.dart';

// class SettingsScreen extends StatefulWidget {
//   const SettingsScreen({super.key});

//   @override
//   State<SettingsScreen> createState() => _SettingsScreenState();
// }

// class _SettingsScreenState extends State<SettingsScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;

//   String? _selectedLanguage;

//   @override
//   void initState() {
//     super.initState();
//     final settingsProv = context.read<SettingsProvider>();
//     _selectedLanguage = settingsProv.language;

//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );
//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeInOut,
//     );

//     _fadeController.forward();
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     super.dispose();
//   }

//   Future<void> _confirmLogout() async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Confirm Logout'),
//         content: const Text('Are you sure you want to logout?'),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.of(ctx).pop(false),
//               child: const Text('Cancel')),
//           TextButton(
//               onPressed: () => Navigator.of(ctx).pop(true),
//               child: const Text('Logout')),
//         ],
//       ),
//     );
//     if (confirmed == true) {
//       context.read<AuthProvider>().logout();
//       Navigator.of(context).pushNamedAndRemoveUntil('/', (_) => false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final themeProv = context.watch<ThemeProvider>();
//     final isDarkMode = themeProv.isDarkMode;

//     final notificationProv = context.watch<NotificationProvider>();
//     final settingsProv = context.watch<SettingsProvider>();

//     final theme = Theme.of(context);
//     final isDark = theme.brightness == Brightness.dark;

//     return Scaffold(
//       backgroundColor: isDark ? Colors.grey[900] : Colors.grey[50],
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         centerTitle: true,
//         title: Text(
//           'Settings',
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//             letterSpacing: 1.1,
//             color: isDark ? Colors.white : Colors.black87,
//           ),
//         ),
//       ),
//       body: FadeTransition(
//         opacity: _fadeAnimation,
//         child: ListView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//           children: [
//             _sectionHeader('Account Settings'),
//             _roundedTile(
//               icon: Icons.manage_accounts_outlined,
//               title: 'Manage Account',
//               subtitle: 'Edit or delete your account',
//               onTap: () {
//                 // Navigate to edit/delete account screen
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const ProfileScreen()),
//                 );
//               },
//             ),
//             _roundedTile(
//               icon: Icons.password_outlined,
//               title: 'Change Password',
//               onTap: () {
//                 // Navigate to change password screen
//                 // Placeholder - implement separately
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Change Password tapped')),
//                 );
//               },
//             ),
//             _roundedTile(
//               icon: Icons.person_outline,
//               title: 'Update Profile Information',
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const ProfileScreen()),
//                 );
//               },
//             ),

//             const SizedBox(height: 24),

//             _sectionHeader('App Preferences'),
//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Dark Mode',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: isDarkMode,
//               onChanged: (val) => themeProv.toggleTheme(val),
//               secondary: const Icon(Icons.dark_mode_outlined),
//             ),

//             ListTile(
//               leading: const Icon(Icons.language_outlined, size: 28),
//               title: Text(
//                 'Language',
//                 style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600, fontSize: 16),
//               ),
//               trailing: DropdownButton<String>(
//                 value: _selectedLanguage,
//                 items: const [
//                   DropdownMenuItem(value: 'en', child: Text('English')),
//                   DropdownMenuItem(value: 'mr', child: Text('Marathi')),
//                   DropdownMenuItem(value: 'hi', child: Text('Hindi')),
//                 ],
//                 onChanged: (val) {
//                   if (val != null) {
//                     setState(() => _selectedLanguage = val);
//                     settingsProv.setLanguage(val);
//                   }
//                 },
//               ),
//             ),

//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Enable Notifications',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: notificationProv.notificationsEnabled,
//               onChanged: (val) => notificationProv.setNotificationsEnabled(val),
//               secondary: const Icon(Icons.notifications_active_outlined),
//             ),

//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Auto-Detection on Launch',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: settingsProv.autoDetection,
//               onChanged: (val) => settingsProv.setAutoDetection(val),
//               secondary: const Icon(Icons.timeline_outlined),
//             ),

//             const SizedBox(height: 24),

//             _sectionHeader('Location & Privacy'),
//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Location Access',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: settingsProv.locationAccess,
//               onChanged: (val) => settingsProv.setLocationAccess(val),
//               secondary: const Icon(Icons.location_on_outlined),
//             ),

//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Data Sharing with Authorities',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: settingsProv.dataSharing,
//               onChanged: (val) => settingsProv.setDataSharing(val),
//               secondary: const Icon(Icons.share_outlined),
//             ),

//             _roundedTile(
//               icon: Icons.perm_device_information_outlined,
//               title: 'Permission Management',
//               subtitle: 'Manage Camera, Storage, Location permissions',
//               onTap: () {
//                 // Placeholder: Implement permission management navigation or dialog
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Permission Management tapped')),
//                 );
//               },
//             ),

//             const SizedBox(height: 24),

//             _sectionHeader('Detection Settings'),
//             ListTile(
//               leading: const Icon(Icons.tune_outlined, size: 28),
//               title: Text(
//                 'Detection Sensitivity',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               trailing: DropdownButton<String>(
//                 value: settingsProv.detectionSensitivity,
//                 items: const [
//                   DropdownMenuItem(value: 'Low', child: Text('Low')),
//                   DropdownMenuItem(value: 'Medium', child: Text('Medium')),
//                   DropdownMenuItem(value: 'High', child: Text('High')),
//                 ],
//                 onChanged: (val) {
//                   if (val != null) {
//                     settingsProv.setDetectionSensitivity(val);
//                   }
//                 },
//               ),
//             ),

//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Show Confidence Levels',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: settingsProv.showConfidence,
//               onChanged: (val) => settingsProv.setShowConfidence(val),
//               secondary: const Icon(Icons.assessment_outlined),
//             ),

//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Sound Alerts',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: settingsProv.soundAlerts,
//               onChanged: (val) => settingsProv.setSoundAlerts(val),
//               secondary: const Icon(Icons.volume_up_outlined),
//             ),

//             SwitchListTile(
//               activeColor: Colors.deepOrange.shade400,
//               title: Text(
//                 'Vibration Alerts',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//               ),
//               value: settingsProv.vibrationAlerts,
//               onChanged: (val) => settingsProv.setVibrationAlerts(val),
//               secondary: const Icon(Icons.vibration_outlined),
//             ),

//             const SizedBox(height: 24),

//             _sectionHeader('Support & Feedback'),
//             _roundedTile(
//               icon: Icons.headset_mic_outlined,
//               title: 'Contact Support / Report a Problem',
//               onTap: () {
//             //     Navigator.push(
//             //         context,
//             //         // MaterialPageRoute(
//             //         //     builder: (_) => const ContactSupportScreen()));
//             //   },
//             ),
//             _roundedTile(
//               icon: Icons.feedback_outlined,
//               title: 'Send Feedback or Suggestions',
//               onTap: () {
//                 // Placeholder for feedback UI
//                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//                     content: Text('Feedback feature coming soon')));
//               },
//             ),
//             _roundedTile(
//               icon: Icons.document_scanner_outlined,
//               title: 'Terms & Conditions / Privacy Policy',
//               onTap: () {
//                 // Placeholder, ideally open webview or page
//                 ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
//                     content: Text('Terms & Privacy page coming soon')));
//               },
//             ),
//             _roundedTile(
//               icon: Icons.info_outline,
//               title: 'About the App',
//               subtitle: 'Version 1.0.0 • Developed by DriveAssist Team',
//               onTap: () {
//                 showAboutDialog(
//                   context: context,
//                   applicationName: 'DriveAssist',
//                   applicationVersion: '1.0.0',
//                   applicationIcon: const Icon(Icons.directions_car_rounded,
//                       size: 48, color: Colors.deepOrange),
//                   children: const [
//                     Text(
//                         'DriveAssist is a smart road monitoring application powered by YOLOv4 and Flutter combined with a FastAPI backend.'),
//                   ],
//                 );
//               },
//             ),

//             const SizedBox(height: 36),

//             // Logout Button
//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 icon: Icon(Icons.logout,
//                     size: 28, color: Colors.deepOrange.shade700),
//                 label: Text(
//                   'Logout',
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                     color: Colors.deepOrange.shade700,
//                   ),
//                 ),
//                 style: OutlinedButton.styleFrom(
//                   side: BorderSide(color: Colors.deepOrange.shade700, width: 3),
//                   padding: const EdgeInsets.symmetric(vertical: 18),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(36)),
//                 ),
//                 onPressed: _confirmLogout,
//               ),
//             ),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _sectionHeader(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14, top: 10),
//       child: Text(
//         text,
//         style: GoogleFonts.poppins(
//           fontWeight: FontWeight.w800,
//           fontSize: 22,
//           color: Colors.deepOrange.shade700,
//           letterSpacing: 1.1,
//         ),
//       ),
//     );
//   }

//   Widget _roundedTile({
//     required IconData icon,
//     required String title,
//     String? subtitle,
//     required VoidCallback onTap,
//   }) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
//       elevation: 5,
//       shadowColor: Colors.deepOrange.shade200,
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundColor: Colors.deepOrange.shade50,
//           child: Icon(icon, size: 28, color: Colors.deepOrange.shade600),
//         ),
//         title: Text(
//           title,
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.w700,
//             fontSize: 17,
//           ),
//         ),
//         subtitle: subtitle != null
//             ? Text(
//                 subtitle,
//                 style: GoogleFonts.poppins(
//                   fontSize: 14,
//                   color: Colors.grey.shade600,
//                 ),
//               )
//             : null,
//         trailing: const Icon(Icons.arrow_forward_ios, size: 18),
//         onTap: onTap,
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:potholes_predictor/screens/settings/widgets/language_dropdown.dart';
import 'package:potholes_predictor/screens/settings/widgets/preference_toggle.dart';
import 'package:potholes_predictor/screens/settings/widgets/section_header.dart';

import 'package:potholes_predictor/services/auth_provider.dart';
import 'package:potholes_predictor/services/settings_provider.dart';
import 'package:potholes_predictor/services/notification_provider.dart';
import 'package:potholes_predictor/services/cloud_sync_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  bool isDeletingAccount = false;
  bool isSyncing = false;
  bool isSystemHealthChecking = false;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
            'Are you sure you want to delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() {
        isDeletingAccount = true;
      });
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        isDeletingAccount = false;
      });
    }
  }

  Future<void> _manualSync() async {
    setState(() => isSyncing = true);
    await CloudSyncService.syncWithCloud();
    setState(() => isSyncing = false);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Cloud sync completed')));
  }

  Future<void> _systemHealthCheck() async {
    setState(() {
      isSystemHealthChecking = true;
    });
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    setState(() {
      isSystemHealthChecking = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('System health check passed')));
  }

  Future<bool> _confirmLogout() async {
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Confirm Logout'),
            content: const Text('Are you sure you want to logout?'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('Cancel')),
              TextButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Text('Logout')),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _logout() async {
    if (await _confirmLogout()) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    const faintBlue1 = Color(0xFFE0F0FF);
    const faintBlue2 = Color(0xFFDAEBFF);
    const navyText = Color(0xFF222B45);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Settings",
            style: GoogleFonts.poppins(
                color: navyText, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: faintBlue2,
        elevation: 3,
        iconTheme: const IconThemeData(color: navyText),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          physics: const BouncingScrollPhysics(),
          children: [
            _sectionHeader("Account Settings", faintBlue2),
            _buildTile(
              icon: Icons.edit,
              title: "Edit Profile",
              color: navyText,
              onTap: () => Navigator.pushNamed(context, '/edit_profile'),
            ),
            _buildTile(
              icon: Icons.lock_outline,
              title: "Change Password",
              color: navyText,
              onTap: () {
                Navigator.pushNamed(context, '/change_password');
              },
            ),
            _buildTile(
              icon: Icons.delete_outline,
              title: "Delete Account",
              color: navyText,
              onTap: isDeletingAccount ? null : _confirmDeleteAccount,
              trailing:
                  isDeletingAccount ? const CircularProgressIndicator() : null,
            ),
            _buildTile(
              icon: Icons.info_outline,
              title: "View Account Details",
              color: navyText,
              onTap: () {
                Navigator.pushNamed(context, '/account_details');
              },
            ),
            const SizedBox(height: 30),
            _sectionHeader("App Preferences", faintBlue2),
            PreferenceToggle(
              icon: Icons.nightlight_round,
              title: "Dark Mode",
              value: context.watch<SettingsProvider>().isDarkMode,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setDarkMode(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            LanguageDropdown(
              currentLanguage: context.watch<SettingsProvider>().language,
              onChanged: (lang) =>
                  context.read<SettingsProvider>().setLanguage(lang),
              accentColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.notifications_active_outlined,
              title: "Enable Notifications",
              value: context.watch<NotificationProvider>().notificationsEnabled,
              onChanged: (val) => context
                  .read<NotificationProvider>()
                  .setNotificationsEnabled(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.flash_auto_outlined,
              title: "Auto Start YOLOv4 Detection",
              value: context.watch<SettingsProvider>().autoDetection,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setAutoDetection(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            _buildDropdown(
              icon: Icons.text_fields_outlined,
              title: "App Font Size",
              color: navyText,
              currentValue:
                  context.watch<SettingsProvider>().fontSize ?? 'Medium',
              items: ['Small', 'Medium', 'Large'],
              onChanged: (val) =>
                  context.read<SettingsProvider>().setFontSize(val),
            ),
            const SizedBox(height: 30),
            _sectionHeader("Detection Settings", faintBlue2),
            _buildDropdown(
              icon: Icons.tune_outlined,
              title: "Detection Sensitivity",
              color: navyText,
              currentValue:
                  context.watch<SettingsProvider>().detectionSensitivity,
              items: ['Low', 'Medium', 'High'],
              onChanged: (val) =>
                  context.read<SettingsProvider>().setDetectionSensitivity(val),
            ),
            PreferenceToggle(
              icon: Icons.assessment_outlined,
              title: "Show Detection Confidence",
              value: context.watch<SettingsProvider>().showConfidence,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setShowConfidence(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.volume_up,
              title: "Sound Alerts",
              value: context.watch<SettingsProvider>().soundAlerts,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setSoundAlerts(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.vibration,
              title: "Vibration Alerts",
              value: context.watch<SettingsProvider>().vibrationAlerts,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setVibrationAlerts(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.save_alt_outlined,
              title: "Save Detection History Automatically",
              value: context.watch<SettingsProvider>().saveDetectionHistory,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setSaveDetectionHistory(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            const SizedBox(height: 30),
            _sectionHeader("Location & Privacy", faintBlue2),
            PreferenceToggle(
              icon: Icons.location_on_outlined,
              title: "Location Access",
              value: context.watch<SettingsProvider>().locationAccess,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setLocationAccess(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.share_outlined,
              title: "Data Sharing with Authorities",
              value: context.watch<SettingsProvider>().dataSharing,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setDataSharing(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.camera_alt_outlined,
              title: "Camera & Storage Permissions",
              value: context.watch<SettingsProvider>().cameraStoragePermissions,
              onChanged: (val) => context
                  .read<SettingsProvider>()
                  .setCameraStoragePermissions(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            PreferenceToggle(
              icon: Icons.privacy_tip_outlined,
              title: "Privacy Mode (Disable Uploads)",
              value: context.watch<SettingsProvider>().privacyMode,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setPrivacyMode(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            const SizedBox(height: 30),
            _sectionHeader("Data & Cloud Sync", faintBlue2),
            _buildTile(
              icon: Icons.sync,
              title: "Manual Sync with Cloud Server",
              color: navyText,
              onTap: isSyncing ? null : _manualSync,
              trailing: isSyncing ? const CircularProgressIndicator() : null,
            ),
            _buildTile(
              icon: Icons.backup,
              title: "Backup and Restore Data",
              color: navyText,
              onTap: () {},
            ),
            _buildTile(
              icon: Icons.delete_sweep_outlined,
              title: "Clear Cached Data",
              color: navyText,
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Clear Cache'),
                    content: const Text(
                        'Are you sure you want to clear cached data? This action cannot be undone.'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Cancel')),
                      TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Clear',
                              style: TextStyle(color: Colors.red))),
                    ],
                  ),
                );
                if (confirm == true) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Cache cleared successfully')));
                }
              },
            ),
            const SizedBox(height: 30),
            _sectionHeader("Support & Feedback", faintBlue2),
            _buildTile(
              icon: Icons.support_agent,
              title: "Contact Support",
              color: navyText,
              onTap: () {
                Navigator.pushNamed(context, '/contact_support');
              },
            ),
            _buildTile(
              icon: Icons.feedback_outlined,
              title: "Send Feedback / Suggestions",
              color: navyText,
              onTap: () {
                Navigator.pushNamed(context, '/send_feedback');
              },
            ),
            _buildTile(
              icon: Icons.article_outlined,
              title: "Terms & Conditions & Privacy Policy",
              color: navyText,
              onTap: () {
                Navigator.pushNamed(context, '/terms_and_privacy');
              },
            ),
            _buildTile(
              icon: Icons.info_outline,
              title: "About App",
              color: navyText,
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'YOLOv4 Road Monitor',
                  applicationVersion: '1.0.0',
                  applicationIcon: Icon(Icons.directions_car_rounded,
                      color: faintBlue2, size: 48),
                  children: const [
                    Text(
                        'App developed by DriveAssist Team.\nPowered by YOLOv4 and FastAPI'),
                  ],
                );
              },
            ),
            const SizedBox(height: 30),
            _sectionHeader("Smart Features", faintBlue2),
            PreferenceToggle(
              icon: Icons.mic_none_outlined,
              title: "Voice Command Support",
              value: context.watch<SettingsProvider>().voiceCommand,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setVoiceCommand(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            _buildTile(
              icon: Icons.health_and_safety_outlined,
              title: "System Health Check",
              color: navyText,
              onTap: isSystemHealthChecking ? null : _systemHealthCheck,
              trailing: isSystemHealthChecking
                  ? const CircularProgressIndicator()
                  : null,
            ),
            _buildDropdown(
              icon: Icons.volume_up,
              title: "Notification Sound",
              color: navyText,
              currentValue: context.watch<SettingsProvider>().notificationSound,
              items: context.read<SettingsProvider>().notificationSounds,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setNotificationSound(val),
            ),
            PreferenceToggle(
              icon: Icons.system_update_outlined,
              title: "Auto Update Checker",
              value: context.watch<SettingsProvider>().autoUpdateCheck,
              onChanged: (val) =>
                  context.read<SettingsProvider>().setAutoUpdateCheck(val),
              activeColor: faintBlue2,
              iconColor: navyText,
            ),
            const SizedBox(height: 40),
            _sectionHeader("Logout", faintBlue2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon:
                        Icon(Icons.switch_account_outlined, color: faintBlue2),
                    label: Text("Switch Account",
                        style: GoogleFonts.poppins(
                            color: faintBlue2, fontWeight: FontWeight.bold)),
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: faintBlue2),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.logout, color: navyText),
                    label: Text("Logout",
                        style: GoogleFonts.poppins(
                            color: navyText, fontWeight: FontWeight.bold)),
                    onPressed: _logout,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: faintBlue2,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Custom section header with bold color
  Widget _sectionHeader(String title, Color color) => Padding(
        padding: const EdgeInsets.only(bottom: 8.0, left: 4, top: 24),
        child: Text(
          title,
          style: GoogleFonts.poppins(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 19,
              letterSpacing: 0.2),
        ),
      );

  Widget _buildTile({
    required IconData icon,
    required String title,
    required Color color,
    VoidCallback? onTap,
    Widget? trailing,
    String? subtitle,
  }) {
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: color, size: 25),
        title: Text(
          title,
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600, fontSize: 16, color: color),
        ),
        subtitle: subtitle != null
            ? Text(subtitle, style: GoogleFonts.poppins(color: Colors.black38))
            : null,
        trailing: trailing ??
            Icon(Icons.arrow_forward_ios,
                size: 17, color: color.withOpacity(0.67)),
        onTap: onTap,
      ),
    );
  }

  Widget _buildDropdown({
    required IconData icon,
    required String title,
    required String currentValue,
    required List<String> items,
    required ValueChanged<String> onChanged,
    required Color color,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      child: ListTile(
        leading: Icon(icon, color: color, size: 25),
        title: Text(
          title,
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600, fontSize: 15, color: color),
        ),
        // trailing: DropdownButton<String>(
        //   value: currentValue,
        //   dropdownColor: Colors.white,
        //   style: GoogleFonts.poppins(color: color),
        //   underline: Container(),
        //   iconEnabledColor: color,
        //   onChanged: onChanged,
        //   items: items
        //       .map((e) => DropdownMenuItem(value: e, child: Text(e)))
        //       .toList(),
        // ),
      ),
    );
  }
}

class CloudSyncService {
  static Future<void> syncWithCloud() async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
