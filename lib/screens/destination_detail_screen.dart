import 'package:flutter/material.dart';
import '../data/destinations_data.dart';
import '../l10n/app_strings.dart';
import '../models/destination.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'preferences_screen.dart';
import 'package:url_launcher/url_launcher.dart';
/// Ouvre l'écran de détails d'une destination
void openDestination(BuildContext context, Destination d) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => DestinationDetailScreen(destination: d)),
  );
}
/// Ouvre Google Maps sur la destination
Future<void> _openMap(BuildContext context, Destination d) async {
  final query = Uri.encodeComponent('${d.getName('fr')}, Maroc');
  final uri =
      Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');
  final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.t('map_error'))),
    );
  }
}
class DestinationDetailScreen extends StatelessWidget {
  final Destination destination;
  const DestinationDetailScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  IconData _categoryIcon(String c) {
    switch (c) {
      case 'nature':
        return Icons.park;
      case 'culture':
        return Icons.mosque;
      case 'beach':
        return Icons.beach_access;
      default:
        return Icons.terrain;
    }
  }

  Widget _content(BuildContext context) {
    final d = destination;
    final lang = appLang.value;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E8),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: kRed,
            foregroundColor: Colors.white,
            actions: [
              const LanguageButton(color: Colors.white),
              _FavAction(id: d.id),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                d.getName(lang),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    d.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey[400],
                      child: const Icon(Icons.image_not_supported, size: 64),
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black26, Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _InfoChip(
                        icon: _categoryIcon(d.category),
                        text: S.t(d.category),
                      ),
                      _InfoChip(
                        icon: Icons.payments_outlined,
                        text: '${S.t('budget_day')}: ${d.dailyBudget} MAD',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    d.getDescription(lang),
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    S.t('activities'),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B0A0D),
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final a in d.getActivities(lang)) _ActivityTile(text: a),
                                    const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kRed,
                        side: const BorderSide(color: kRed, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () => _openMap(context, d),
                      icon: const Icon(Icons.place),
                      label: Text(
                        S.t('see_map'),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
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
                            builder: (_) => const PreferencesScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.map),
                      label: Text(
                        S.t('plan_trip'),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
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

class _FavAction extends StatelessWidget {
  final String id;
  const _FavAction({required this.id});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<String>>(
      valueListenable: favoriteIds,
      builder: (context, favs, _) {
        final isFav = favs.contains(id);
        return IconButton(
          icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
          onPressed: () {
            final next = Set<String>.from(favs);
            if (isFav) {
              next.remove(id);
            } else {
              next.add(id);
            }
            favoriteIds.value = next;
          },
        );
      },
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kGold),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: kRed),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final String text;
  const _ActivityTile({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: kGreen),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}