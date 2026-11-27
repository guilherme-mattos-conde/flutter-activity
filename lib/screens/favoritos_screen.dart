import 'package:flutter/material.dart';

import '../models/receita.dart';
import '../widgets/receita_card.dart';

class FavoritosScreen extends StatelessWidget {
  final List<Receita> receitas;
  final List<int> favoritos;
  final Function(int) onFavoritar;
  final Function(Receita) onAbrirDetalhes;
  final VoidCallback onExplorar;

  const FavoritosScreen({
    super.key,
    required this.receitas,
    required this.favoritos,
    required this.onFavoritar,
    required this.onAbrirDetalhes,
    required this.onExplorar,
  });

  @override
  Widget build(BuildContext context) {
    final receitasFavoritas = receitas.where((receita) {
      return favoritos.contains(receita.id);
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Favoritos',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF245745),
            ),
          ),

          const SizedBox(height: 10),

          const Text('Receitas salvas nesta sessão.'),

          const SizedBox(height: 25),

          if (receitasFavoritas.isNotEmpty) ...[
            ...receitasFavoritas.map((receita) {
              return ReceitaCard(
                receita: receita,
                favorito: true,
                onAbrir: () => onAbrirDetalhes(receita),
                onFavoritar: () => onFavoritar(receita.id),
              );
            }),

            const SizedBox(height: 15),

            const Text('Toque no coração para remover.'),
          ] else ...[
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 55),
                child: Column(
                  children: [
                    const Icon(
                      Icons.favorite_border,
                      size: 65,
                      color: Color(0xFF245745),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Nenhum favorito',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Marque uma receita como favorita para '
                          'encontrá-la aqui.',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onExplorar,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF245745),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Explorar receitas'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
