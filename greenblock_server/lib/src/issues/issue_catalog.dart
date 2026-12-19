import '../generated/protocol.dart';

/// Canonical catalog of selectable environmental issue categories.
final List<IssueCategoryInfo> kIssueCategories = [
  IssueCategoryInfo(
    category: IssueCategory.overflowingGarbageBins,
    label: 'Overflowing Garbage Bins',
    description:
        'Public bins spilling over, attracting pests, or blocking walkways.',
    suggestedPriority: IssuePriority.medium,
    defaultSlaHours: 24,
    iconKey: 'delete_sweep',
  ),
  IssueCategoryInfo(
    category: IssueCategory.illegalGarbageDumping,
    label: 'Illegal Garbage Dumping',
    description:
        'Unauthorized waste piles dumped on vacant plots, roadsides, or water edges.',
    suggestedPriority: IssuePriority.high,
    defaultSlaHours: 24,
    iconKey: 'report_problem',
  ),
  IssueCategoryInfo(
    category: IssueCategory.missedGarbageCollection,
    label: 'Missed Garbage Collection',
    description: 'Scheduled door-to-door or street waste pickup was skipped.',
    suggestedPriority: IssuePriority.medium,
    defaultSlaHours: 24,
    iconKey: 'local_shipping',
  ),
  IssueCategoryInfo(
    category: IssueCategory.roadsideLittering,
    label: 'Roadside Littering',
    description:
        'Scattered litter along streets, markets, parks, or transit stops.',
    suggestedPriority: IssuePriority.low,
    defaultSlaHours: 48,
    iconKey: 'cleaning_services',
  ),
  IssueCategoryInfo(
    category: IssueCategory.drainageAndWastewater,
    label: 'Drainage and Wastewater',
    description:
        'Blocked storm drains, overflowing sewage, or stagnant polluted water.',
    suggestedPriority: IssuePriority.high,
    defaultSlaHours: 18,
    iconKey: 'water_damage',
  ),
  IssueCategoryInfo(
    category: IssueCategory.plasticWasteAccumulation,
    label: 'Plastic Waste Accumulation',
    description:
        'Concentrated single-use plastic buildup threatening drains or soil.',
    suggestedPriority: IssuePriority.medium,
    defaultSlaHours: 48,
    iconKey: 'recycling',
  ),
  IssueCategoryInfo(
    category: IssueCategory.constructionWaste,
    label: 'Construction Waste',
    description:
        'Unattended rubble, cement bags, or demolition debris in public areas.',
    suggestedPriority: IssuePriority.medium,
    defaultSlaHours: 72,
    iconKey: 'construction',
  ),
  IssueCategoryInfo(
    category: IssueCategory.publicSanitation,
    label: 'Public Sanitation',
    description:
        'Unhygienic public toilets, open defecation spots, or bio-hazard waste.',
    suggestedPriority: IssuePriority.high,
    defaultSlaHours: 12,
    iconKey: 'sanitizer',
  ),
  IssueCategoryInfo(
    category: IssueCategory.otherEnvironmentalIssues,
    label: 'Other Environmental Issues',
    description:
        'Open waste burning, chemical odor, tree damage, or other local hazards.',
    suggestedPriority: IssuePriority.medium,
    defaultSlaHours: 48,
    iconKey: 'eco',
  ),
];

/// Returns catalog metadata for [category].
IssueCategoryInfo categoryInfoFor(IssueCategory category) {
  return kIssueCategories.firstWhere((item) => item.category == category);
}
