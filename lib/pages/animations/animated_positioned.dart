import 'package:flutter/material.dart';

class AnimatedPositionedPage extends StatelessWidget {
  const AnimatedPositionedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animated Positioned Demo')),
      body: Center(child: const CardSlider()),
    );
  }
}

class CardSlider extends StatefulWidget {
  const CardSlider({super.key});

  @override
  State<CardSlider> createState() => _CardSliderState();
}

class _CardSliderState extends State<CardSlider> {
  int _currentIndex = 0;
  final List<Color> _colors = [Colors.blue, Colors.purple, Colors.orange];

  @override
  Widget build(BuildContext context) {
    final List<Color> order = [
      _colors[_currentIndex],
      _colors[(_currentIndex + 1) % _colors.length],
      _colors[(_currentIndex + 2) % _colors.length],
    ];
    return SizedBox(
      height: 250,
      child: Stack(
        children: [
          for (int i = 0; i < order.length; i++)
            AnimatedPositioned(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              top: i == _currentIndex ? 0 : 20.0 * (i - _currentIndex).abs(),
              left:
                  20.0 +
                  (i == _currentIndex ? 0 : 30.0 * (i - _currentIndex).abs()),
              right:
                  20.0 +
                  (i == _currentIndex ? 0 : 30.0 * (i - _currentIndex).abs()),
              child: GestureDetector(
                onTap: () => setState(() => _currentIndex = i),
                child: AnimatedOpacity(
                  opacity: i == _currentIndex ? 1.0 : 0.7,
                  duration: Duration(milliseconds: 300),
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: order[i],
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Card ${i + 1}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          Text(
                            '**** **** **** ${1234 + i}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
