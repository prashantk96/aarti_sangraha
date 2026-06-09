import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/theme/theme_bloc.dart';
import '../../logic/theme/theme_event.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.dark_mode),
          title: const Text('Dark Mode'),
          onTap: () {
            context.read<ThemeBloc>().add(ToggleTheme());
          },
        ),
      ],
    );
  }
}
