import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> tabuleiro = List.filled(9, '');
  String vez = 'X';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  // Future<void> _carregarJogo() async {
  //   // final jogo = await dbHelper.getJogoAtual();
  //   setState(() {
  //     tabuleiro = jogo['tabuleiro'].toString().split(',');
  //     vez = jogo['vez'];
  //   });
  // }

  Future<void> _marcar(int index) async {
    if (tabuleiro[index] != '') return;
    setState(() {
      tabuleiro[index] = vez;
      vez = vez == 'X' ? 'O' : 'X';
    });

    //   final vencedor = _verificarVencedor();
    //   if (vencedor != null) {
    //     // await dbHelper.adicionarPartida(vencedor);
    //     if (vencedor == 'X') {
    //       // await dbHelper.atualizarEstatisticas(jogadorX: 1);
    //     } else if (vencedor == 'O') {
    //       // await dbHelper.atualizarEstatisticas(jogadorO: 1);
    //     } else {
    //       // await dbHelper.atualizarEstatisticas(empates: 1);
    //     }
    //     await _mostrarVencedor(vencedor);
    //     // await dbHelper.resetarJogoAtual();
    //     _carregarJogo();
    //   }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text("Jogo da Velha", style: TextStyle(color: Colors.white)),
            Text(widget.username, style: TextStyle(color: Colors.white)),
          ],
        ),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          children: [
            grid(context),
            Text("Bem-vindo à Home!", style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }

  Widget grid(BuildContext context) {
    return Card(
      elevation: 10,
      child: Container(
        // width: MediaQuery.of(context).size.width - 20,
        // height: MediaQuery.of(context).size.height / 2,
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Card(
            child: Container(
              width: 500,
              height: 300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (j) {
                      return Container(
                        width: 100,
                        height: 100,
                        margin: const EdgeInsets.all(0.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                        ),
                        child: Center(
                          child: TextButton(
                            onPressed: () => _marcar(i * 3 + j),
                            child: Text(
                              tabuleiro[i * 3 + j],
                              style: const TextStyle(fontSize: 48),
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
