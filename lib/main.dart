import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.brown.shade900,
        appBar: AppBar(
          backgroundColor: Colors.brown.shade800,
          title: Center(
            child: Text(
              'Vidente Virtual',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ),
        ),
        body: vidente(),
      ),
    ),
  );
}

class vidente extends StatefulWidget {
  const vidente({super.key});

  @override
  State<vidente> createState() => _videnteState();
}

class _videnteState extends State<vidente> {
  int falarSorte = 1;
  void sorte() {
    setState(() {
      falarSorte = Random().nextInt(5) + 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          sorte();
        },
        child: Image.asset('imagens/vidente$falarSorte.png'),
      ),
    );
  }
}

