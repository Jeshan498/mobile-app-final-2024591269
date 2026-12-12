import 'package:material_ui/material_ui.dart';

import '../utils/app_info.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  'assets/images/profile.png',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.person, size: 150),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                studentName,
                style: textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text('Student ID: $studentId', style: textTheme.titleMedium),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 8),
              Text(appName, style: textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(courseName, textAlign: TextAlign.center),
              const SizedBox(height: 4),
              const Text('Recipe data from TheMealDB'),
            ],
          ),
        ),
      ),
    );
  }
}
