import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/theme/theme_bloc.dart';
import '../blocs/theme/theme_event.dart';

class TopNav extends StatelessWidget implements PreferredSizeWidget {
  TopNav({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Jawahar — Blog'),
      actions: [
        IconButton(
          tooltip: 'Toggle theme',
          icon: const Icon(Icons.brightness_6),
          onPressed: () => context.read<ThemeBloc>().add(ToggleThemeEvent()),
        ),
        IconButton(
          tooltip: 'LinkedIn (dummy)',
          icon: const Icon(Icons.link),
          onPressed: () {
            // dummy link - replace later
            // final url = 'https://www.linkedin.com/in/jawahar-dummy';
            // use url_launcher if you want to open
          },
        ),
        IconButton(
          tooltip: 'Instagram (dummy)',
          icon: const Icon(Icons.camera_alt),
          onPressed: () {
            //final url = 'https://www.instagram.com/jawahar_dummy';
          },
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}
