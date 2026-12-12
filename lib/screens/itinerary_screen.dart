import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../models/trip.dart';
import '../services/recommender.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'destination_detail_screen.dart';

class ItineraryScreen extends StatelessWidget {
  final TripPreferences preferences;
  const ItineraryScreen({super.key, required this.preferences});

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    final plan = recommendItinerary(preferences);
    final total =
        plan.fold<int>(0, (sum, e) => sum + e.destination.dailyBudget);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E8),
      appBar: AppBar(
        title: Text(S.t('itinerary')),
        backgroundColor: kRed,
        foregroundColor: Colors.white,
        actions: const [LanguageButton(color: kGold)],
      ),
      body: plan.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.search_off, size: 72, color: kRed),
                    const SizedBox(height: 16),
                    Text(
                      S.t('no_match'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _summary(total),
                const SizedBox(height: 16),
                for (final item in plan) _dayCard(context, item),
              ],
            ),
    );
  }

  Widget _summary(int total) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFF8E1B21), Color(0xFF3B0A0D)],
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.account_balance_wallet, color: kGold, size: 36),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.t('total_budget'),
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 4),
                Text(
                  '$total MAD · ${preferences.days} ${S.t('days')}',
                  style: const TextStyle(
                    color: kGold,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dayCard(BuildContext context, ItineraryDay item) {
    final d = item.destination;
    final lang = appLang.value;
    final acts = d.getActivities(lang);
    final activity = acts[item.activityIndex % acts.length];

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => openDestination(context, d),
        child: Row(
          children: [
            Image.asset(
              d.image,
              width: 100,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 100,
                height: 120,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${S.t('day')} ${item.day}',
                      style: const TextStyle(
                          color: kRed, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      d.getName(lang),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle,
                            size: 16, color: kGreen),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            activity,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${d.dailyBudget} MAD',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}