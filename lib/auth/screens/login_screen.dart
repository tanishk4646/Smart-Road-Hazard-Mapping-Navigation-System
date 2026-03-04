import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:potholes_predictor/screens/home_screen.dart';
//import 'home_screen.dart'; // Adjust import path if needed

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailCtl = TextEditingController();
  final TextEditingController _pwCtl = TextEditingController();

  bool _obscure = true;
  bool _isLoading = false;
  String? _errorMessage;

  void _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    await Future.delayed(const Duration(seconds: 2));
    final email = _emailCtl.text.trim();
    final password = _pwCtl.text.trim();
    if (email == 'abc@gmail.com' && password == 'abc@123') {
      setState(() => _isLoading = false);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      setState(() {
        _isLoading = false;
        _errorMessage = "Invalid username or password";
      });
    }
  }

  @override
  void dispose() {
    _emailCtl.dispose();
    _pwCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const faintBlue = Color(0xFFE0F0FF);
    const accentBlue = Color(0xFF2979FF);
    const navyText = Color(0xFF16213E);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: faintBlue,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // App logo and name
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shield_rounded, color: accentBlue, size: 44),
                  const SizedBox(width: 10),
                  Text(
                    'Potholes\nPrediction',
                    style: GoogleFonts.poppins(
                      color: navyText,
                      fontWeight: FontWeight.w900,
                      fontSize: 27,
                      height: 1.05,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                        color: accentBlue.withOpacity(0.08),
                        offset: const Offset(4, 8),
                        blurRadius: 32),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Text(
                        "Welcome Back",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w800,
                          fontSize: 22,
                          color: accentBlue,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Login to your account to continue",
                        style: GoogleFonts.poppins(
                            color: navyText.withOpacity(0.7), fontSize: 15),
                      ),
                      const SizedBox(height: 30),
                      TextFormField(
                        controller: _emailCtl,
                        style: GoogleFonts.poppins(color: navyText),
                        decoration: InputDecoration(
                          hintText: "Email",
                          hintStyle: GoogleFonts.poppins(
                              color: navyText.withOpacity(0.5)),
                          prefixIcon:
                              Icon(Icons.email_outlined, color: accentBlue),
                          filled: true,
                          fillColor: faintBlue.withOpacity(0.5),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: accentBlue.withOpacity(0.12))),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                                  BorderSide(color: accentBlue, width: 1.7)),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: accentBlue.withOpacity(0.08))),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 20, horizontal: 18),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Enter email';
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v))
                            return 'Enter valid email';
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _pwCtl,
                        style: GoogleFonts.poppins(color: navyText),
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: GoogleFonts.poppins(
                              color: navyText.withOpacity(0.5)),
                          prefixIcon:
                              Icon(Icons.lock_outline, color: accentBlue),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: accentBlue,
                            ),
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                          ),
                          filled: true,
                          fillColor: faintBlue.withOpacity(0.5),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: accentBlue.withOpacity(0.12))),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide:
                                  BorderSide(color: accentBlue, width: 1.7)),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                  color: accentBlue.withOpacity(0.08))),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 20, horizontal: 18),
                        ),
                        validator: (v) =>
                            (v == null || v.isEmpty) ? 'Enter password' : null,
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            // TODO: Forgot password action
                          },
                          child: Text(
                            "Forgot Password?",
                            style: GoogleFonts.poppins(
                              color: accentBlue,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      if (_errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8),
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(color: Colors.redAccent),
                          ),
                        ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accentBlue,
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                            textStyle: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold, fontSize: 17),
                          ),
                          child: _isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : const Text('Login'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account?",
                              style: GoogleFonts.poppins(
                                  color: navyText.withOpacity(0.7),
                                  fontWeight: FontWeight.w500)),
                          TextButton(
                            onPressed: () {
                              // TODO: Navigate to SignUp
                            },
                            child: Text(
                              "Sign Up",
                              style: GoogleFonts.poppins(
                                  color: accentBlue,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline),
                            ),
                          ),
                        ],
                      ),
                      // Social login buttons (optional)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.g_mobiledata,
                                color: Colors.red, size: 34),
                            onPressed: () {}, // TODO: Google login
                          ),
                          IconButton(
                            icon: const Icon(Icons.facebook,
                                color: Colors.blue, size: 30),
                            onPressed: () {}, // TODO: Facebook login
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
