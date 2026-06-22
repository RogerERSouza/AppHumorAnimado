import 'package:flutter/material.dart';

void main() {
  runApp(const MoodApp());
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MoodHome(),
    );
  }
}

class MoodHome extends StatefulWidget {
  @override
  State<MoodHome> createState() => _MoodHomeState();
}

class _MoodHomeState extends State<MoodHome> {
  Color cor = Colors.grey;
  IconData icone = Icons.sentiment_neutral;
  String texto = "Escolha um humor";
  String mensagem = "";
  double tamanho = 180;
  double borda = 20;
  String humorAtual = "";

  void mudarHumor(String humor) {
    setState(() {
      humorAtual = humor;

      switch (humor) {
        case "Feliz":
          cor = Colors.yellow;
          icone = Icons.sentiment_very_satisfied;
          texto = "Hoje estou feliz!";
          mensagem = "Você escolheu o humor Feliz.";
          tamanho = 220;
          borda = 40;
          break;

        case "Calmo":
          cor = Colors.lightBlue;
          icone = Icons.cloud;
          texto = "Momento de tranquilidade.";
          mensagem = "Você escolheu o humor Calmo.";
          tamanho = 190;
          borda = 60;
          break;

        case "Animado":
          cor = Colors.orange;
          icone = Icons.flash_on;
          texto = "Energia total!";
          mensagem = "Você escolheu o humor Animado.";
          tamanho = 240;
          borda = 15;
          break;
      }
    });
  }

  Widget cenaHumor() {
    if (humorAtual.isEmpty) return const SizedBox();

    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 20),
      duration: const Duration(seconds: 2),
      builder: (context, value, child) {
        switch (humorAtual) {
          case "Feliz":
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wb_sunny,
                    color: Colors.orange, size: 50),
                SizedBox(width: value),
                const Icon(Icons.auto_awesome,
                    color: Colors.yellow, size: 35),
              ],
            );

          case "Calmo":
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.cloud,
                    color: Colors.blueGrey, size: 40 + value),
                const SizedBox(width: 10),
                Icon(Icons.cloud,
                    color: Colors.blueGrey, size: 30 + value),
              ],
            );

          case "Animado":
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flash_on,
                    color: Colors.orange, size: 40 + value),
                const SizedBox(width: 10),
                Icon(Icons.star,
                    color: Colors.amber, size: 25 + value),
              ],
            );

          default:
            return const SizedBox();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood App"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                "Escolha um humor e veja a tela mudar!",
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              AnimatedContainer(
                duration: const Duration(milliseconds: 800),
                width: tamanho,
                height: tamanho,
                decoration: BoxDecoration(
                  color: cor,
                  borderRadius: BorderRadius.circular(borda),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icone,
                      size: 60,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      texto,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              AnimatedOpacity(
                opacity: humorAtual.isEmpty ? 0 : 1,
                duration: const Duration(seconds: 1),
                child: Column(
                  children: [
                    Text(
                      mensagem,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    cenaHumor(),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => mudarHumor("Feliz"),
                    child: const Text("Feliz"),
                  ),
                  ElevatedButton(
                    onPressed: () => mudarHumor("Calmo"),
                    child: const Text("Calmo"),
                  ),
                  ElevatedButton(
                    onPressed: () => mudarHumor("Animado"),
                    child: const Text("Animado"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}