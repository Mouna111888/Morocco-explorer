import 'package:flutter/foundation.dart';
import '../models/destination.dart';

const List<Destination> destinations = [
  // ---------- LES 6 EXISTANTES ----------
  Destination(
    id: 'chefchaouen',
    name: {'fr': 'Chefchaouen', 'en': 'Chefchaouen', 'ar': 'شفشاون'},
    description: {
      'fr': "La célèbre ville bleue nichée dans les montagnes du Rif.",
      'en': "The famous blue city nestled in the Rif mountains.",
      'ar': "المدينة الزرقاء الشهيرة في جبال الريف.",
    },
    activities: {
      'fr': [
        "Se perdre dans les ruelles bleues de la médina",
        "Randonnée aux cascades d'Akchour",
        "Balade jusqu'au Pont de Dieu",
      ],
      'en': [
        "Wander the blue alleys of the medina",
        "Hike to the Akchour waterfalls",
        "Walk to the God's Bridge",
      ],
      'ar': [
        "التجول في أزقة المدينة القديمة الزرقاء",
        "رحلة مشي إلى شلالات أقشور",
        "زيارة جسر الله",
      ],
    },
    category: 'culture',
    dailyBudget: 500,
    image: 'assets/images/chefchaouen.jpg',
    popular: true,
  ),
  Destination(
    id: 'marrakech',
    name: {'fr': 'Marrakech', 'en': 'Marrakech', 'ar': 'مراكش'},
    description: {
      'fr': "La ville rouge : médina, souks et place Jemaa el-Fna.",
      'en': "The red city: medina, souks and Jemaa el-Fna square.",
      'ar': "المدينة الحمراء: المدينة القديمة والأسواق وساحة جامع الفنا.",
    },
    activities: {
      'fr': [
        "Ambiance du soir sur la place Jemaa el-Fna",
        "Visiter le jardin Majorelle",
        "Marchander dans les souks",
      ],
      'en': [
        "Evening atmosphere at Jemaa el-Fna square",
        "Visit the Majorelle Garden",
        "Bargain in the souks",
      ],
      'ar': [
        "أجواء المساء في ساحة جامع الفنا",
        "زيارة حديقة ماجوريل",
        "التسوق والمساومة في الأسواق",
      ],
    },
    category: 'culture',
    dailyBudget: 700,
    image: 'assets/images/marrakech.jpg',
    popular: true,
  ),
  Destination(
    id: 'essaouira',
    name: {'fr': 'Essaouira', 'en': 'Essaouira', 'ar': 'الصويرة'},
    description: {
      'fr': "Cité ventée de l'Atlantique, remparts, plage et poissons grillés.",
      'en': "Windy Atlantic town with ramparts, beach and grilled fish.",
      'ar': "مدينة الرياح على المحيط الأطلسي، أسوار وشاطئ وسمك مشوي.",
    },
    activities: {
      'fr': [
        "Kitesurf et planche à voile sur la plage",
        "Promenade sur les remparts (Skala)",
        "Poisson grillé au port",
      ],
      'en': [
        "Kitesurfing and windsurfing on the beach",
        "Walk on the ramparts (Skala)",
        "Grilled fish at the port",
      ],
      'ar': [
        "ركوب الأمواج بالطائرة الورقية على الشاطئ",
        "التنزه فوق الأسوار (السقالة)",
        "تناول السمك المشوي في الميناء",
      ],
    },
    category: 'beach',
    dailyBudget: 450,
    image: 'assets/images/essaouira.jpg',
    popular: true,
  ),
  Destination(
    id: 'merzouga',
    name: {'fr': 'Merzouga', 'en': 'Merzouga', 'ar': 'مرزوكة'},
    description: {
      'fr': "Dunes d'Erg Chebbi, nuit sous les étoiles et balade en dromadaire.",
      'en': "Erg Chebbi dunes, a night under the stars and camel rides.",
      'ar': "كثبان عرق الشبي، ليلة تحت النجوم وجولة على الجمال.",
    },
    activities: {
      'fr': [
        "Balade en dromadaire dans les dunes",
        "Nuit sous tente dans le désert",
        "Sandboard et quad sur l'Erg Chebbi",
      ],
      'en': [
        "Camel ride through the dunes",
        "Night in a desert camp",
        "Sandboarding and quad on Erg Chebbi",
      ],
      'ar': [
        "جولة على الجمال وسط الكثبان",
        "المبيت في مخيم الصحراء",
        "التزلج على الرمال وقيادة الدراجات الرباعية",
      ],
    },
    category: 'adventure',
    dailyBudget: 600,
    image: 'assets/images/merzouga.jpg',
    popular: true,
  ),
  Destination(
    id: 'ouzoud',
    name: {
      'fr': "Cascades d'Ouzoud",
      'en': 'Ouzoud Waterfalls',
      'ar': 'شلالات أوزود',
    },
    description: {
      'fr': "Les plus belles chutes d'eau du Maroc, au cœur du Moyen Atlas.",
      'en': "Morocco's most beautiful waterfalls in the heart of the Middle Atlas.",
      'ar': "أجمل شلالات المغرب في قلب الأطلس المتوسط.",
    },
    activities: {
      'fr': [
        "Randonnée jusqu'au pied des chutes",
        "Balade en barque sous les cascades",
        "Observer les singes magots",
      ],
      'en': [
        "Hike down to the foot of the falls",
        "Boat ride beneath the waterfalls",
        "Spot the Barbary macaques",
      ],
      'ar': [
        "المشي نحو أسفل الشلالات",
        "ركوب القارب تحت الشلالات",
        "مشاهدة قرود الماغو",
      ],
    },
    category: 'nature',
    dailyBudget: 400,
    image: 'assets/images/ouzoud.jpg',
  ),
  Destination(
    id: 'agadir',
    name: {'fr': 'Agadir', 'en': 'Agadir', 'ar': 'أكادير'},
    description: {
      'fr': "Grande baie, plage ensoleillée toute l'année.",
      'en': "Wide bay and sunny beach all year round.",
      'ar': "خليج واسع وشاطئ مشمس طوال السنة.",
    },
    activities: {
      'fr': [
        "Bain et farniente sur la grande baie",
        "Visiter la Kasbah d'Agadir Oufella",
        "Shopping au souk El Had",
      ],
      'en': [
        "Swim and relax on the big bay",
        "Visit the Agadir Oufella Kasbah",
        "Shopping at Souk El Had",
      ],
      'ar': [
        "السباحة والاسترخاء على الخليج الكبير",
        "زيارة قصبة أكادير أوفلا",
        "التسوق في سوق الأحد",
      ],
    },
    category: 'beach',
    dailyBudget: 650,
    image: 'assets/images/agadir.jpg',
  ),

  // ---------- LES 10 NOUVELLES ----------
  Destination(
    id: 'fes',
    name: {'fr': 'Fès', 'en': 'Fez', 'ar': 'فاس'},
    description: {
      'fr': "Capitale spirituelle : la plus grande médina piétonne du monde.",
      'en': "The spiritual capital: the world's largest car-free medina.",
      'ar': "العاصمة الروحية: أكبر مدينة قديمة خالية من السيارات في العالم.",
    },
    activities: {
      'fr': [
        "Visiter les tanneries Chouara",
        "Se perdre dans la médina de Fès el-Bali",
        "Découvrir la médersa Bou Inania",
      ],
      'en': [
        "Visit the Chouara tanneries",
        "Get lost in the Fes el-Bali medina",
        "Discover the Bou Inania Madrasa",
      ],
      'ar': [
        "زيارة دباغة الشوارة",
        "التجول في فاس البالي",
        "اكتشاف المدرسة البوعنانية",
      ],
    },
    category: 'culture',
    dailyBudget: 550,
    image: 'assets/images/fes.jpg',
    popular: true,
  ),
  Destination(
    id: 'rabat',
    name: {'fr': 'Rabat', 'en': 'Rabat', 'ar': 'الرباط'},
    description: {
      'fr': "Capitale du Maroc, élégante et paisible au bord de l'océan.",
      'en': "Morocco's elegant, peaceful capital by the ocean.",
      'ar': "عاصمة المغرب الأنيقة والهادئة على ضفاف المحيط.",
    },
    activities: {
      'fr': [
        "Kasbah des Oudayas et jardin andalou",
        "Tour Hassan et mausolée Mohammed V",
        "Site romain du Chellah",
      ],
      'en': [
        "Kasbah of the Udayas and Andalusian garden",
        "Hassan Tower and Mohammed V Mausoleum",
        "The Roman site of Chellah",
      ],
      'ar': [
        "قصبة الأوداية والحديقة الأندلسية",
        "صومعة حسان وضريح محمد الخامس",
        "موقع شالة الروماني",
      ],
    },
    category: 'culture',
    dailyBudget: 600,
    image: 'assets/images/rabat.jpg',
  ),
  Destination(
    id: 'casablanca',
    name: {'fr': 'Casablanca', 'en': 'Casablanca', 'ar': 'الدار البيضاء'},
    description: {
      'fr': "Métropole moderne, célèbre pour la mosquée Hassan II.",
      'en': "A modern metropolis famous for the Hassan II Mosque.",
      'ar': "مدينة عصرية مشهورة بمسجد الحسن الثاني.",
    },
    activities: {
      'fr': [
        "Visiter la mosquée Hassan II",
        "Balade sur la Corniche d'Aïn Diab",
        "Architecture Art déco du centre-ville",
      ],
      'en': [
        "Visit the Hassan II Mosque",
        "Stroll along the Ain Diab Corniche",
        "Art Deco architecture downtown",
      ],
      'ar': [
        "زيارة مسجد الحسن الثاني",
        "التنزه على كورنيش عين الذئاب",
        "اكتشاف العمارة الآرت ديكو وسط المدينة",
      ],
    },
    category: 'culture',
    dailyBudget: 700,
    image: 'assets/images/casablanca.jpg',
  ),
  Destination(
    id: 'tanger',
    name: {'fr': 'Tanger', 'en': 'Tangier', 'ar': 'طنجة'},
    description: {
      'fr': "Porte de l'Afrique, là où l'Atlantique rencontre la Méditerranée.",
      'en': "Gateway to Africa, where the Atlantic meets the Mediterranean.",
      'ar': "بوابة أفريقيا حيث يلتقي الأطلسي بالمتوسط.",
    },
    activities: {
      'fr': [
        "Cap Spartel et Grottes d'Hercule",
        "Kasbah et médina de Tanger",
        "Thé au Café Hafa face au détroit",
      ],
      'en': [
        "Cape Spartel and the Caves of Hercules",
        "Tangier Kasbah and medina",
        "Tea at Café Hafa overlooking the strait",
      ],
      'ar': [
        "رأس سبارتيل ومغارة هرقل",
        "قصبة ومدينة طنجة القديمة",
        "شرب الشاي في مقهى الحافة المطل على المضيق",
      ],
    },
    category: 'culture',
    dailyBudget: 600,
    image: 'assets/images/tanger.jpg',
  ),
  Destination(
    id: 'ouarzazate',
    name: {'fr': 'Ouarzazate', 'en': 'Ouarzazate', 'ar': 'ورزازات'},
    description: {
      'fr': "Porte du désert et capitale du cinéma, entourée de kasbahs.",
      'en': "Gateway to the desert and film capital, surrounded by kasbahs.",
      'ar': "بوابة الصحراء وعاصمة السينما، تحيط بها القصبات.",
    },
    activities: {
      'fr': [
        "Visiter le ksar d'Aït Ben Haddou",
        "Découvrir les studios Atlas",
        "Excursion aux gorges du Dadès",
      ],
      'en': [
        "Visit the ksar of Ait Ben Haddou",
        "Tour the Atlas Film Studios",
        "Day trip to the Dades Gorges",
      ],
      'ar': [
        "زيارة قصر آيت بن حدو",
        "اكتشاف استوديوهات أطلس السينمائية",
        "رحلة إلى مضايق دادس",
      ],
    },
    category: 'adventure',
    dailyBudget: 500,
    image: 'assets/images/ouarzazate.jpg',
  ),
  Destination(
    id: 'imlil',
    name: {'fr': 'Imlil (Toubkal)', 'en': 'Imlil (Toubkal)', 'ar': 'إمليل (توبقال)'},
    description: {
      'fr': "Village de montagne au pied du Toubkal, le plus haut sommet d'Afrique du Nord.",
      'en': "Mountain village at the foot of Toubkal, North Africa's highest peak.",
      'ar': "قرية جبلية عند سفح توبقال، أعلى قمة في شمال أفريقيا.",
    },
    activities: {
      'fr': [
        "Randonnée vers le Toubkal (4167 m)",
        "Balade en mule dans les villages berbères",
        "Nuit en gîte de montagne",
      ],
      'en': [
        "Trek to Toubkal (4,167 m)",
        "Mule ride through Berber villages",
        "A night in a mountain lodge",
      ],
      'ar': [
        "رحلة تسلق نحو توبقال (4167 م)",
        "جولة على البغال بين القرى الأمازيغية",
        "المبيت في نزل جبلي",
      ],
    },
    category: 'nature',
    dailyBudget: 400,
    image: 'assets/images/imlil.jpg',
  ),
  Destination(
    id: 'ifrane',
    name: {'fr': 'Ifrane', 'en': 'Ifrane', 'ar': 'إفران'},
    description: {
      'fr': "La « Suisse du Maroc » : forêts de cèdres, lacs et neige en hiver.",
      'en': "The “Switzerland of Morocco”: cedar forests, lakes and winter snow.",
      'ar': "«سويسرا المغرب»: غابات الأرز والبحيرات والثلوج شتاءً.",
    },
    activities: {
      'fr': [
        "Forêt de cèdres et singes magots d'Azrou",
        "Ski à Michlifen en hiver",
        "Balade au lac Dayet Aoua",
      ],
      'en': [
        "Cedar forest and Barbary macaques near Azrou",
        "Skiing at Michlifen in winter",
        "A walk around Lake Dayet Aoua",
      ],
      'ar': [
        "غابة الأرز وقرود الماغو قرب أزرو",
        "التزلج في ميشليفن شتاءً",
        "التنزه حول بحيرة ضاية عوا",
      ],
    },
    category: 'nature',
    dailyBudget: 450,
    image: 'assets/images/ifrane.jpg',
  ),
  Destination(
    id: 'dakhla',
    name: {'fr': 'Dakhla', 'en': 'Dakhla', 'ar': 'الداخلة'},
    description: {
      'fr': "Lagune turquoise entre désert et océan, paradis du kitesurf.",
      'en': "A turquoise lagoon between desert and ocean, a kitesurfing paradise.",
      'ar': "بحيرة فيروزية بين الصحراء والمحيط، جنة رياضة الكايت سيرف.",
    },
    activities: {
      'fr': [
        "Kitesurf dans la lagune",
        "Excursion à la Dune Blanche",
        "Dégustation d'huîtres de Dakhla",
      ],
      'en': [
        "Kitesurfing in the lagoon",
        "Trip to the White Dune",
        "Taste Dakhla oysters",
      ],
      'ar': [
        "الكايت سيرف في البحيرة",
        "رحلة إلى الكثيب الأبيض",
        "تذوق محار الداخلة",
      ],
    },
    category: 'beach',
    dailyBudget: 800,
    image: 'assets/images/dakhla.jpg',
    popular: true,
  ),
  Destination(
    id: 'taghazout',
    name: {'fr': 'Taghazout', 'en': 'Taghazout', 'ar': 'تغازوت'},
    description: {
      'fr': "Village de pêcheurs devenu capitale du surf au Maroc.",
      'en': "A fishing village turned Morocco's surf capital.",
      'ar': "قرية صيادين أصبحت عاصمة ركوب الأمواج في المغرب.",
    },
    activities: {
      'fr': [
        "Cours de surf pour débutants",
        "Surf à Anchor Point",
        "Yoga face à l'océan",
      ],
      'en': [
        "Surf lessons for beginners",
        "Surfing at Anchor Point",
        "Yoga facing the ocean",
      ],
      'ar': [
        "دروس ركوب الأمواج للمبتدئين",
        "ركوب الأمواج في أنكور بوينت",
        "اليوغا أمام المحيط",
      ],
    },
    category: 'beach',
    dailyBudget: 500,
    image: 'assets/images/taghazout.jpg',
  ),
  Destination(
    id: 'saidia',
    name: {'fr': 'Saïdia', 'en': 'Saidia', 'ar': 'السعيدية'},
    description: {
      'fr': "La « Perle bleue » de la Méditerranée, longue plage de sable fin.",
      'en': "The “Blue Pearl” of the Mediterranean with a long fine-sand beach.",
      'ar': "«اللؤلؤة الزرقاء» للمتوسط بشاطئ رملي طويل وناعم.",
    },
    activities: {
      'fr': [
        "Baignade sur la plage de sable fin",
        "Sports nautiques (jet-ski, voile)",
        "Visiter l'embouchure de la Moulouya",
      ],
      'en': [
        "Swim on the fine-sand beach",
        "Water sports (jet ski, sailing)",
        "Visit the Moulouya river mouth",
      ],
      'ar': [
        "السباحة على الشاطئ الرملي الناعم",
        "الرياضات المائية (الجيت سكي والإبحار)",
        "زيارة مصب نهر ملوية",
      ],
    },
    category: 'beach',
    dailyBudget: 550,
    image: 'assets/images/saidia.jpg',
  ),
];

/// Ids des destinations favorites (partagé dans toute l'app)
final ValueNotifier<Set<String>> favoriteIds = ValueNotifier<Set<String>>({});

bool isFavoriteDestination(String id) => favoriteIds.value.contains(id);

void toggleFavoriteDestination(String id) {
  final updated = Set<String>.from(favoriteIds.value);
  if (!updated.add(id)) {
    updated.remove(id);
  }
  favoriteIds.value = updated;
}