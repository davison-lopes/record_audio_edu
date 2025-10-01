class Question {
  final int id, answer;
  final String question;
  final List<String> options;

  Question({required this.id, required this.question, required this.answer, required this.options});
}

const List sample_data = [
  {
    "id": 1,
    "question":
        "O intervalo audível para o ouvido humano, em condições normais, está entre:",
    "options": [' 0 Hz e 5.000 Hz', '10 Hz e 50.000 Hz', '20 Hz e 20.000 Hz', '200 Hz e 200.000 Hz.'],
    "answer_index": 2,
  },
  {
    "id": 2,
    "question": "A intensidade sonora está relacionada diretamente com:",
    "options": ['A altura do som.', 'A frequência da onda', 'O volume percebido.', 'O timbre da fonte'],
    "answer_index": 2,
  },
  {
    "id": 3,
    "question": "O formato MP3 é classificado como:",
    "options": ['Compressão sem perdas.', 'Compressão com perdas.', 'Codificação binária pura', 'Som sintético gerado por MIDI'],
    "answer_index": 1,
  },
  {
    "id": 4,
    "question": "A percepção de sons graves e agudos está ligada a:",
    "options": ['Intensidade sonora.', 'Frequência da onda.', ' Compressão utilizada', 'Taxa de bits do arquivo'],
    "answer_index": 1,
  },
  {
    "id": 5,
    "question": "O formato OGG Vorbis é conhecido por:",
    "options": [' Ser proprietário e fechado', 'aberto, compressão com perdas', ' Não permitir streaming.', 'Utilizado apenas em MIDI'],
    "answer_index": 1,
  },

];
