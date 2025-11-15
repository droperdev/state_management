import 'package:flutter/material.dart';

class AnimationVelocityLightPage extends StatelessWidget {
  const AnimationVelocityLightPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animation Velocity Light')),
      body: SafeArea(
        child: const Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50),
                Text(
                  'Velocity of Light (Controller)',
                  style: TextStyle(fontSize: 20),
                ),
                AnimationVelocityLight(),
                SizedBox(height: 50),
                Text(
                  'Velocity of Light (TweenAnimationBuilder)',
                  style: TextStyle(fontSize: 20),
                ),
                TweenAnimation(),
                SizedBox(height: 50),
                Text('(Implicit Animation)', style: TextStyle(fontSize: 20)),
                ImplicitAnimation(),
                SizedBox(height: 50),
                Text(
                  '(Personalized Implicit Animation)',
                  style: TextStyle(fontSize: 20),
                ),
                PersonalizedImplicitAnimation(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class PersonalizedImplicitAnimation extends StatefulWidget {
  const PersonalizedImplicitAnimation({super.key});

  @override
  State<PersonalizedImplicitAnimation> createState() =>
      _PersonalizedImplicitAnimationState();
}

class _PersonalizedImplicitAnimationState
    extends State<PersonalizedImplicitAnimation> {
  double _sliderValue = 0;
  Color _newColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Center(
              child: TweenAnimationBuilder(
                tween: ColorTween(begin: Colors.white, end: _newColor),
                duration: Duration(seconds: 2),
                curve: Curves.bounceOut,
                builder: (context, color, _) {
                  return ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      color ?? Colors.white,
                      BlendMode.modulate,
                    ),
                    child: Image.asset('assets/images/logo.png', width: 200),
                  );
                },
              ),
            ),
            Slider.adaptive(
              value: _sliderValue,
              onChanged: (value) {
                 _sliderValue = value;
                setState(() {
                 
                  _newColor = Color.lerp(
                    Colors.white,
                    Colors.red,
                    _sliderValue,
                  )!;
                });
              },
            ),
          ],
        ),
      ],
    );
  }
}

class ImplicitAnimation extends StatefulWidget {
  const ImplicitAnimation({super.key});
  @override
  State<ImplicitAnimation> createState() => _ImplicitAnimationState();
}

class _ImplicitAnimationState extends State<ImplicitAnimation> {
  bool _bigger = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          width: _bigger ? 100 : 250,
          duration: const Duration(seconds: 1),
          curve: Curves.easeInOutQuint,
          child: Image.asset('assets/images/logo.png'),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _bigger = !_bigger;
            });
          },
          child: const Text('Animate'),
        ),
      ],
    );
  }
}

///
/// Recomendado y más simplificado
///
class TweenAnimation extends StatelessWidget {
  const TweenAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: 299792458),
      duration: const Duration(seconds: 5),
      builder: (context, value, child) {
        return Text(
          '${value.round()} m/s',
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        );
      },
    );
  }
}

///
///No recomendado, solo es para entender como funciona
///
class AnimationVelocityLight extends StatefulWidget {
  const AnimationVelocityLight({super.key});

  @override
  State<AnimationVelocityLight> createState() => _AnimationVelocityLightState();
}

class _AnimationVelocityLightState extends State<AnimationVelocityLight>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int i = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    _controller.addListener(_update);
    _controller.forward();
  }

  void _update() {
    setState(() {
      i = (_controller.value * 299792458).round();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$i m/s',
      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
    );
  }
}
