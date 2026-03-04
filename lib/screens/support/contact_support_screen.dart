import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactSupportScreen extends StatefulWidget {
  const ContactSupportScreen({super.key});

  @override
  State<ContactSupportScreen> createState() => _ContactSupportScreenState();
}

class _ContactSupportScreenState extends State<ContactSupportScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  String _selectedCategory = 'General';

  bool _isSending = false;

  final List<String> _issueCategories = [
    'General',
    'Pothole Reporting',
    'App Issue',
    'Detection Problem',
    'Feedback/Suggestion',
    'Other'
  ];

  Future<void> sendSupportRequest() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSending = true);

    try {
      // TODO: Implement your API call here to submit support request
      await Future.delayed(const Duration(seconds: 2)); // simulate network

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Support request sent successfully')));
      _formKey.currentState?.reset();
      setState(() {
        _selectedCategory = 'General';
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to send request: $e')));
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const dpurple = Color(0xFF6D3B8A);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: dpurple,
        title: Text('Contact Support',
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFF1B1B2F),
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
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 26),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Text(
                      'We are here to help! Please fill the form below and our team will get back to you soon.',
                      style: GoogleFonts.poppins(
                          color: Colors.white70, fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 26),

                    // Name input
                    _buildTextField(
                        controller: _nameController,
                        labelText: 'Full Name',
                        validatorMsg: 'Please enter your name'),

                    const SizedBox(height: 14),

                    // Email input
                    _buildTextField(
                        controller: _emailController,
                        labelText: 'Email Address',
                        keyboardType: TextInputType.emailAddress,
                        validatorMsg: 'Please enter a valid email',
                        validator: (value) =>
                            value != null && value.contains('@')
                                ? null
                                : 'Please enter a valid email'),

                    const SizedBox(height: 14),

                    // Category dropdown
                    DropdownButtonFormField<String>(
                      dropdownColor: const Color(0xFF252546),
                      decoration: InputDecoration(
                        labelText: 'Issue Category',
                        labelStyle: const TextStyle(color: Colors.white70),
                        enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Colors.white24, width: 1),
                            borderRadius: BorderRadius.circular(14)),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      value: _selectedCategory,
                      items: _issueCategories
                          .map((cat) => DropdownMenuItem<String>(
                              value: cat,
                              child: Text(cat,
                                  style: const TextStyle(color: Colors.white))))
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          _selectedCategory = val ?? 'General';
                        });
                      },
                    ),

                    const SizedBox(height: 14),

                    // Message input
                    _buildTextField(
                      controller: _messageController,
                      labelText: 'Message',
                      maxLines: 5,
                      validatorMsg: 'Please describe your issue',
                    ),

                    const SizedBox(height: 26),

                    // Submit button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: dpurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 8,
                        ),
                        onPressed: _isSending ? null : sendSupportRequest,
                        child: _isSending
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                'Send Request',
                                style: GoogleFonts.poppins(
                                    fontSize: 18, fontWeight: FontWeight.w600),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? validatorMsg,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return validatorMsg;
            }
            return null;
          },
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white24, width: 1),
          borderRadius: BorderRadius.circular(14),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepPurple.shade300, width: 1.5),
          borderRadius: BorderRadius.circular(14),
        ),
        errorStyle: const TextStyle(color: Colors.redAccent),
        filled: true,
        fillColor: const Color(0xFF383860),
      ),
    );
  }
}
