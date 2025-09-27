import 'dart:math';
import '../models/product_model.dart';
import 'produtos_service.dart';

// Classe para agrupar os dados do relatório
class DadosRelatorio {
  final double totalFaturado;
  final Product produtoMaisVendido;
  final Map<Product, int> vendasPorProduto;

  DadosRelatorio({
    required this.totalFaturado,
    required this.produtoMaisVendido,
    required this.vendasPorProduto,
  });
}

class RelatoriosService {
  // Simula a geração de um relatório de vendas
  static Future<DadosRelatorio> gerarRelatorioVendas() async {
    // Simula o tempo de processamento
    await Future.delayed(const Duration(seconds: 1));

    // Busca a lista de produtos que já temos
    final produtos = await ProdutosService.buscarProdutos();
    final random = Random();
    double totalFaturado = 0;
    int maxVendas = 0;
    late Product produtoMaisVendido;
    Map<Product, int> vendasPorProduto = {};

    // Para cada produto, gera um número aleatório de vendas
    for (var produto in produtos) {
      int unidadesVendidas = random.nextInt(50) + 5; // Vendas entre 5 e 54
      vendasPorProduto[produto] = unidadesVendidas;
      totalFaturado += produto.price * unidadesVendidas;

      if (unidadesVendidas > maxVendas) {
        maxVendas = unidadesVendidas;
        produtoMaisVendido = produto;
      }
    }

    return DadosRelatorio(
      totalFaturado: totalFaturado,
      produtoMaisVendido: produtoMaisVendido,
      vendasPorProduto: vendasPorProduto,
    );
  }
}
