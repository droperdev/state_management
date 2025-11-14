import 'package:flutter/material.dart';
import 'package:state_management/pages/bloc_page.dart';
import 'package:state_management/pages/cubit_page.dart';
import 'package:state_management/pages/getx_page.dart';
import 'package:state_management/pages/inherited_widget_page.dart';
import 'package:state_management/pages/provider_page.dart';
import 'package:state_management/pages/riverpod_page.dart';
import 'package:state_management/pages/simple_state_page.dart';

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
        '/simple_state': (context) =>
            SimpleStatePage(title: 'Simple State Demo'),
        '/inherited_widget': (context) =>
            InheritedWidgetPage(title: 'Inherited Widget Demo'),
        '/provider': (context) => ProviderPage(),
        '/riverpod': (context) => RiverpodPage(),
        '/cubit': (context) => const CubitPage(),
        '/bloc': (context) => const BlocPage(),
        '/getx': (context) => GetxPage(),
      },
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      {'title': 'Simple State', 'route': '/simple_state'},
      {'title': 'Inherited Widget', 'route': '/inherited_widget'},
      {'title': 'Provider', 'route': '/provider'},
      {'title': 'Riverpod', 'route': '/riverpod'},
      {'title': 'Cubit', 'route': '/cubit'},
      {'title': 'Bloc', 'route': '/bloc'},
      {'title': 'GetX', 'route': '/getx'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('State Management Examples')),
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
