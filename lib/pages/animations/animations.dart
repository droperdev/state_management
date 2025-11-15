import 'package:flutter/material.dart';

class AnimationsPage extends StatelessWidget {
  const AnimationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const animationsPage = [
      {'title': 'Animated Button', 'route': 'animations/animated_button'},
      {'title': 'Card expandable', 'route': 'animations/card_expandable'},
      {'title': 'Animated Opacity', 'route': 'animations/animated_opacity'},
      {
        'title': 'Animated Positioned',
        'route': 'animations/animated_positioned',
      },
      {
        'title': 'Animation Velocity Light',
        'route': 'animations/animation_velocity_light',
      }
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Animations Demo')),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context, index) {
            final page = animationsPage[index];
            return ListTile(
              title: Text(page['title'] ?? ''),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(context, page['route'] ?? '/');
              },
            );
          },
          itemCount: animationsPage.length,
        ),
      ),
    );
  }
}
