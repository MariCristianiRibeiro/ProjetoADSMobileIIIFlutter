import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  /// Busca todos os usuários da dummyjson.com e conta a distribuição de gênero.
  ///
  /// Retorna um Map com a contagem de 'male' e 'female', pronto para o gráfico.
  /// Lança uma exceção se a requisição falhar.
  static Future<Map<String, double>> buscarDadosDeGenero() async {
    try {
      final url = Uri.parse('https://dummyjson.com/users?limit=0'); // limit=0 para pegar todos
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> users = data['users'];

        double maleCount = 0;
        double femaleCount = 0;

        for (var user in users) {
          if (user['gender'] == 'male') {
            maleCount++;
          } else if (user['gender'] == 'female') {
            femaleCount++;
          }
        }
        
        return {'Masculino': maleCount, 'Feminino': femaleCount};
      } else {
        throw Exception('Falha ao carregar dados dos usuários');
      }
    } catch (e) {
      throw Exception('Erro de conexão: $e');
    }
  }
}
