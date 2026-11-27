import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../widgets/receita_card.dart';

class PesquisaScreen extends StatefulWidget {
  final List<Receita> receitas;
  final String termoInicial;
  final List<int> favoritos;
  final Function(int) onFavoritar;
  final Function(Receita) onAbrirDetalhes;

  const PesquisaScreen({
    super.key,
    required this.receitas,
    required this.termoInicial,
    required this.favoritos,
    required this.onFavoritar,
    required this.onAbrirDetalhes,
  });

  @override
  State<PesquisaScreen> createState() => _PesquisaScreenState();
}

class _PesquisaScreenState extends State<PesquisaScreen> {
  late TextEditingController pesquisa;

  String termoPesquisado = '';
  String? mensagemErro;

  @override
  void initState() {
    super.initState();

    pesquisa = TextEditingController(text: widget.termoInicial);
    termoPesquisado = widget.termoInicial;
  }

  List<Receita> get resultados {
    return widget.receitas.where((receita) {
      return receita.nome.toLowerCase().contains(
        termoPesquisado.toLowerCase(),
      );
    }).toList();
  }

  void pesquisar() {
    if (pesquisa.text.trim().isEmpty) {
      setState(() {
        mensagemErro = 'Digite um nome para pesquisar.';
        termoPesquisado = '';
      });
      return;
    }

    setState(() {
      termoPesquisado = pesquisa.text.trim();
      mensagemErro = null;
    });
  }

  void limparPesquisa() {
    setState(() {
      pesquisa.clear();
      termoPesquisado = '';
      mensagemErro = null;
    });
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pesquisar receitas',
          style: TextStyle(fontSize: 18),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: pesquisa,
              decoration: InputDecoration(
                hintText: 'Buscar pelo nome',
                errorText: mensagemErro,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              onSubmitted: (_) => pesquisar(),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: pesquisar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF245745),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Pesquisar'),
              ),
            ),

            const SizedBox(height: 25),

            if (termoPesquisado.isNotEmpty) ...[
              Text(
                'Resultados para "$termoPesquisado"',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF245745),
                ),
              ),

              const SizedBox(height: 10),

              const Text('Toque na receita para ver o preparo.'),

              const SizedBox(height: 15),

              if (resultados.isNotEmpty)
                ...resultados.map((receita) {
                  return ReceitaCard(
                    receita: receita,
                    favorito: widget.favoritos.contains(receita.id),
                    onAbrir: () {
                      widget.onAbrirDetalhes(receita);
                    },
                    onFavoritar: () {
                      widget.onFavoritar(receita.id);
                      setState(() {});
                    },
                  );
                })
              else
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 35),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.search,
                          size: 55,
                          color: Color(0xFF245745),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          'Nenhum resultado',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          'Não encontramos receitas para esse nome. '
                              'Tente outro termo.',
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              pesquisa.clear();
                              setState(() {
                                termoPesquisado = '';
                                mensagemErro = null;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF245745),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Alterar pesquisa'),
                          ),
                        ),

                        TextButton(
                          onPressed: limparPesquisa,
                          child: const Text('Ver todas as receitas'),
                        ),
                      ],
                    ),
                  ),
                ),

              const SizedBox(height: 15),

              if (resultados.isNotEmpty)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: limparPesquisa,
                    child: const Text('Limpar pesquisa'),
                  ),
                ),
            ] else if (mensagemErro == null) ...[
              const Text(
                'Qual receita você procura?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF245745),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Você pode buscar por parte do nome da receita.',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
