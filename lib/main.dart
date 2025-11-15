import 'package:flutter/material.dart';
import 'package:state_management/pages/animations/animated_button.dart';
import 'package:state_management/pages/animations/animated_opacity.dart';
import 'package:state_management/pages/animations/animated_positioned.dart';
import 'package:state_management/pages/animations/animation_velocity_light.dart';
import 'package:state_management/pages/animations/animations.dart';
import 'package:state_management/pages/animations/card_expandable.dart';
import 'package:state_management/pages/management_state/bloc_page.dart';
import 'package:state_management/pages/management_state/cubit_page.dart';
import 'package:state_management/pages/management_state/getx_page.dart';
import 'package:state_management/pages/management_state/inherited_widget_page.dart';
import 'package:state_management/pages/management_state/management_state.dart';
import 'package:state_management/pages/management_state/provider_page.dart';
import 'package:state_management/pages/management_state/riverpod_page.dart';
import 'package:state_management/pages/management_state/simple_state_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: const MainPage(),
      routes: {
        'management_state': (context) => const ManagementStatePage(),
        'management_state/simple_state': (context) =>
            SimpleStatePage(title: 'Simple State Demo'),
        'management_state/inherited_widget': (context) =>
            InheritedWidgetPage(title: 'Inherited Widget Demo'),
        'management_state/provider': (context) => ProviderPage(),
        'management_state/riverpod': (context) => RiverpodPage(),
        'management_state/cubit': (context) => const CubitPage(),
        'management_state/bloc': (context) => const BlocPage(),
        'management_state/getx': (context) => GetxPage(),
        'animations': (context) => AnimationsPage(),
        'animations/animated_button': (context) => const AnimatedButtonPage(),
        'animations/card_expandable': (context) => const CardExpandablePage(),
        'animations/animated_opacity': (context) => const AnimatedOpacityPage(),
        'animations/animated_positioned': (context) =>
            const AnimatedPositionedPage(),
        'animations/animation_velocity_light': (context) =>
            const AnimationVelocityLightPage(),
      },
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      {'title': 'Management State', 'route': 'management_state'},
      {'title': 'Animations', 'route': 'animations'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter App Demo')),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context, index) {
            final page = pages[index];
            return ListTile(
              title: Text(page['title'] ?? ''),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(context, page['route'] ?? '/');
              },
            );
          },
          itemCount: pages.length,
        ),
      ),
    );
  }
}
