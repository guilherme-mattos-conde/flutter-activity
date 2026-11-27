class Receita {
  final int id;
  final String nome;
  final String categoria;
  final int tempo;
  final String dificuldade;
  final double avaliacao;
  final int porcoes;
  final String imagem;
  final List<String> ingredientes;
  final List<String> preparo;

  Receita({
    required this.id,
    required this.nome,
    required this.categoria,
    required this.tempo,
    required this.dificuldade,
    required this.avaliacao,
    required this.porcoes,
    required this.imagem,
    required this.ingredientes,
    required this.preparo,
  });

  factory Receita.fromJson(Map<String, dynamic> json) {
    String dificuldade = 'Média';
    if (json['difficulty'] == 'Easy') {
      dificuldade = 'Fácil';
    } else if (json['difficulty'] == 'Hard') {
      dificuldade = 'Difícil';
    }

    final int preparoMin = (json['prepTimeMinutes'] ?? 0).toInt();
    final int cozimentoMin = (json['cookTimeMinutes'] ?? 0).toInt();

    return Receita(
      id: json['id'],
      nome: json['name'],
      categoria: json['cuisine'] ?? '',
      tempo: preparoMin + cozimentoMin,
      dificuldade: dificuldade,
      avaliacao: (json['rating'] ?? 0).toDouble(),
      porcoes: (json['servings'] ?? 0).toInt(),
      imagem: json['image'] ?? '',
      ingredientes: List<String>.from(json['ingredients'] ?? []),
      preparo: List<String>.from(json['instructions'] ?? []),
    );
  }
}
