
import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatefulWidget {
  const MeuApp({super.key});

  @override
  State<MeuApp> createState() => _MeuAppState();
}

class _MeuAppState extends State<MeuApp> {
  final receita = TextEditingController();
  String? mensagemErro;
  String? receitaPesquisada;

  void validarPesquisa(String valor) {
    setState(() {
      if (valor.trim().isEmpty) {
        mensagemErro = "Digite o nome de uma receita para pesquisar.";
      } else {
        mensagemErro = null;
      }
    });
  }

  void buscarReceitas() {
    validarPesquisa(receita.text);

    if (mensagemErro != null) return;

    final texto = receita.text.trim();

    setState(() {
      receitaPesquisada = texto;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Pesquisando por: $texto")),
    );
  }

  @override
  void dispose() {
    receita.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF8F6F0),

        appBar: AppBar(
          title: const Text(
            'Saborê',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: const Color(0xFFF8F6F0),
          foregroundColor: const Color(0xFF245745),
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Receitas',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF245745),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Pesquise uma receita pelo nome.',
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: receita,
                  decoration: InputDecoration(
                    labelText: 'Nome da receita',
                    hintText: 'Buscar pelo nome',
                    errorText: mensagemErro,
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: buscarReceitas,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF245745),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Buscar receitas'),
                  ),
                ),

                const SizedBox(height: 15),

                if (receitaPesquisada != null)
                  Text(
                    'Você pesquisou por: $receitaPesquisada',
                    style: const TextStyle(
                      color: Color(0xFF245745),
                    ),
                  ),

                const SizedBox(height: 30),

                const Text(
                  'Receitas disponíveis',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF245745),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Selecione uma receita para ver o preparo.',
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.restaurant,
                        size: 55,
                        color: Color(0xFF245745),
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Classic Margherita Pizza',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text('35 min - Fácil'),
                            SizedBox(height: 5),
                            Text('4,6 / 5'),
                          ],
                        ),
                      ),

                      const Icon(Icons.favorite_border),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          selectedItemColor: const Color(0xFF245745),
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Explorar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Favoritos',
            ),
          ],
        ),
      ),
    );
  }
}
