import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameCtl = TextEditingController();
  final TextEditingController _emailCtl = TextEditingController();
  final TextEditingController _pwCtl = TextEditingController();
  bool _obscure = true;
  bool _isLoading = false;
  String? _errorMessage;

  void _signup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);
    if (!mounted) return;
    Navigator.pop(context); // Assumes popping to Login
  }

  @override
  Widget build(BuildContext context) {
    // Faint blue color scheme
    const faintBlue = Color(0xFFE0F0FF);
    const accentBlue = Color(0xFF2979FF);
    const navy = Color(0xFF16213E);

    final cardColor = Colors.white.withOpacity(0.95);

    return Scaffold(
      backgroundColor: faintBlue,
      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: accentBlue, size: 29),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Sign Up",
          style: GoogleFonts.poppins(
              color: accentBlue, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 32),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: accentBlue.withOpacity(0.09),
                      blurRadius: 32,
                      spreadRadius: 2,
                      offset: const Offset(0, 12),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Create Account",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w900,
                          color: accentBlue,
                          fontSize: 25,
                          shadows: [
                            Shadow(
                              color: Colors.black12,
                              offset: const Offset(0, 2),
                              blurRadius: 6,
                            )
                          ]),
                    ),
                    const SizedBox(height: 22),

                    // Full Name Field
                    TextFormField(
                      controller: _nameCtl,
                      style: GoogleFonts.poppins(color: navy),
                      decoration: InputDecoration(
                        hintText: "Full Name",
                        hintStyle:
                            GoogleFonts.poppins(color: navy.withOpacity(0.42)),
                        prefixIcon: Icon(Icons.person,
                            color: accentBlue.withOpacity(0.90)),
                        filled: true,
                        fillColor: faintBlue.withOpacity(0.28),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: accentBlue.withOpacity(0.12)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: accentBlue, width: 1.7),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: accentBlue.withOpacity(0.11)),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 18),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? "Enter full name" : null,
                    ),
                    const SizedBox(height: 16),
                    // Email Field
                    TextFormField(
                      controller: _emailCtl,
                      style: GoogleFonts.poppins(color: navy),
                      decoration: InputDecoration(
                        hintText: "Email",
                        hintStyle:
                            GoogleFonts.poppins(color: navy.withOpacity(0.42)),
                        prefixIcon: Icon(Icons.email_outlined,
                            color: accentBlue.withOpacity(0.90)),
                        filled: true,
                        fillColor: faintBlue.withOpacity(0.28),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: accentBlue.withOpacity(0.11)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: accentBlue, width: 1.7),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: accentBlue.withOpacity(0.11)),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 18),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return "Enter email";
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v))
                          return 'Enter valid email';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Password Field
                    TextFormField(
                      controller: _pwCtl,
                      obscureText: _obscure,
                      style: GoogleFonts.poppins(color: navy),
                      decoration: InputDecoration(
                        hintText: "Password",
                        hintStyle:
                            GoogleFonts.poppins(color: navy.withOpacity(0.42)),
                        prefixIcon: Icon(Icons.lock_outline,
                            color: accentBlue.withOpacity(0.90)),
                        suffixIcon: IconButton(
                          icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: accentBlue.withOpacity(0.85)),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                        filled: true,
                        fillColor: faintBlue.withOpacity(0.28),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: accentBlue.withOpacity(0.12)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: accentBlue, width: 1.7),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: accentBlue.withOpacity(0.11)),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 18),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? "Enter password" : null,
                    ),
                    if (_errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 14, bottom: 5),
                        child: Text(_errorMessage!,
                            style: const TextStyle(color: Colors.redAccent)),
                      ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 57,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _signup,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accentBlue,
                          foregroundColor: Colors.white,
                          elevation: 6,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          textStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : const Text('Sign Up'),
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
}
