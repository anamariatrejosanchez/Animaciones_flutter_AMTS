import 'package:flutter/material.dart';

class ImplicitaAnimationExample extends StatefulWidget {
  const ImplicitaAnimationExample({super.key});

  @override
  State<ImplicitaAnimationExample> createState() =>
      _ImplicitaAnimationExampleState();
}

class _ImplicitaAnimationExampleState extends State<ImplicitaAnimationExample> {
  bool _big = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animación Implícita')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _big = !_big;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            width: _big ? 200 : 100,
            height: _big ? 200 : 100,
            color: _big
                ? Colors.green
                : Colors.red, //cambio de color de verde a rojo
            child: Center(
              child: Text(
                _big
                    ? 'Contraer'
                    : 'Expandir', //Cambio de texto de "Expandir" y "Contraer"
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
