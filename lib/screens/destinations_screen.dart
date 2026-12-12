import 'package:flutter/material.dart';
import '../data/destinations_data.dart';
import '../l10n/app_strings.dart';
import '../widgets/category_card.dart';
import '../widgets/destination_card.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'destination_detail_screen.dart';

class DestinationsScreen extends StatefulWidget {
  const DestinationsScreen({super.key});

  @override
  State<DestinationsScreen> createState() => _DestinationsScreenState();
}

class _DestinationsScreenState extends State<DestinationsScreen> {
  String? _category; // null = tout

  static const _cats = [
    ('nature', Icons.park),
    ('culture', Icons.mosque),
    ('beach', Icons.beach_access),
    ('adventure', Icons.terrain),
  ];

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    final list = destinations
        .where((d) => _category == null || d.category == _category)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E8),
      appBar: AppBar(
        title: Text(S.t('destinations')),
        backgroundColor: kRed,
        foregroundColor: Colors.white,
        actions: const [LanguageButton(color: kGold)],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                CategoryCard(
                  label: S.t('all'),
                  icon: Icons.apps,
                  selected: _category == null,
                  onTap: () => setState(() => _category = null),
                ),
                for (final (key, icon) in _cats)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 10),
                    child: CategoryCard(
                      label: S.t(key),
                      icon: icon,
                      selected: _category == key,
                      onTap: () => setState(
                          () => _category = _category == key ? null : key),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: list.length,
              itemBuilder: (context, i) => DestinationCard(
                destination: list[i],
                onTap: () => openDestination(context, list[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}