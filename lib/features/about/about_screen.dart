import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Jawahar', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            const Text('Flutter Developer — Avadi, Chennai'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                // downloads the resume file from assets
                final bytes = await rootBundle.load('assets/resume.pdf');
                // For web you might open in new tab:
                // Use `url_launcher` if you prefer to open a stored web URL.
                // For now show a simple snackbar that file exists.
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Resume available in assets/resume.pdf')));
              },
              icon: const Icon(Icons.download),
              label: const Text('Download Resume'),
            ),
            const SizedBox(height: 24),
            const Text('Contact'),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.link),
              label: const Text('LinkedIn'),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.camera_alt),
              label: const Text('Instagram'),
            ),
          ],
        ),
      ),
    );
  }
}
