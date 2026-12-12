import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../models/trip.dart';
import '../widgets/category_card.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'itinerary_screen.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  double _budget = 600;
  double _days = 4;
  final Set<String> _cats = {};

  static const _categories = [
    ('nature', Icons.park),
    ('culture', Icons.mosque),
    ('beach', Icons.beach_access),
    ('adventure', Icons.terrain),
  ];

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E8),
      appBar: AppBar(
        title: Text(S.t('plan_trip')),
        backgroundColor: kRed,
        foregroundColor: Colors.white,
        actions: const [LanguageButton(color: kGold)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _SectionCard(
            title: S.t('daily_budget'),
            value: '${_budget.round()} MAD',
            child: Slider(
              value: _budget,
              min: 400,
              max: 1500,
              divisions: 22,
              activeColor: kRed,
              onChanged: (v) => setState(() => _budget = v),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: S.t('duration'),
            value: '${_days.round()} ${S.t('days')}',
            child: Slider(
              value: _days,
              min: 1,
              max: 14,
              divisions: 13,
              activeColor: kRed,
              onChanged: (v) => setState(() => _days = v),
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: S.t('interests'),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final (key, icon) in _categories)
                  CategoryCard(
                    label: S.t(key),
                    icon: icon,
                    selected: _cats.contains(key),
                    onTap: () => setState(() {
                      if (_cats.contains(key)) {
                        _cats.remove(key);
                      } else {
                        _cats.add(key);
                      }
                    }),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: kRed,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: const StadiumBorder(),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ItineraryScreen(
                    preferences: TripPreferences(
                      dailyBudget: _budget.round(),
                      days: _days.round(),
                      categories: Set<String>.from(_cats),
                    ),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.auto_awesome),
            label: Text(
              S.t('generate'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final String? value;
  final Widget child;

  const _SectionCard({required this.title, this.value, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              if (value != null)
                Text(
                  value!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kRed,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}