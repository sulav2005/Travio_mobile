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
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Create an account',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Colors.white,
                fontSize: 32,
              ),
            ),
            const Text(
              'Your next adventure starts here.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 30),

            _field('First Name', 'Enter your first name'),
            _field('Last Name', 'Enter your last name'),
            _field('Age', 'Enter your age', type: TextInputType.number),
            _labelled(
              'Gender',
              DropdownButtonFormField<String>(
                decoration: _decoration(),
                hint: const Text(
                  'Select your gender',
                  style: TextStyle(color: Colors.white54),
                ),
                dropdownColor: AppColors.field,
                style: const TextStyle(color: Colors.white),
                items: [
                  for (final gender in [
                    'Female',
                    'Male',
                    'Other',
                    'Prefer not to say',
                  ])
                    DropdownMenuItem(value: gender, child: Text(gender)),
                ],
                onChanged: (value) {},
              ),
            ),
            _field(
              'Phone Number',
              'Enter your phone number',
              type: TextInputType.phone,
            ),
            _field(
              'Email',
              'Enter your email',
              type: TextInputType.emailAddress,
            ),
            _field('Password', 'Create a password', hide: true),
            const SizedBox(height: 10),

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
            const SizedBox(height: 24),

            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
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

  // Shared style for all inputs
  InputDecoration _decoration([String? hint]) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white54),
      filled: true,
      fillColor: AppColors.field,
      border: const OutlineInputBorder(),
    );
  }

  // A label with an input below it
  Widget _labelled(String label, Widget input) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 8),
          input,
        ],
      ),
    );
  }

  // A labelled text box
  Widget _field(
    String label,
    String hint, {
    TextInputType? type,
    bool hide = false,
  }) {
    return _labelled(
      label,
      TextField(
        keyboardType: type,
        obscureText: hide,
        style: const TextStyle(color: Colors.white),
        decoration: _decoration(hint),
      ),
    );
  }
}
