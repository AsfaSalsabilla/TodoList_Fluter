import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../constants/colors.dart';
import '../model/todo.dart';
import 'settings_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final todoBox = Hive.box<ToDo>('todoBox');

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.menu, size: 60, color: tdBlue),
          const SizedBox(height: 20),
          const Text(
            'Menu Utama',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                  ),
                  );

            },
            style: ElevatedButton.styleFrom(backgroundColor: tdBlue),
            child: const Text('Pengaturan'),
          ),
        ],
      ),
    );
  }
}
