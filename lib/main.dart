import 'package:aarti_sangraha/data/datasource/local_datasource.dart';
import 'package:aarti_sangraha/data/datasource/supabase_datasource.dart';
import 'package:aarti_sangraha/data/repositories/aarti_repository.dart';
import 'package:aarti_sangraha/data/repositories/category_repository.dart';
import 'package:aarti_sangraha/data/repositories/search_repository.dart';
import 'package:aarti_sangraha/data/repositories/settings_repository.dart';
import 'package:aarti_sangraha/logic/aarti/aarti_bloc.dart';
import 'package:aarti_sangraha/logic/aarti/aarti_event.dart';
import 'package:aarti_sangraha/logic/category/category_bloc.dart';
import 'package:aarti_sangraha/logic/category/category_event.dart';
import 'package:aarti_sangraha/logic/search/search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/services/hive_service.dart';
import 'core/services/supabase_service.dart';
import 'core/theme/app_theme.dart';

import 'logic/theme/theme_bloc.dart';
import 'logic/theme/theme_state.dart';

import 'presentation/routes/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  await SupabaseService.init();

  // Datasources
  final remoteDatasource = SupabaseDatasource();

  final localDatasource = LocalDatasource();

  // Repositories
  final aartiRepository = AartiRepository(
    remote: remoteDatasource,
    local: localDatasource,
  );

  final settingsRepository = SettingsRepository(localDatasource);

  final categoryRepository = CategoryRepository(remoteDatasource);

  final searchRepository = SearchRepository(remoteDatasource);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeBloc(settingsRepository)),

        BlocProvider(
          create: (_) => AartiBloc(aartiRepository)..add(LoadAartis()),
        ),

        BlocProvider(
          create: (_) =>
              CategoryBloc(categoryRepository)..add(LoadCategories()),
        ),

        BlocProvider(create: (_) => SearchBloc(searchRepository)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
          routerConfig: router,
        );
      },
    );
  }
}
