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

/// A neighbourhood sustainability mission that players can complete for points.
abstract class Mission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Mission._({
    this.id,
    required this.slug,
    required this.title,
    required this.description,
    required this.category,
    required this.points,
    required this.iconKey,
    required this.co2SavedKg,
    required this.isActive,
  });

  factory Mission({
    int? id,
    required String slug,
    required String title,
    required String description,
    required String category,
    required int points,
    required String iconKey,
    required double co2SavedKg,
    required bool isActive,
  }) = _MissionImpl;

  factory Mission.fromJson(Map<String, dynamic> jsonSerialization) {
    return Mission(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      points: jsonSerialization['points'] as int,
      iconKey: jsonSerialization['iconKey'] as String,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Stable unique identifier used for idempotent seeding.
  String slug;

  /// Short action-oriented mission title.
  String title;

  /// Practical description of the sustainability action.
  String description;

  /// Category tag such as Waste, Energy, Transport, Water, or Community.
  String category;

  /// Points awarded by the backend when completed.
  int points;

  /// Semantic icon key mapped by the Flutter client.
  String iconKey;

  /// Estimated kilograms of CO2e saved per completion.
  double co2SavedKg;

  /// Whether this mission is currently available in the active list.
  bool isActive;

  /// Returns a shallow copy of this [Mission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Mission copyWith({
    int? id,
    String? slug,
    String? title,
    String? description,
    String? category,
    int? points,
    String? iconKey,
    double? co2SavedKg,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Mission',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'description': description,
      'category': category,
      'points': points,
      'iconKey': iconKey,
      'co2SavedKg': co2SavedKg,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Mission',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'description': description,
      'category': category,
      'points': points,
      'iconKey': iconKey,
      'co2SavedKg': co2SavedKg,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MissionImpl extends Mission {
  _MissionImpl({
    int? id,
    required String slug,
    required String title,
    required String description,
    required String category,
    required int points,
    required String iconKey,
    required double co2SavedKg,
    required bool isActive,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         description: description,
         category: category,
         points: points,
         iconKey: iconKey,
         co2SavedKg: co2SavedKg,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [Mission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Mission copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    String? description,
    String? category,
    int? points,
    String? iconKey,
    double? co2SavedKg,
    bool? isActive,
  }) {
    return Mission(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      points: points ?? this.points,
      iconKey: iconKey ?? this.iconKey,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      isActive: isActive ?? this.isActive,
    );
  }
}
