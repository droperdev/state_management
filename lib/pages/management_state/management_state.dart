import 'package:flutter/material.dart';

class ManagementStatePage extends StatelessWidget {
  const ManagementStatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final managementPages = [
      {'title': 'Simple State', 'route': 'management_state/simple_state'},
      {
        'title': 'Inherited Widget',
        'route': 'management_state/inherited_widget',
      },
      {'title': 'Provider', 'route': 'management_state/provider'},
      {'title': 'Riverpod', 'route': 'management_state/riverpod'},
      {'title': 'Cubit', 'route': 'management_state/cubit'},
      {'title': 'Bloc', 'route': 'management_state/bloc'},
      {'title': 'GetX', 'route': 'management_state/getx'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Management State Demo')),
      body: Center(
        child: ListView.builder(
          itemBuilder: (context, index) {
            final page = managementPages[index];
            return ListTile(
              title: Text(page['title'] ?? ''),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(context, page['route'] ?? '/');
              },
            );
          },
          itemCount: managementPages.length,
        ),
      ),
    );
  }
}
