import 'package:material_ui/material_ui.dart';
import 'package:new_app_travio/pages/dashboard_page.dart';
import 'package:new_app_travio/pages/signup_page.dart';

import '../../../core/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            const Text(
              'travio',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 80),
            const Text(
              'Welcome back',
              style: TextStyle(
                fontFamily: 'Italiana',
                color: Colors.white,
                fontSize: 28,
              ),
            ),
            const Text(
              'Log in to your next hangout.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 30),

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
                hintText: 'Enter your password',
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: AppColors.field,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Forgot password?',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.lavender,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardPage(),
                  ),
                );
              },
              child: const Text(
                'Log in',
                style: TextStyle(color: AppColors.dark),
              ),
            ),
            const SizedBox(height: 60),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignupScreen(),
                    ),
                  );
                },
                child: const Text(
                  'New to Travio? Sign up',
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
