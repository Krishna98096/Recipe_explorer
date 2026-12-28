import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 64,
                backgroundColor: Color(0xFFE8EDE5),
                child: Icon(
                  Icons.restaurant_menu,
                  color: AppColors.green,
                  size: 48,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Recipe Explorer',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Discover meals, explore recipes, and save your favorites.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
