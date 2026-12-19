/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Supported environmental issue categories for reporting.
enum IssueCategory implements _isc.SerializableModel {
  overflowingGarbageBins,
  illegalGarbageDumping,
  missedGarbageCollection,
  roadsideLittering,
  drainageAndWastewater,
  plasticWasteAccumulation,
  constructionWaste,
  publicSanitation,
  otherEnvironmentalIssues;

  static IssueCategory fromJson(String name) {
    switch (name) {
      case 'overflowingGarbageBins':
        return IssueCategory.overflowingGarbageBins;
      case 'illegalGarbageDumping':
        return IssueCategory.illegalGarbageDumping;
      case 'missedGarbageCollection':
        return IssueCategory.missedGarbageCollection;
      case 'roadsideLittering':
        return IssueCategory.roadsideLittering;
      case 'drainageAndWastewater':
        return IssueCategory.drainageAndWastewater;
      case 'plasticWasteAccumulation':
        return IssueCategory.plasticWasteAccumulation;
      case 'constructionWaste':
        return IssueCategory.constructionWaste;
      case 'publicSanitation':
        return IssueCategory.publicSanitation;
      case 'otherEnvironmentalIssues':
        return IssueCategory.otherEnvironmentalIssues;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "IssueCategory"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
