import 'package:flutter/material.dart';
import 'AudioEffectsScreen.dart';
 // importa sua tela de prática

class AudioTheoryScreen extends StatelessWidget {
  const AudioTheoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teoria do Áudio"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Multimídias: Por que o Áudio é Essencial",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // --- Seção 1 ---
            const Text(
              "1. A Essência do Som e da Percepção Humana",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "O som é um dos recursos mais dinâmicos e importantes que temos à disposição. "
                  "Seja em uma simples narração ou em uma trilha sonora complexa de um jogo, "
                  "entender seus princípios básicos é essencial para criar qualquer experiência multimídia. "
                  "A forma como o som nasce, se propaga e é interpretado pelo nosso cérebro serve como base "
                  "para tudo que ouvimos.\n\n"
                  "De forma técnica, o som é o resultado audível da vibração de corpos. "
                  "O que ouvimos nada mais é do que as variações de pressão que essas vibrações geram em um meio, "
                  "como o ar. Quando um objeto vibra, ele cria ondas de compressão e rarefação que se espalham ao redor.\n\n"
                  "É importante destacar que, quando o som se propaga, as partículas do meio não viajam junto com a onda, "
                  "elas apenas vibram em torno de um ponto de equilíbrio. O que realmente se move é a energia. "
                  "Quando essa energia chega ao ouvido, o tímpano vibra e transforma essas ondas em impulsos elétricos, "
                  "que o cérebro interpreta como som.\n\n"
                  "Nosso ouvido não capta todas as frequências. A faixa de audição humana vai de aproximadamente 16 a 20.000 Hz, "
                  "mas a sensibilidade diminui nas extremidades desse intervalo.",
            ),
            const SizedBox(height: 20),

            // --- Seção 2 ---
            const Text(
              "2. Propriedades Físicas e Perceptivas do Som",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "As três propriedades básicas do som (Intensidade, Altura e Timbre) são a chave para quem quer trabalhar com áudio. "
                  "Dominar esses conceitos abre espaço para moldar experiências, seja compondo música, criando efeitos para filmes "
                  "ou ajustando a clareza de uma voz em aplicativos.",
            ),
            const SizedBox(height: 15),

            const Text("2.1 Intensidade (Volume)", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
              "A intensidade, ou volume, está ligada à amplitude da onda sonora. Quanto maior a amplitude, mais forte percebemos o som. "
                  "Ela é medida em decibéis (dB).",
            ),
            const SizedBox(height: 10),
            const Text("Exemplos de intensidade sonora:", style: TextStyle(fontStyle: FontStyle.italic)),
            const Text("• Muito baixo (0–20 dB): farfalhar de folhas"),
            const Text("• Baixo (20–40 dB): conversa em tom baixo"),
            const Text("• Moderado (40–60 dB): conversa normal"),
            const Text("• Alto (60–80 dB): trânsito ou fábrica"),
            const Text("• Muito alto (80–100 dB): sirene ou caminhão"),
            const Text("• Ensurdecedor (100–120 dB): discoteca ou avião decolando"),

            const SizedBox(height: 15),
            const Text("2.2 Altura (Tom)", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
              "A altura diferencia sons graves de agudos. Está ligada à frequência da onda: quanto mais baixa, mais grave; "
                  "quanto mais alta, mais agudo. Exemplo: voz masculina (~120 Hz), voz feminina (~220 Hz).",
            ),

            const SizedBox(height: 15),
            const Text("2.3 Timbre", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
              "O timbre dá personalidade a um som. É graças a ele que distinguimos a mesma nota em um violino e em um piano. "
                  "Ele nasce da combinação de harmônicos, amplitudes e fases que formam ondas sonoras complexas.",
            ),

            const SizedBox(height: 20),

            // --- Seção 3 ---
            const Text(
              "3. O Papel Estratégico do Áudio em Multimídia e Jogos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "O áudio não deve ser visto apenas como complemento: ele é parte essencial da experiência. "
                  "Em projetos multimídia, a voz humana costuma ser usada para narração e diálogos, enquanto músicas e trilhas "
                  "criam atmosfera e emoção.",
            ),
            const SizedBox(height: 15),

            const Text("3.1 Funções Narrativas e Estruturais nos Jogos", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
              "• Metáfora: cria atmosfera e ambientação. A música pode transmitir tranquilidade ou tensão.\n"
                  "• Metonímia: funciona como marcador ou sinal, como uma trilha acelerada indicando perigo.",
            ),

            const SizedBox(height: 15),
            const Text("3.2 Impacto do Áudio na Experiência do Jogador", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text(
              "• Imersão e controle: efeitos sonoros reforçam a sensação de estar dentro do jogo.\n"
                  "• Narrativa e contexto: posicionam o jogador no tempo e espaço.\n"
                  "• Identidade: certos sons tornam-se ícones (ex: Pac-Man, Mortal Kombat).",
            ),

            const SizedBox(height: 30),
            const Text(
              "Agora é a sua vez: experimente aplicar esses conceitos, teste diferentes sons e perceba "
                  "na prática como eles mudam toda a experiência!",
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),

            const SizedBox(height: 40),

            // --- Botões de navegação ---
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center, // <-- centraliza os botões
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Voltar"),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 16), // espaço entre os botões
                  ElevatedButton.icon(
                    icon: const Icon(Icons.play_arrow),
                    label: const Text("Ir para prática"),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const AudioEffectsScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
