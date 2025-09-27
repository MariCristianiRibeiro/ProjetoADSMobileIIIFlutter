import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/pessoas_service.dart';

class PessoasPage extends StatefulWidget {
  const PessoasPage({super.key});

  @override
  State<PessoasPage> createState() => _PessoasPageState();
}

class _PessoasPageState extends State<PessoasPage> {
  // A lista de usuários agora é local para permitir manipulação (add/edit/delete)
  List<User> _users = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  // Função para buscar os usuários da API e atualizar a tela
  Future<void> _fetchUsers() async {
    try {
      final users = await PessoasService.buscarPessoas();
      setState(() {
        _users = users;
        _isLoading = false;
        _errorMessage = null;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Erro ao carregar usuários. Verifique sua conexão.';
      });
    }
  }

  // Função para mostrar o formulário de adição/edição em um pop-up
  void _showUserFormDialog({User? user}) {
    final formKey = GlobalKey<FormState>();
    final isEditing = user != null;

    // Controladores para os campos de texto, pré-preenchidos se for edição
    final firstNameController = TextEditingController(text: user?.firstName ?? '');
    final lastNameController = TextEditingController(text: user?.lastName ?? '');
    final emailController = TextEditingController(text: user?.email ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEditing ? 'Editar Pessoa' : 'Adicionar Pessoa'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: firstNameController,
                    decoration: const InputDecoration(labelText: 'Nome'),
                    validator: (value) =>
                        value!.isEmpty ? 'Campo obrigatório' : null,
                  ),
                  TextFormField(
                    controller: lastNameController,
                    decoration: const InputDecoration(labelText: 'Sobrenome'),
                    validator: (value) =>
                        value!.isEmpty ? 'Campo obrigatório' : null,
                  ),
                  TextFormField(
                    controller: emailController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: (value) =>
                        value!.isEmpty ? 'Campo obrigatório' : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  // Simulação de adição/edição na lista local
                  setState(() {
                    if (isEditing) {
                      // Encontra o usuário na lista e o atualiza
                      final index = _users.indexWhere((u) => u.id == user.id);
                      if (index != -1) {
                        _users[index] = User(
                          id: user.id,
                          firstName: firstNameController.text,
                          lastName: lastNameController.text,
                          email: emailController.text,
                          image: user.image, // Mantém os dados não editáveis
                          age: user.age,
                          phone: user.phone,
                          city: user.city,
                        );
                      }
                    } else {
                      // Adiciona um novo usuário no início da lista (simulação)
                      _users.insert(
                        0,
                        User(
                          id: DateTime.now()
                              .millisecondsSinceEpoch, // ID único para simulação
                          firstName: firstNameController.text,
                          lastName: lastNameController.text,
                          email: emailController.text,
                          image: '',
                          age: 0,
                          phone: 'N/A',
                          city: 'N/A',
                        ),
                      );
                    }
                  });
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  // Função para mostrar a confirmação de exclusão
  void _showDeleteConfirmationDialog({required User user}) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar Exclusão'),
          content: Text(
              'Tem certeza de que deseja excluir ${user.firstName} ${user.lastName}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                // Simulação de exclusão na lista local
                setState(() {
                  _users.removeWhere((u) => u.id == user.id);
                });
                Navigator.of(context).pop();
              },
              child:
                  const Text('Excluir', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text(
          "Pessoas Cadastradas",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showUserFormDialog(),
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Widget para construir o corpo da tela com base no estado (carregando, erro, sucesso)
  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_errorMessage!, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _fetchUsers,
              child: const Text('Tentar Novamente'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _users.length,
      itemBuilder: (context, index) {
        final user = _users[index];
        final avatarUrl =
            'https://api.dicebear.com/8.x/identicon/png?seed=${user.firstName}${user.lastName}';

        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(avatarUrl),
              onBackgroundImageError: (exception, stackTrace) {},
            ),
            title: Text(
              '${user.firstName} ${user.lastName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                _buildInfoRow(Icons.cake_outlined, '${user.age} anos'),
                const SizedBox(height: 5),
                _buildInfoRow(Icons.location_city_outlined, user.city),
                const SizedBox(height: 5),
                _buildInfoRow(Icons.phone_outlined, user.phone),
                const SizedBox(height: 5),
                _buildInfoRow(Icons.email_outlined, user.email),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blueGrey),
                  onPressed: () => _showUserFormDialog(user: user),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => _showDeleteConfirmationDialog(user: user),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget auxiliar para criar as linhas de informação (ícone + texto)
  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey[700]),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

