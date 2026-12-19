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

/// Static catalog definition for an earnable sustainability badge.
abstract class BadgeDefinition
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BadgeDefinition._({
    this.id,
    required this.badgeKey,
    required this.name,
    required this.description,
    required this.criteriaType,
    required this.criteriaThreshold,
    this.criteriaMetadataJson,
    required this.iconKey,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BadgeDefinition({
    int? id,
    required String badgeKey,
    required String name,
    required String description,
    required String criteriaType,
    required int criteriaThreshold,
    String? criteriaMetadataJson,
    required String iconKey,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BadgeDefinitionImpl;

  factory BadgeDefinition.fromJson(Map<String, dynamic> jsonSerialization) {
    return BadgeDefinition(
      id: jsonSerialization['id'] as int?,
      badgeKey: jsonSerialization['badgeKey'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      criteriaType: jsonSerialization['criteriaType'] as String,
      criteriaThreshold: jsonSerialization['criteriaThreshold'] as int,
      criteriaMetadataJson:
          jsonSerialization['criteriaMetadataJson'] as String?,
      iconKey: jsonSerialization['iconKey'] as String,
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Stable unique key used by award logic and idempotent seeding.
  String badgeKey;

  /// Human-readable badge title.
  String name;

  /// Description explaining how to earn the badge.
  String description;

  /// Criteria rule family (e.g. verified_actions_count, streak_days, points_total, issues_resolved).
  String criteriaType;

  /// Numeric threshold required to earn the badge.
  int criteriaThreshold;

  /// Optional JSON metadata for additional rule parameters.
  String? criteriaMetadataJson;

  /// Semantic icon key mapped by the Flutter client.
  String iconKey;

  /// Whether this badge is currently earnable.
  bool isActive;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  /// Returns a shallow copy of this [BadgeDefinition]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BadgeDefinition copyWith({
    int? id,
    String? badgeKey,
    String? name,
    String? description,
    String? criteriaType,
    int? criteriaThreshold,
    String? criteriaMetadataJson,
    String? iconKey,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BadgeDefinition',
      if (id != null) 'id': id,
      'badgeKey': badgeKey,
      'name': name,
      'description': description,
      'criteriaType': criteriaType,
      'criteriaThreshold': criteriaThreshold,
      if (criteriaMetadataJson != null)
        'criteriaMetadataJson': criteriaMetadataJson,
      'iconKey': iconKey,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BadgeDefinition',
      if (id != null) 'id': id,
      'badgeKey': badgeKey,
      'name': name,
      'description': description,
      'criteriaType': criteriaType,
      'criteriaThreshold': criteriaThreshold,
      if (criteriaMetadataJson != null)
        'criteriaMetadataJson': criteriaMetadataJson,
      'iconKey': iconKey,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BadgeDefinitionImpl extends BadgeDefinition {
  _BadgeDefinitionImpl({
    int? id,
    required String badgeKey,
    required String name,
    required String description,
    required String criteriaType,
    required int criteriaThreshold,
    String? criteriaMetadataJson,
    required String iconKey,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         badgeKey: badgeKey,
         name: name,
         description: description,
         criteriaType: criteriaType,
         criteriaThreshold: criteriaThreshold,
         criteriaMetadataJson: criteriaMetadataJson,
         iconKey: iconKey,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [BadgeDefinition]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BadgeDefinition copyWith({
    Object? id = _Undefined,
    String? badgeKey,
    String? name,
    String? description,
    String? criteriaType,
    int? criteriaThreshold,
    Object? criteriaMetadataJson = _Undefined,
    String? iconKey,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BadgeDefinition(
      id: id is int? ? id : this.id,
      badgeKey: badgeKey ?? this.badgeKey,
      name: name ?? this.name,
      description: description ?? this.description,
      criteriaType: criteriaType ?? this.criteriaType,
      criteriaThreshold: criteriaThreshold ?? this.criteriaThreshold,
      criteriaMetadataJson: criteriaMetadataJson is String?
          ? criteriaMetadataJson
          : this.criteriaMetadataJson,
      iconKey: iconKey ?? this.iconKey,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
