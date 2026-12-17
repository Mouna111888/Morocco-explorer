
import 'package:flutter/material.dart';
import 'l10n/app_strings.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';
import 'services/favorites_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FavoritesService.loadFavorites();

  runApp(const MoroccoExplorerApp());
}

class MoroccoExplorerApp extends StatelessWidget {
  const MoroccoExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) {
        return MaterialApp(
          title: 'Morocco Explorer',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          builder: (context, child) => Directionality(
            textDirection: lang == 'ar'
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: child!,
          ),
          home: const WelcomeScreen(),
        );
      },
    );
  }
}
