import 'package:flutter/material.dart';

/// Langue courante : 'fr', 'en' ou 'ar'
final ValueNotifier<String> appLang = ValueNotifier<String>('fr');

class S {
  static const Map<String, Map<String, String>> _t = {
    'fr': {
      'app_name': 'Morocco Explorer',
      'welcome': 'Découvrez les merveilles du Maroc',
      'start': 'Commencer',
      'no_results': 'Aucune destination trouvée',
      'search_hint': 'Rechercher une destination...',
      'categories': 'Catégories',
      'nature': 'Nature',
      'culture': 'Culture',
      'beach': 'Plage',
      'adventure': 'Aventure',
      'popular': 'Destinations populaires',
      'dishes': 'Plats marocains',
      'favorites': 'Favoris',
      'details': 'Voir les détails',
      'budget_day': 'Budget / jour',
      'plan_trip': 'Planifier un voyage',
      'home': 'Accueil',
      'destinations': 'Destinations',
      'activities': 'Activités',
      'all': 'Tout',
'plan': 'Voyage',
'coming_soon': 'Bientôt disponible',
'no_favorites': "Aucun favori pour le moment. Appuyez sur ❤️ pour en ajouter.",
      'daily_budget': 'Budget par jour',
      'duration': 'Durée du voyage',
      'days': 'jours',
      'interests': "Vos centres d'intérêt",
      'generate': 'Générer mon itinéraire',
      'itinerary': 'Votre itinéraire',
      'day': 'Jour',
      'total_budget': 'Budget total estimé',
      'no_match': "Aucune destination ne correspond à votre budget. Augmentez-le ou changez vos intérêts.",
          'see_map': 'Voir sur la carte',
      'map_error': "Impossible d'ouvrir la carte",
    },
    'en': {
      'app_name': 'Morocco Explorer',
      'welcome': 'Discover the wonders of Morocco',
      'start': 'Get started',
      'no_results': 'No destination found',
      'search_hint': 'Search a destination...',
      'categories': 'Categories',
      'nature': 'Nature',
      'culture': 'Culture',
      'beach': 'Beach',
      'adventure': 'Adventure',
      'popular': 'Popular destinations',
      'dishes': 'Moroccan dishes',
      'favorites': 'Favorites',
      'details': 'See details',
      'budget_day': 'Budget / day',
      'plan_trip': 'Plan a trip',
      'home': 'Home',
      'destinations': 'Destinations',
      
      'activities': 'Activities',
      'all': 'All',
'plan': 'Trip',
'coming_soon': 'Coming soon',
'no_favorites': "No favorites yet. Tap ❤️ to add some.",
      'daily_budget': 'Budget par jour',
      'duration': 'Durée du voyage',
      'days': 'jours',
      'interests': "Vos centres d'intérêt",
      'generate': 'Générer mon itinéraire',
      'itinerary': 'Votre itinéraire',
      'day': 'Jour',
      'total_budget': 'Budget total estimé',
      'no_match': "Aucune destination ne correspond à votre budget. Augmentez-le ou changez vos intérêts.",
          'see_map': 'View on map',
      'map_error': 'Could not open the map',
    },
    'ar': {
      'app_name': 'مستكشف المغرب',
      'welcome': 'اكتشف عجائب المغرب',
      'start': 'ابدأ',
      'no_results': 'لم يتم العثور على وجهة',
      'search_hint': 'ابحث عن وجهة...',
      'categories': 'الفئات',
      'nature': 'طبيعة',
      'culture': 'ثقافة',
      'beach': 'شاطئ',
      'adventure': 'مغامرة',
      'popular': 'الوجهات الشائعة',
      'dishes': 'الأطباق المغربية',
      'favorites': 'المفضلة',
      'details': 'عرض التفاصيل',
      'budget_day': 'الميزانية / اليوم',
      'plan_trip': 'خطط لرحلتك',
      'home': 'الرئيسية',
      'destinations': 'الوجهات',
      'activities': 'الأنشطة',
      'all': 'الكل',
'plan': 'رحلة',
'coming_soon': 'قريباً',
'no_favorites': "لا توجد مفضلات حالياً. اضغط على ❤️ لإضافة بعضها.",
         'daily_budget': 'الميزانية اليومية',
      'duration': 'مدة الرحلة',
      'days': 'أيام',
      'interests': 'اهتماماتك',
      'generate': 'أنشئ برنامج رحلتي',
      'itinerary': 'برنامج رحلتك',
      'day': 'اليوم',
      'total_budget': 'الميزانية الإجمالية التقديرية',
      'no_match': "لا توجد وجهة تناسب ميزانيتك. ارفع الميزانية أو غيّر اهتماماتك.",
          'see_map': 'عرض على الخريطة',
      'map_error': 'تعذر فتح الخريطة',
    },
  };

  /// Retourne le texte dans la langue courante
  static String t(String key) =>
      _t[appLang.value]?[key] ?? _t['fr']![key] ?? key;
}
/// Reconstruit l'écran quand la langue change
class LangBuilder extends StatelessWidget {
  final Widget Function(BuildContext context) builder;
  const LangBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
builder: (context, _, _) => builder(context),    );
  }
}