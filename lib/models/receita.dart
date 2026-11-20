class Receita {
  final int id;
  final String nome;
  final String categoria;
  final int tempo;
  final String dificuldade;
  final double avaliacao;
  final int porcoes;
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
    required this.ingredientes,
    required this.preparo,
  });
}
