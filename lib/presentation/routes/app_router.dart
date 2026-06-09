import 'package:aarti_sangraha/data/models/aarti_model.dart';
import 'package:aarti_sangraha/data/models/category_model.dart';
import 'package:aarti_sangraha/presentation/screens/aarti_detail_screen.dart';
import 'package:aarti_sangraha/presentation/screens/category_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/bookmarks_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/search_screen.dart';
import '../screens/settings_screen.dart';
import '../widgets/app_bottom_nav.dart';

final router = GoRouter(
  routes: [
    ShellRoute(
      builder: (BuildContext context, GoRouterState state, Widget child) {
        final currentIndex = _locationToIndex(state.uri.toString());

        return Scaffold(
          appBar: AppBar(title: Text(_titleForIndex(currentIndex))),
          body: child,
          bottomNavigationBar: AppBottomNav(currentIndex: currentIndex),
        );
      },
      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomeScreen()),

        GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),

        GoRoute(
          path: '/favorites',
          builder: (_, __) => const FavoritesScreen(),
        ),

        GoRoute(
          path: '/bookmarks',
          builder: (_, __) => const BookmarksScreen(),
        ),

        GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
      ],
    ),

    /// Outside ShellRoute
    GoRoute(
      path: '/category',
      builder: (context, state) {
        final category = state.extra as CategoryModel;

        return CategoryScreen(category: category);
      },
    ),

    GoRoute(
      path: '/aarti-detail',
      builder: (context, state) {
        final aarti = state.extra as AartiModel;

        return AartiDetailScreen(aarti: aarti);
      },
    ),
  ],
);

int _locationToIndex(String location) {
  if (location.startsWith('/search')) {
    return 1;
  }

  if (location.startsWith('/favorites')) {
    return 2;
  }

  if (location.startsWith('/bookmarks')) {
    return 3;
  }

  if (location.startsWith('/settings')) {
    return 4;
  }

  return 0;
}

String _titleForIndex(int index) {
  switch (index) {
    case 1:
      return 'Search';

    case 2:
      return 'Favorites';

    case 3:
      return 'Bookmarks';

    case 4:
      return 'Settings';

    default:
      return '🙏 Aarti Sangraha';
  }
}
