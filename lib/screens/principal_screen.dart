import 'package:flutter/material.dart';

import '../request.dart';
import '../models/receita.dart';
import '../widgets/receita_card.dart';
import 'pesquisa_screen.dart';
import 'favoritos_screen.dart';
import 'detalhes_screen.dart';

class PrincipalScreen extends StatefulWidget {
  const PrincipalScreen({super.key});

  @override
  State<PrincipalScreen> createState() => _PrincipalScreenState();
}

class _PrincipalScreenState extends State<PrincipalScreen> {
  final TextEditingController pesquisa = TextEditingController();

  String? mensagemErro;
  int paginaAtual = 0;

  List<int> favoritos = [];

  List<Receita> receitas = [];
  bool carregando = true;
  String? erroApi;

  @override
  void initState() {
    super.initState();
    carregarReceitas();
  }

  Future<void> carregarReceitas() async {
    setState(() {
      carregando = true;
      erroApi = null;
    });

    final resposta = await buscarReceitas();

    setState(() {
      receitas = resposta.receitas
          .map((item) => Receita.fromJson(item))
          .toList();
      erroApi = resposta.erro;
      carregando = false;
    });
  }

  void alternarFavorito(int id) {
    setState(() {
      if (favoritos.contains(id)) {
        favoritos.remove(id);
      } else {
        favoritos.add(id);
      }
    });
  }

  void abrirDetalhes(Receita receita) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalhesScreen(
          receita: receita,
          favorito: favoritos.contains(receita.id),
          onFavoritar: () {
            alternarFavorito(receita.id);
          },
        ),
      ),
    );
  }

  void abrirPesquisa() {
    if (pesquisa.text.trim().isEmpty) {
      setState(() {
        mensagemErro = 'Digite o nome de uma receita para pesquisar.';
      });
      return;
    }

    setState(() {
      mensagemErro = null;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PesquisaScreen(
          receitas: receitas,
          termoInicial: pesquisa.text.trim(),
          favoritos: favoritos,
          onFavoritar: alternarFavorito,
          onAbrirDetalhes: abrirDetalhes,
        ),
      ),
    );
  }

  @override
  void dispose() {
    pesquisa.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saborê',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: paginaAtual == 0
          ? explorar()
          : FavoritosScreen(
        receitas: receitas,
        favoritos: favoritos,
        onFavoritar: alternarFavorito,
        onAbrirDetalhes: abrirDetalhes,
        onExplorar: () {
          setState(() {
            paginaAtual = 0;
          });
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: paginaAtual,
        selectedItemColor: const Color(0xFF245745),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            paginaAtual = index;
          });
        },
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
    );
  }

  Widget explorar() {
    return SingleChildScrollView(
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

          const Text('Pesquise uma receita pelo nome.'),

          const SizedBox(height: 20),

          TextField(
            controller: pesquisa,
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
              onPressed: (carregando || erroApi != null) ? null : abrirPesquisa,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF245745),
                foregroundColor: Colors.white,
              ),
              child: const Text('Buscar receitas'),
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

          const Text('Selecione uma receita para ver o preparo.'),

          const SizedBox(height: 20),

          if (carregando)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: CircularProgressIndicator(),
              ),
            )
          else if (erroApi != null)
            Center(
              child: Column(
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 55,
                    color: Color(0xFF245745),
                  ),

                  const SizedBox(height: 15),

                  Text(erroApi!, textAlign: TextAlign.center),

                  const SizedBox(height: 15),

                  ElevatedButton(
                    onPressed: carregarReceitas,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF245745),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            )
          else
            ...receitas.map((receita) {
              return ReceitaCard(
                receita: receita,
                favorito: favoritos.contains(receita.id),
                onAbrir: () => abrirDetalhes(receita),
                onFavoritar: () => alternarFavorito(receita.id),
              );
            }),
        ],
      ),
    );
  }
}
