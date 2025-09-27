class User {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String image;
  final int age;
  final String phone;
  final String city;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.image,
    required this.age,
    required this.phone,
    required this.city,
  });

  // Este método "fábrica" converte os dados do formato JSON (que vêm da internet)
  // para o formato de objeto User que nosso app entende.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      image: json['image'],
      age: json['age'],
      phone: json['phone'],
      // O campo 'city' está dentro de um objeto 'address' no JSON
      city: json['address'] != null ? json['address']['city'] : 'Não informado',
    );
  }
}

