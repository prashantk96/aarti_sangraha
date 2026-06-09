import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/search/search_bloc.dart';
import '../../logic/search/search_event.dart';
import '../../logic/search/search_state.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(hintText: 'Search Aarti'),
            onChanged: (value) {
              context.read<SearchBloc>().add(SearchAarti(value));
            },
          ),
        ),
        Expanded(
          child: BlocBuilder<SearchBloc, SearchState>(
            builder: (_, state) {
              if (state is SearchLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is SearchLoaded) {
                return ListView.builder(
                  itemCount: state.result.length,
                  itemBuilder: (_, index) {
                    return ListTile(title: Text(state.result[index].title));
                  },
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ],
    );
  }
}
