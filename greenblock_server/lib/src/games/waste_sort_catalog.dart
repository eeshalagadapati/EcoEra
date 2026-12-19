import '../generated/protocol.dart';

/// Points awarded for each correctly sorted waste item (no deductions).
const int kWasteSortPointsPerCorrect = 10;

/// Stable game key stored on [WasteSortSession.gameKey].
const String kSortItRightGameKey = 'sort_it_right';

/// Explicit participation classification separating games from verified impact.
const String kEducationalGameParticipationType = 'educational_game';

/// Curated, easy-to-extend list of waste items and authoritative answers.
final List<WasteSortItem> kWasteSortCatalog = [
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

/// Fast lookup map keyed by [WasteSortItem.itemKey].
final Map<String, WasteSortItem> kWasteSortCatalogByKey = {
  for (final item in kWasteSortCatalog) item.itemKey: item,
};
