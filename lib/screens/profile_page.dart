import 'package:flutter/material.dart';
import '../constants/colors.dart';

class ProfilePage extends StatelessWidget {
  final String username;

  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/images/avatar.jpeg'),
          ),
          const SizedBox(height: 20),
          Text(
            'Halo, $username! 👋',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Senang melihatmu kembali di ToDo App 💖',
            style: TextStyle(fontSize: 16, color: tdGrey),
          ),
        ],
      ),
    );
  }
}
