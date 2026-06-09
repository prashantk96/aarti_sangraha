import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/category_model.dart';
import '../../logic/aarti/aarti_bloc.dart';
import '../../logic/aarti/aarti_state.dart';

class CategoryScreen extends StatelessWidget {
  final CategoryModel category;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: BlocBuilder<AartiBloc, AartiState>(
        builder: (context, state) {
          if (state is AartiLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AartiError) {
            return Center(child: Text(state.message));
          }

          if (state is AartiLoaded) {
            final categoryAartis = state.aartis.where((aarti) {
              return aarti.categoryId == category.id;
            }).toList();

            if (categoryAartis.isEmpty) {
              return Center(child: Text('No Aartis found in ${category.name}'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: categoryAartis.length,
              itemBuilder: (context, index) {
                final aarti = categoryAartis[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(aarti.title),
                    subtitle: Text(aarti.language.toUpperCase()),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      context.push('/aarti-detail', extra: aarti);
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
