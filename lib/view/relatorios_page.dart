import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../services/relatorios_service.dart';

class RelatoriosPage extends StatefulWidget {
  const RelatoriosPage({super.key});

  @override
  State<RelatoriosPage> createState() => _RelatoriosPageState();
}

class _RelatoriosPageState extends State<RelatoriosPage> {
  late Future<DadosRelatorio> _relatorioFuture;

  @override
  void initState() {
    super.initState();
    _relatorioFuture = RelatoriosService.gerarRelatorioVendas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text(
          "Relatório de Vendas",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: FutureBuilder<DadosRelatorio>(
        future: _relatorioFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro ao gerar relatório: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final relatorio = snapshot.data!;
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                _buildKpiCard(
                  'Total Faturado',
                  'R\$ ${relatorio.totalFaturado.toStringAsFixed(2)}',
                  Icons.monetization_on,
                  Colors.green,
                ),
                const SizedBox(height: 16),
                _buildKpiCard(
                  'Produto Mais Vendido',
                  relatorio.produtoMaisVendido.title,
                  Icons.star,
                  Colors.amber,
                ),
                const SizedBox(height: 24),
                _buildBarChartCard(relatorio),
              ],
            );
          }
          return const Center(child: Text('Nenhum dado para exibir.'));
        },
      ),
    );
  }

  // Card para os indicadores principais (KPIs)
  Widget _buildKpiCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.grey)),
                Text(
                  value,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Card para o gráfico de barras
  Widget _buildBarChartCard(DadosRelatorio relatorio) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Vendas por Produto (Unidades)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 300,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (relatorio.vendasPorProduto.values.reduce((a, b) => a > b ? a : b) * 1.2), // Altura máxima do gráfico
                  barGroups: relatorio.vendasPorProduto.entries.map((entry) {
                    final index = relatorio.vendasPorProduto.keys.toList().indexOf(entry.key);
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.toDouble(),
                          color: Colors.orange,
                          width: 16,
                          borderRadius: BorderRadius.zero,
                        ),
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30)),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          final titles = relatorio.vendasPorProduto.keys.map((p) => p.title.substring(0, 3)).toList();
                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            space: 4.0,
                            child: Text(titles[value.toInt()], style: const TextStyle(fontSize: 10)),
                          );
                        },
                        reservedSize: 20,
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: true, drawVerticalLine: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
