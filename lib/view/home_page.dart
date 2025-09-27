import 'package:aplicacao_aula/services/pessoas_service.dart';
import 'package:aplicacao_aula/services/user_service.dart';
import 'package:aplicacao_aula/view/login_page.dart';
import 'package:aplicacao_aula/view/pessoas_page.dart';
import 'package:aplicacao_aula/view/produtos_page.dart';
import 'package:aplicacao_aula/view/relatorios_page.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  final String username;
  final String? accessToken;
  const HomePage({super.key, required this.username, this.accessToken});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indiceAtual = 0;
  late Future<Map<String, double>> _genderDataFuture;

  @override
  void initState() {
    super.initState();
    _genderDataFuture = UserService.buscarDadosDeGenero();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _abrirPagina(int index) {
    Widget pagina;
    switch (index) {
      case 0:
        pagina = const PessoasPage();
        break;
      case 1:
        pagina = const ProdutosPage();
        break;
      case 2:
        pagina = const RelatoriosPage();
        break;
      default:
        return; // Fica na mesma página
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => pagina));
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setApplicationSwitcherDescription(ApplicationSwitcherDescription(
      label: 'App Mágico - Dashboard',
      primaryColor: Theme.of(context).primaryColor.value,
    ));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text("Dashboard", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () async {
              await PessoasService.logout();
              if (mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(
            "Bem-vinda, ${widget.username}!",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),

          Text(
            'Confira abaixo a distribuição de clientes que compram nossos cubos mágicos:',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),

          _buildGenderChartCard(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (index) {
          setState(() {
            _indiceAtual = index;
          });
          _abrirPagina(index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Pessoas"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Produtos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Relatórios",
          ),
        ],
      ),
    );
  }

  // Card para o Gráfico de Gênero
  Widget _buildGenderChartCard() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "Clientes por Gênero",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            FutureBuilder<Map<String, double>>(
              future: _genderDataFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (snapshot.hasError) {
                  return SizedBox(
                    height: 200,
                    child: Center(
                        child: Text("Erro: ${snapshot.error}",
                            style: const TextStyle(color: Colors.red))),
                  );
                } else if (snapshot.hasData) {
                  final data = snapshot.data!;
                  return SizedBox(
                    height: 200,
                    child: PieChart(
                      PieChartData(
                        sections: data.entries.map((entry) {
                          return PieChartSectionData(
                            color: entry.key == 'Masculino'
                                ? Colors.blueAccent
                                : Colors.pinkAccent,
                            value: entry.value,
                            title: '${entry.value.toInt()}',
                            radius: 80,
                            titleStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        }).toList(),
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem(Colors.blueAccent, "Masculino"),
                const SizedBox(width: 20),
                _buildLegendItem(Colors.pinkAccent, "Feminino"),
              ],
            )
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para a legenda do gráfico
  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(width: 16, height: 16, color: color),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }
}

