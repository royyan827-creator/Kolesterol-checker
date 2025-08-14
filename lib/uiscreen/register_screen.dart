import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'login_screen.dart';
import 'package:flutter/gestures.dart';

// MODEL REGISTER
ModelRegister modelRegisterFromJson(String str) => ModelRegister.fromJson(json.decode(str));

class ModelRegister {
  int value;
  String message;

  ModelRegister({
    required this.value,
    required this.message,
  });

  factory ModelRegister.fromJson(Map<String, dynamic> json) => ModelRegister(
        value: json["value"],
        message: json["message"],
      );
}

// REGISTER SCREEN
class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _fullnameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final response = await http.post(
          Uri.parse("http://192.168.210.66/kolestrol-cek/register.php"), // GANTI URL SESUAI SERVERMU
          body: {
            "username": _usernameController.text,
            "fullname": _fullnameController.text,
            "email": _emailController.text,
            "password": _passwordController.text,
          },
        );

        final data = modelRegisterFromJson(response.body);

        setState(() {
          _isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data.message),
            backgroundColor: data.value == 1 ? Colors.green : Colors.red,
          ),
        );

        if (data.value == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        }
      } catch (e) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal koneksi ke server"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _navigateToLogin() {
    Navigator.pop(context); // kembali ke login screen
  }

  @override
  Widget build(BuildContext context) {
    final primaryBlue = Colors.blue.shade800;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade200, Colors.blue.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.app_registration, size: 80, color: primaryBlue),
                      SizedBox(height: 24),
                      Text(
                        'Buat Akun Baru',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: primaryBlue),
                      ),
                      SizedBox(height: 32),
                      TextFormField(
                        controller: _usernameController,
                        decoration: inputDecoration('Username', Icons.person, primaryBlue),
                        validator: (value) => value == null || value.isEmpty ? 'Username tidak boleh kosong' : null,
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _fullnameController,
                        decoration: inputDecoration('Fullname', Icons.badge, primaryBlue),
                        validator: (value) => value == null || value.isEmpty ? 'Fullname tidak boleh kosong' : null,
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: inputDecoration('Email', Icons.email, primaryBlue),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Email tidak boleh kosong';
                          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          return !emailRegex.hasMatch(value) ? 'Format email tidak valid' : null;
                        },
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: inputDecoration('Password', Icons.lock, primaryBlue),
                        validator: (value) => value == null || value.isEmpty ? 'Password tidak boleh kosong' : null,
                      ),
                      SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBlue,
                            padding: EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 5,
                          ),
                          child: _isLoading
                              ? SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : Text('Daftar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                      SizedBox(height: 16),
                      RichText(
                        text: TextSpan(
                          text: 'Sudah punya akun? ',
                          style: TextStyle(color: primaryBlue.withOpacity(0.8), fontSize: 14),
                          children: [
                            TextSpan(
                              text: 'Login',
                              style: TextStyle(
                                color: primaryBlue,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()..onTap = _navigateToLogin,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String label, IconData icon, Color color) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: color),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: color, width: 2), borderRadius: BorderRadius.circular(16)),
    );
  }
}
