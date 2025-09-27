import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class PessoasService {
  // Esta função estática busca a lista de pessoas na API dummyjson.com
  static Future<List<User>> buscarPessoas() async {
    final url = Uri.parse('https://dummyjson.com/users');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      // Se a requisição foi bem-sucedida
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> usersJson = data['users'];

      // Converte a lista de JSON para uma lista de objetos User
      return usersJson.map((json) => User.fromJson(json)).toList();
    } else {
      // Se a requisição falhou, lança um erro
      throw Exception('Falha ao carregar pessoas da API');
    }
  }

  // --- FUNÇÃO DE LOGOUT ---
  /// Remove os dados de autenticação do dispositivo.
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    // Remove o token de autenticação salvo
    await prefs.remove('auth_token');
  }
}

