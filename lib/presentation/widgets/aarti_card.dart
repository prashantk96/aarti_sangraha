import 'package:flutter/material.dart';

import '../../data/models/aarti_model.dart';

class AartiCard extends StatelessWidget {
  final AartiModel aarti;
  final VoidCallback onTap;

  const AartiCard({super.key, required this.aarti, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(aarti.title),
        subtitle: Text(aarti.language),
        onTap: onTap,
      ),
    );
  }
}
