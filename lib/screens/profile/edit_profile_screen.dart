import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, dynamic> profileData;
  final File? currentImageFile;

  const EditProfileScreen({
    Key? key,
    required this.profileData,
    this.currentImageFile,
  }) : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _vehicleController;
  String _role = 'Driver';

  File? _profileImage;
  bool _isSaving = false;

  final List<String> _roles = ['Driver', 'Citizen', 'Government Official'];

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final data = widget.profileData;
    _nameController = TextEditingController(text: data['full_name'] ?? '');
    _emailController = TextEditingController(text: data['email'] ?? '');
    _phoneController = TextEditingController(text: data['phone'] ?? '');
    _vehicleController =
        TextEditingController(text: data['vehicle_number'] ?? '');
    _role = data['role'] ?? 'Driver';
    _profileImage = widget.currentImageFile;
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _profileImage = File(picked.path));
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      // TODO: Add your logic to upload profile image (if changed),
      // and update profile info via backend API here

      await Future.delayed(const Duration(seconds: 2)); // simulate network

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully')));
      Navigator.of(context).pop(true); // signal successful save to caller
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update profile: $e')));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _vehicleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const dpurple = Color(0xFF6D3B8A);

    return Scaffold(
      backgroundColor: const Color(0xFF1B1B2F),
      appBar: AppBar(
        backgroundColor: dpurple,
        title: Text(
          'Edit Profile',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            elevation: 6,
            color: const Color(0xFF252546),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28.0, vertical: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 66,
                          backgroundColor: dpurple.withOpacity(0.3),
                          backgroundImage: _profileImage != null
                              ? FileImage(_profileImage!)
                              : (widget.profileData['profile_image'] != null
                                  ? NetworkImage(
                                      widget.profileData['profile_image'])
                                  : null) as ImageProvider<Object>?,
                          child: (_profileImage == null &&
                                  widget.profileData['profile_image'] == null)
                              ? Icon(Icons.person,
                                  size: 70, color: dpurple.withOpacity(0.8))
                              : null,
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(22),
                          onTap: _pickImage,
                          child: Container(
                            decoration: BoxDecoration(
                              color: dpurple,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: dpurple.withOpacity(0.5),
                                    blurRadius: 6)
                              ],
                            ),
                            padding: const EdgeInsets.all(10),
                            child: const Icon(Icons.camera_alt_rounded,
                                color: Colors.white, size: 22),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildTextField(_nameController, 'Full Name',
                        validatorText: 'Please enter your name'),
                    const SizedBox(height: 16),
                    _buildTextField(_emailController, 'Email Address',
                        keyboardType: TextInputType.emailAddress,
                        validatorText: 'Please enter a valid email',
                        validator: (val) => val != null && val.contains('@')
                            ? null
                            : 'Please enter a valid email'),
                    const SizedBox(height: 16),
                    _buildTextField(_phoneController, 'Phone Number',
                        keyboardType: TextInputType.phone,
                        validatorText: 'Please enter your phone number'),
                    const SizedBox(height: 16),
                    _buildTextField(
                        _vehicleController, 'Vehicle Number (Optional)',
                        validatorText: null, validator: null),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      dropdownColor: const Color(0xFF252546),
                      decoration: InputDecoration(
                        labelText: 'User Role',
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Colors.white24, width: 1),
                            borderRadius: BorderRadius.circular(14)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      value: _role,
                      items: _roles
                          .map((role) => DropdownMenuItem<String>(
                              value: role,
                              child: Text(role,
                                  style: const TextStyle(color: Colors.white))))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          _role = val ?? 'Driver';
                        });
                      },
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: dpurple,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24)),
                          elevation: 8,
                        ),
                        onPressed: _isSaving ? null : _saveProfile,
                        child: _isSaving
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                'Save Changes',
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text,
      String? validatorText,
      String? Function(String?)? validator}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      validator: validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return validatorText;
            }
            return null;
          },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white24, width: 1),
          borderRadius: BorderRadius.circular(14),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: const Color(0xFF6D3B8A).withOpacity(0.9), width: 1.5),
          borderRadius: BorderRadius.circular(14),
        ),
        filled: true,
        fillColor: const Color(0xFF383860),
      ),
    );
  }
}
