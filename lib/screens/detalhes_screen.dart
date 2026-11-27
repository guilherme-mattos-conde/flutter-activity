import 'package:flutter/material.dart';
import '../models/receita.dart';

class DetalhesScreen extends StatefulWidget {
  final Receita receita;
  final bool favorito;
  final VoidCallback onFavoritar;

  const DetalhesScreen({
    super.key,
    required this.receita,
    required this.favorito,
    required this.onFavoritar,
  });

  @override
  State<DetalhesScreen> createState() => _DetalhesScreenState();
}

class _DetalhesScreenState extends State<DetalhesScreen> {
  late bool favorito;

  @override
  void initState() {
    super.initState();
    favorito = widget.favorito;
  }

  void alternarFavorito() {
    setState(() {
      favorito = !favorito;
    });

    widget.onFavoritar();
  }

  @override
  Widget build(BuildContext context) {
    final receita = widget.receita;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Receita'),
        actions: [
          IconButton(
            onPressed: alternarFavorito,
            icon: Icon(
              favorito ? Icons.favorite : Icons.favorite_border,
              color: favorito ? Colors.red : const Color(0xFF245745),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Container(
                height: 180,
                width: double.infinity,
                color: const Color(0xFFE8E6D8),
                child: Image.network(
                  receita.imagem,
                  fit: BoxFit.cover,
                  // Se a imagem não carregar, mostra um ícone no lugar.
                  errorBuilder: (context, erro, stackTrace) {
                    return const Icon(
                      Icons.restaurant,
                      size: 80,
                      color: Color(0xFF245745),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              receita.nome,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF245745),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              '${receita.categoria} • ${receita.dificuldade} • '
                  '${receita.avaliacao.toString().replaceAll('.', ',')} / 5',
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: informacao(
                    '${receita.tempo} min',
                    'tempo total',
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: informacao(
                    '${receita.porcoes}',
                    'porções',
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: informacao(
                    favorito ? 'Salva' : 'Salvar',
                    'nos favoritos',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              'Ingredientes',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF245745),
              ),
            ),

            const SizedBox(height: 15),

            ...receita.ingredientes.map((ingrediente) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 7,
                      color: Color(0xFF245745),
                    ),

                    const SizedBox(width: 10),

                    Expanded(child: Text(ingrediente)),
                  ],
                ),
              );
            }),

            const SizedBox(height: 25),

            const Text(
              'Modo de preparo',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF245745),
              ),
            ),

            const SizedBox(height: 15),

            ...receita.preparo.asMap().entries.map((passo) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: const Color(0xFF245745),
                      child: Text(
                        '${passo.key + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(passo.value),
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 20),

            const Text(
              'Role para ler todos os ingredientes e passos.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget informacao(String valor, String descricao) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFE7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            valor,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF245745),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            descricao,
            style: const TextStyle(fontSize: 10),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
