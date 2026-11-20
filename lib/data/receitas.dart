import '../models/receita.dart';

final List<Receita> receitas = [
  Receita(
    id: 1,
    nome: 'Classic Margherita Pizza',
    categoria: 'Italiana',
    tempo: 35,
    dificuldade: 'Fácil',
    avaliacao: 4.6,
    porcoes: 4,
    ingredientes: [
      'Massa de pizza',
      'Molho de tomate',
      'Muçarela fresca',
      'Tomates',
      'Manjericão',
    ],
    preparo: [
      'Preaqueça o forno a 245 °C.',
      'Espalhe o molho de tomate sobre a massa.',
      'Adicione a muçarela e os tomates.',
      'Leve ao forno até a massa ficar dourada.',
      'Finalize com folhas de manjericão.',
    ],
  ),
];
