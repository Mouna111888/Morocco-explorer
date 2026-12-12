import 'package:flutter/material.dart';
import '../data/destinations_data.dart';
import '../l10n/app_strings.dart';
import '../widgets/destination_card.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'destination_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E8),
      appBar: AppBar(
        title: Text(S.t('favorites')),
        backgroundColor: kRed,
        foregroundColor: Colors.white,
        actions: const [LanguageButton(color: kGold)],
      ),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: favoriteIds,
        builder: (context, favs, _) {
          final list = destinations.where((d) => favs.contains(d.id)).toList();

          if (list.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.favorite_border, size: 72, color: kRed),
                    const SizedBox(height: 16),
                    Text(
                      S.t('no_favorites'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, i) => DestinationCard(
              destination: list[i],
              onTap: () => openDestination(context, list[i]),
            ),
          );
        },
      ),
    );
  }
}