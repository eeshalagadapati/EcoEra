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
import '../issues/issue_category.dart' as _ikrlj2pm;
import '../issues/issue_priority.dart' as _i19wmwkf;

/// Metadata for a selectable environmental issue category.
abstract class IssueCategoryInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IssueCategoryInfo._({
    required this.category,
    required this.label,
    required this.description,
    required this.suggestedPriority,
    required this.defaultSlaHours,
    required this.iconKey,
  });

  factory IssueCategoryInfo({
    required _ikrlj2pm.IssueCategory category,
    required String label,
    required String description,
    required _i19wmwkf.IssuePriority suggestedPriority,
    required int defaultSlaHours,
    required String iconKey,
  }) = _IssueCategoryInfoImpl;

  factory IssueCategoryInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssueCategoryInfo(
      category: _ikrlj2pm.IssueCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      label: jsonSerialization['label'] as String,
      description: jsonSerialization['description'] as String,
      suggestedPriority: _i19wmwkf.IssuePriority.fromJson(
        (jsonSerialization['suggestedPriority'] as String),
      ),
      defaultSlaHours: jsonSerialization['defaultSlaHours'] as int,
      iconKey: jsonSerialization['iconKey'] as String,
    );
  }

  _ikrlj2pm.IssueCategory category;

  String label;

  String description;

  _i19wmwkf.IssuePriority suggestedPriority;

  int defaultSlaHours;

  String iconKey;

  /// Returns a shallow copy of this [IssueCategoryInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IssueCategoryInfo copyWith({
    _ikrlj2pm.IssueCategory? category,
    String? label,
    String? description,
    _i19wmwkf.IssuePriority? suggestedPriority,
    int? defaultSlaHours,
    String? iconKey,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssueCategoryInfo',
      'category': category.toJson(),
      'label': label,
      'description': description,
      'suggestedPriority': suggestedPriority.toJson(),
      'defaultSlaHours': defaultSlaHours,
      'iconKey': iconKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssueCategoryInfo',
      'category': category.toJson(),
      'label': label,
      'description': description,
      'suggestedPriority': suggestedPriority.toJson(),
      'defaultSlaHours': defaultSlaHours,
      'iconKey': iconKey,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _IssueCategoryInfoImpl extends IssueCategoryInfo {
  _IssueCategoryInfoImpl({
    required _ikrlj2pm.IssueCategory category,
    required String label,
    required String description,
    required _i19wmwkf.IssuePriority suggestedPriority,
    required int defaultSlaHours,
    required String iconKey,
  }) : super._(
         category: category,
         label: label,
         description: description,
         suggestedPriority: suggestedPriority,
         defaultSlaHours: defaultSlaHours,
         iconKey: iconKey,
       );

  /// Returns a shallow copy of this [IssueCategoryInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IssueCategoryInfo copyWith({
    _ikrlj2pm.IssueCategory? category,
    String? label,
    String? description,
    _i19wmwkf.IssuePriority? suggestedPriority,
    int? defaultSlaHours,
    String? iconKey,
  }) {
    return IssueCategoryInfo(
      category: category ?? this.category,
      label: label ?? this.label,
      description: description ?? this.description,
      suggestedPriority: suggestedPriority ?? this.suggestedPriority,
      defaultSlaHours: defaultSlaHours ?? this.defaultSlaHours,
      iconKey: iconKey ?? this.iconKey,
    );
  }
}
