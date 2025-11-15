import 'package:flutter/material.dart';

class AnimatedButtonPage extends StatelessWidget {
  const AnimatedButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animate Button Demo')),
      body: Center(child: const AnimatedButton()),
    );
  }
}

class AnimatedButton extends StatefulWidget {
  const AnimatedButton({super.key});

  @override
  State<StatefulWidget> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool _isPressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        width: _isPressed ? 180 : 200,
        height: _isPressed ? 50 : 55,
        decoration: BoxDecoration(
          color: _isPressed ? Colors.blue[700] : Colors.blue,
          borderRadius: BorderRadius.circular(_isPressed ? 25 : 30),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withValues(alpha: _isPressed ? 0.5 : 0.3),
              blurRadius: _isPressed ? 10 : 20,
              offset: Offset(0, _isPressed ? 3 : 8),
            ),
          ],
        ),
        child: Center(
          child: Text(
            'Transfer',
            style: TextStyle(
              color: Colors.white,
              fontSize: _isPressed ? 18 : 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
