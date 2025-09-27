import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/produtos_service.dart';

class ProdutosPage extends StatefulWidget {
  const ProdutosPage({super.key});

  @override
  State<ProdutosPage> createState() => _ProdutosPageState();
}

class _ProdutosPageState extends State<ProdutosPage> {
  // Future para armazenar o resultado da chamada da API
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    // Inicia a busca pelos produtos assim que a tela é criada
    _productsFuture = ProdutosService.buscarProdutos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text(
          "Loja Mágica",
          style: TextStyle(color: Colors.white),
        ),
      ),
      // FutureBuilder lida com os estados de carregamento, erro e sucesso
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          // Enquanto os dados estão carregando, mostra um indicador de progresso
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // Se ocorreu um erro na busca
          else if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar produtos: ${snapshot.error}'));
          }
          // Se a busca foi bem-sucedida e temos dados
          else if (snapshot.hasData) {
            final products = snapshot.data!;
            // Usa um GridView para exibir os produtos em um layout de grade
            return GridView.builder(
              padding: const EdgeInsets.all(10.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 colunas
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.7, // Proporção altura/largura de cada item
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  elevation: 3,
                  clipBehavior: Clip.antiAlias, // Para arredondar a imagem
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Imagem do produto
                      Expanded(
                        // minhas imagens locais
                        child: Image.asset(
                          product.thumbnail,
                          fit: BoxFit.cover,
                          // Mostra um ícone de erro se a imagem não for encontrada na pasta assets
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.image_not_supported, size: 40, color: Colors.grey);
                          },
                        ),
                      ),
                      // Detalhes do produto
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.title,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'R\$ ${product.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: Colors.green[700],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          // Se não houver dados
          return const Center(child: Text('Nenhum produto encontrado.'));
        },
      ),
    );
  }
}

