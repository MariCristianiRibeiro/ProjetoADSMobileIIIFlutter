// "molde" para os dados de cada produto da API.
class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail; // URL da imagem de pré-visualização

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
  });

  // Método de fábrica para criar um objeto Product a partir de um JSON.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      // O preço pode vir como int ou double, então fazemos a conversão segura.
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'],
    );
  }
}
