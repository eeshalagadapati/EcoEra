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

/// A neighbourhood participating in the sustainability platform.
abstract class Neighborhood
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Neighborhood._({
    this.id,
    required this.slug,
    required this.name,
    this.wardOrBlock,
    this.city,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Neighborhood({
    int? id,
    required String slug,
    required String name,
    String? wardOrBlock,
    String? city,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NeighborhoodImpl;

  factory Neighborhood.fromJson(Map<String, dynamic> jsonSerialization) {
    return Neighborhood(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      wardOrBlock: jsonSerialization['wardOrBlock'] as String?,
      city: jsonSerialization['city'] as String?,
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

  /// Stable URL-safe identifier used for idempotent reference seeding.
  String slug;

  /// Display name of the neighbourhood.
  String name;

  /// Optional municipal ward, zone, or block identifier.
  String? wardOrBlock;

  /// Optional city or locality label.
  String? city;

  /// Whether this neighbourhood is currently active.
  bool isActive;

  /// Creation timestamp (UTC).
  DateTime createdAt;

  /// Last update timestamp (UTC).
  DateTime updatedAt;

  /// Returns a shallow copy of this [Neighborhood]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Neighborhood copyWith({
    int? id,
    String? slug,
    String? name,
    String? wardOrBlock,
    String? city,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Neighborhood',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      if (wardOrBlock != null) 'wardOrBlock': wardOrBlock,
      if (city != null) 'city': city,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Neighborhood',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      if (wardOrBlock != null) 'wardOrBlock': wardOrBlock,
      if (city != null) 'city': city,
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

class _NeighborhoodImpl extends Neighborhood {
  _NeighborhoodImpl({
    int? id,
    required String slug,
    required String name,
    String? wardOrBlock,
    String? city,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         wardOrBlock: wardOrBlock,
         city: city,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Neighborhood]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Neighborhood copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    Object? wardOrBlock = _Undefined,
    Object? city = _Undefined,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Neighborhood(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      wardOrBlock: wardOrBlock is String? ? wardOrBlock : this.wardOrBlock,
      city: city is String? ? city : this.city,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
