import 'package:flutter/material.dart';

class ExplicitaAnimationExample extends StatefulWidget {
  const ExplicitaAnimationExample({super.key});

  @override
  State<ExplicitaAnimationExample> createState() =>
      _ExplicitaAnimationExampleState();
}

class _ExplicitaAnimationExampleState extends State<ExplicitaAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<Color?> _colorAnimation; //agregado animación de color

  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _sizeAnimation = Tween<double>(
      begin: 100,
      end: 200,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _colorAnimation = ColorTween(
      //agregado configuración del color
      begin: Colors.orange,
      end: Colors.blue,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toogleAnimation() {
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    _isExpanded = !_isExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Animación Explícita')),
      body: Center(
        child: GestureDetector(
          onTap: _toogleAnimation,
          child: Container(
            width: _sizeAnimation.value,
            height: _sizeAnimation.value,
            color: _colorAnimation.value, //agregado animación de color
            child: Center(
              child: Text(
                _isExpanded ? 'Cerrar' : 'Abrir', //agregado texto dinámico
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
