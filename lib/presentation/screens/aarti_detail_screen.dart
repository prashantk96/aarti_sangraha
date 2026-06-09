import 'package:flutter/material.dart';

import '../../data/models/aarti_model.dart';

class AartiDetailScreen extends StatelessWidget {
  final AartiModel aarti;

  const AartiDetailScreen({super.key, required this.aarti});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(aarti.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text(
            aarti.lyrics,
            style: const TextStyle(fontSize: 22, height: 1.8),
          ),
        ),
      ),
    );
  }
}
