import 'package:material_ui/material_ui.dart';

import '../../../core/app_colors.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            const Text(
              'travio',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 60),
            const Text(
              'Create an account',
              style: TextStyle(color: Colors.white, fontSize: 28),
            ),
            const Text(
              'Your next adventure starts here.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 30),

            const Text('Full name', style: TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter your full name',
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: AppColors.field,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            const Text('Email', style: TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter your Email',
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: AppColors.field,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            const Text('Password', style: TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            const TextField(
              obscureText: true,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Create a password',
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: AppColors.field,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lavender,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {},
              child: const Text(
                'Create account',
                style: TextStyle(color: AppColors.dark),
              ),
            ),
            const SizedBox(height: 40),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Already have an account? Log in',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
