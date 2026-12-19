// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../../theme/greenblock_theme.dart';

/// Points awarded locally for immediate feedback (server recomputes authoritatively).
const int kLocalPointsPerCorrect = 10;

/// Offline fallback catalog matching the server's curated Sort It Right items.
List<WasteSortItem> fallbackWasteSortItems() => [
  WasteSortItem(
    itemKey: 'plastic-bottle',
    name: 'Plastic Water Bottle',
    iconKey: 'bottle',
    correctBin: WasteBinType.recyclable,
    explanation:
        'Clean, empty plastic bottles can be melted down and recycled into new containers or fibers.',
  ),
  WasteSortItem(
    itemKey: 'banana-peel',
    name: 'Banana Peel',
    iconKey: 'fruit',
    correctBin: WasteBinType.organic,
    explanation:
        'Fruit peels break down naturally in compost and turn into nutrient-rich soil.',
  ),
  WasteSortItem(
    itemKey: 'greasy-pizza-box',
    name: 'Greasy Pizza Box',
    iconKey: 'pizza',
    correctBin: WasteBinType.generalWaste,
    explanation:
        'Heavy oil and food grease contaminate paper fibers, so greasy cardboard goes in general waste.',
  ),
  WasteSortItem(
    itemKey: 'aluminum-can',
    name: 'Clean Aluminum Can',
    iconKey: 'can',
    correctBin: WasteBinType.recyclable,
    explanation:
        'Aluminum can be recycled over and over again using much less energy than making new metal.',
  ),
  WasteSortItem(
    itemKey: 'coffee-grounds',
    name: 'Coffee Grounds',
    iconKey: 'coffee',
    correctBin: WasteBinType.organic,
    explanation:
        'Used coffee grounds are rich in nitrogen and make great compost for plants.',
  ),
  WasteSortItem(
    itemKey: 'chip-packet',
    name: 'Foil Chip Packet',
    iconKey: 'packet',
    correctBin: WasteBinType.generalWaste,
    explanation:
        'Mixed plastic-and-foil snack wrappers cannot be separated in standard recycling streams.',
  ),
  WasteSortItem(
    itemKey: 'cardboard-box',
    name: 'Flattened Cardboard Box',
    iconKey: 'box',
    correctBin: WasteBinType.recyclable,
    explanation:
        'Clean, dry cardboard is easily pulped and recycled into new shipping boxes and paper.',
  ),
  WasteSortItem(
    itemKey: 'egg-shells',
    name: 'Crushed Egg Shells',
    iconKey: 'egg',
    correctBin: WasteBinType.organic,
    explanation:
        'Egg shells add calcium to compost and break down faster when lightly crushed.',
  ),
  WasteSortItem(
    itemKey: 'broken-ceramic',
    name: 'Broken Ceramic Mug',
    iconKey: 'mug',
    correctBin: WasteBinType.generalWaste,
    explanation:
        'Ceramics melt at different temperatures than glass and can ruin a recycling batch.',
  ),
];

/// Display metadata for each waste bin.
class WasteBinMeta {
  const WasteBinMeta({
    required this.type,
    required this.label,
    required this.shortHint,
    required this.icon,
    required this.color,
  });

  final WasteBinType type;
  final String label;
  final String shortHint;
  final IconData icon;
  final Color color;
}

const List<WasteBinMeta> kWasteBins = [
  WasteBinMeta(
    type: WasteBinType.recyclable,
    label: 'Recyclable',
    shortHint: 'Clean plastic, metal, paper',
    icon: Icons.recycling_rounded,
    color: Color(0xFF0277BD),
  ),
  WasteBinMeta(
    type: WasteBinType.organic,
    label: 'Organic',
    shortHint: 'Food scraps, compost',
    icon: Icons.compost_rounded,
    color: GreenblockTheme.forest,
  ),
  WasteBinMeta(
    type: WasteBinType.generalWaste,
    label: 'General waste',
    shortHint: 'Greasy or mixed items',
    icon: Icons.delete_outline_rounded,
    color: Color(0xFF5D6B66),
  ),
];

WasteBinMeta binMetaFor(WasteBinType type) {
  return kWasteBins.firstWhere((bin) => bin.type == type);
}

IconData wasteItemIconFor(String iconKey) {
  return switch (iconKey) {
    'bottle' => Icons.local_drink_rounded,
    'fruit' => Icons.eco_rounded,
    'pizza' => Icons.local_pizza_rounded,
    'can' => Icons.takeout_dining_rounded,
    'coffee' => Icons.coffee_rounded,
    'packet' => Icons.fastfood_rounded,
    'box' => Icons.inventory_2_rounded,
    'egg' => Icons.egg_rounded,
    'mug' => Icons.coffee_maker_outlined,
    _ => Icons.category_rounded,
  };
}

String encouragingMessageFor(int correctCount, int totalQuestions) {
  if (totalQuestions <= 0) {
    return 'Thanks for practicing with EcoEra!';
  }
  final ratio = correctCount / totalQuestions;
  if (ratio == 1.0) {
    return 'Perfect round! You know every bin like a pro.';
  }
  if (ratio >= 0.75) {
    return 'Great sorting! You are building sharp recycling habits.';
  }
  if (ratio >= 0.45) {
    return 'Nice practice round! Every sort helps you remember faster.';
  }
  return 'Great first step! Try another round to master tricky items.';
}
