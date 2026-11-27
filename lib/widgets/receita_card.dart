import 'package:flutter/material.dart';
import '../models/receita.dart';

class ReceitaCard extends StatelessWidget {
  final Receita receita;
  final bool favorito;
  final VoidCallback onAbrir;
  final VoidCallback onFavoritar;

  const ReceitaCard({
    super.key,
    required this.receita,
    required this.favorito,
    required this.onAbrir,
    required this.onFavoritar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onAbrir,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 75,
                height: 85,
                color: const Color(0xFFE8E6D8),
                child: Image.network(
                  receita.imagem,
                  fit: BoxFit.cover,
                  // Se a imagem não carregar, mostra um ícone no lugar.
                  errorBuilder: (context, erro, stackTrace) {
                    return const Icon(
                      Icons.restaurant,
                      size: 40,
                      color: Color(0xFF245745),
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: GestureDetector(
              onTap: onAbrir,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    receita.nome,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${receita.tempo} min • ${receita.dificuldade}',
                  ),

                  const SizedBox(height: 5),

                  Text(
                    '${receita.avaliacao.toString().replaceAll('.', ',')} / 5',
                    style: const TextStyle(
                      color: Color(0xFF245745),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          IconButton(
            onPressed: onFavoritar,
            icon: Icon(
              favorito ? Icons.favorite : Icons.favorite_border,
              color: favorito ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
