import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frase do Dia',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Frase do Dia'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  var frases = [
    "Acredite em você.",
    "Nunca desista dos seus sonhos.",
    "Cada dia é uma nova oportunidade.",
    "Grandes conquistas começam pequenas."
  ];

  var imagens = [
    "assets/imagem1.jpg",
    "assets/imagem2.jpg",
    "assets/imagem3.jpg",
    "assets/imagem4.jpg"
  ];

  String fraseAtual = "Clique no botão para ver a frase do dia!";
  String imagemAtual = "assets/imagem1.jpg";

  void gerarFrase() {

    int numero = Random().nextInt(frases.length);

    setState(() {
      fraseAtual = frases[numero];
      imagemAtual = imagens[numero];
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(imagemAtual, height: 200),

            const SizedBox(height: 20),

            Text(
              fraseAtual,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
                fontFamily: 'serif',
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: gerarFrase,
              child: const Text("Nova Frase"),
            )

          ],
        ),
      ),
    );
  }
}