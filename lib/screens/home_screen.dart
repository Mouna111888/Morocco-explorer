import 'package:flutter/material.dart';

import '../data/destinations_data.dart';
import '../l10n/app_strings.dart';
import '../models/destination.dart';
import '../widgets/category_card.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/destination_card.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'destination_detail_screen.dart';
import '../widgets/desert_scene.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  String? _category; // null = toutes

  static const _categories = [
    ('nature', Icons.park),
    ('culture', Icons.mosque),
    ('beach', Icons.beach_access),
    ('adventure', Icons.terrain),
  ];

  bool _matches(Destination d) {
    final q = _query.trim().toLowerCase();
    final okCat = _category == null || d.category == _category;
    final okQuery =
        q.isEmpty || d.name.values.any((n) => n.toLowerCase().contains(q));
    return okCat && okQuery;
  }

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    final filtering = _query.trim().isNotEmpty || _category != null;
    final List<Destination> list = filtering
        ? destinations.where(_matches).toList()
        : destinations.where((d) => d.popular).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E8),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _header(),
          const SizedBox(height: 20),
          _sectionTitle(S.t('categories')),
          const SizedBox(height: 10),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final (key, icon) = _categories[i];
                return CategoryCard(
                  label: S.t(key),
                  icon: icon,
                  selected: _category == key,
                  onTap: () =>
                      setState(() => _category = _category == key ? null : key),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          _sectionTitle(S.t('popular')),
          const SizedBox(height: 12),
          if (list.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Center(child: Text(S.t('no_results'))),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  for (final d in list)
                    DestinationCard(
                      destination: d,
                      onTap: () => openDestination(context, d),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF3B0A0D),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF8E1B21), Color(0xFF3B0A0D)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Stack(
        children: [
                    const Positioned.fill(
            child: CustomPaint(painter: StarsPainter(count: 28)),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppLogo(size: 48),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          S.t('app_name'),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: kGold,
                          ),
                        ),
                      ),
                      const LanguageButton(color: kGold),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    S.t('welcome'),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 18),
                  CustomSearchBar(
                    hint: S.t('search_hint'),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
