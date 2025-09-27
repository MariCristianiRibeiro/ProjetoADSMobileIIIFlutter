import '../models/product_model.dart';

class ProdutosService {
  static Future<List<Product>> buscarProdutos() async {
    await Future.delayed(const Duration(seconds: 1));

    final List<Product> produtosMagicos = [
      Product(
        id: 1,
        title: "Cubo Mágico 3x3 Profissional",
        description: "Cubo de velocidade, ideal para competições. Giro suave e corta quinas.",
        price: 89.90,
        thumbnail: "assets/images/Cubo3x3.jpg", 
      ),
      Product(
        id: 2,
        title: "Cubo Mágico 2x2 Iniciante",
        description: "Perfeito para quem está começando no mundo dos cubos mágicos.",
        price: 45.50,
        thumbnail: "assets/images/Cubo2x2.jpg", 
      ),
      Product(
        id: 3,
        title: "Pyraminx Stickerless",
        description: "Desafie-se com este quebra-cabeça em formato de pirâmide.",
        price: 62.00,
        thumbnail: "assets/images/pyra.jpg", 
      ),
      Product(
        id: 4,
        title: "Megaminx 12 Lados",
        description: "Um desafio de 12 lados para cubistas avançados. Cores vibrantes.",
        price: 120.75,
        thumbnail: "assets/images/mega.jpg", 
      ),
      Product(
        id: 5,
        title: "Kit de Lubrificação",
        description: "Mantenha seus cubos sempre rápidos com nosso kit de lubrificantes.",
        price: 35.00,
        thumbnail: "assets/images/lubri.png", 
      ),
      Product(
        id: 6,
        title: "Cronômetro Profissional",
        description: "Meça seu tempo com precisão de milissegundos. Sensor de toque.",
        price: 99.99,
        thumbnail: "assets/images/crono.png", 
      ),
    ];

    return produtosMagicos;
  }
}

