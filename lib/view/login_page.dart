import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _loading = false;
  String? _errorMessage;
  String? _savedToken;
  String? _result;

  @override
  void initState() {
    _usernameController.text = 'emilys';
    _passwordController.text = 'emilyspass';
    super.initState();
    _loadToken();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedToken = prefs.getString("auth_token");
      if (_savedToken != null) {
        _result = "Token já salvo: $_savedToken";
      }
    });
  }

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/auth/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": _usernameController.text.trim(),
          "password": _passwordController.text.trim(),
        }),
      );
      setState(() {
        _loading = false;
      });
      if (response.statusCode == 400) {
        setState(() {
          _usernameController.clear();
          _passwordController.clear();
          _errorMessage = 'Login inválido!';
        });
      } else {
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);

          String token = data['accessToken'] ;
          log('token:[$token]');
       
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("accesstoken", token);
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => HomePage(username: _usernameController.text, accessToken: token,),
              ),
            );
         
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Erro na requisição: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 20,
          child: Container(
            width: 400,
            height: 500,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Image(
                  image: AssetImage('assets/images/CuboMagico.gif'),
                  width: 150,
                ),
                const Text("Login", style: TextStyle(fontSize: 28)),
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(labelText: "Usuário"),
                ),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Senha"),
                ),
                const SizedBox(height: 20),
                if (_errorMessage != null)
                  Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                const SizedBox(height: 20),
                _loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Entrar"),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
