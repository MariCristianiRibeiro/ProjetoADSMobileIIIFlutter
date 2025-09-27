import 'dart:convert';
import 'package:http/http.dart' as http;

class CuboMagicoService {

  //NÃO DEU PARA USAR FICOU UM ERRO DE CONEXÃO QUE NÃO CONSEGUI RESOLVER
  /// Busca um embaralhamento aleatório para o cubo 3x3x3.
  ///
  /// Retorna uma string com o embaralhamento ou uma mensagem de erro.
  static Future<String> buscarEmbaralhamentoDoDia() async {
    try {
      // Monta a URL da API para pegar 1 embaralhamento de 3x3
      final url = Uri.parse(
          'https://scrambles.cubing.net/scrambles.json?puzzle=3x3x3&limit=1');

      // Faz a requisição GET para a API
      final response = await http.get(url);

      // Verifica se a requisição foi bem-sucedida (código 200)
      if (response.statusCode == 200) {
        // Decodifica a resposta JSON
        final data = jsonDecode(response.body);
        
        // Pega a lista de embaralhamentos do JSON
        final List<dynamic> scrambles = data['scrambles'];

        // Se a lista não estiver vazia, retorna o primeiro embaralhamento
        if (scrambles.isNotEmpty) {
          return scrambles.first;
        } else {
          return "Nenhum embaralhamento encontrado.";
        }
      } else {
        // Se a requisição falhou, retorna uma mensagem de erro
        return "Erro ao buscar embaralhamento: ${response.statusCode}";
      }
    } catch (e) {
      // Se ocorrer uma exceção (ex: falta de internet), retorna uma mensagem de erro
      return "Erro de conexão. Verifique sua internet.";
    }
  }
}

