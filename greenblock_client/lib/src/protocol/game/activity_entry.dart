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

/// Recent neighbourhood completion entry for the activity feed.
abstract class ActivityEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActivityEntry._({
    required this.neighborName,
    required this.missionTitle,
    required this.pointsAwarded,
    required this.completedAt,
    required this.avatarColorHex,
  });

  factory ActivityEntry({
    required String neighborName,
    required String missionTitle,
    required int pointsAwarded,
    required DateTime completedAt,
    required String avatarColorHex,
  }) = _ActivityEntryImpl;

  factory ActivityEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActivityEntry(
      neighborName: jsonSerialization['neighborName'] as String,
      missionTitle: jsonSerialization['missionTitle'] as String,
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      completedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['completedAt'],
      ),
      avatarColorHex: jsonSerialization['avatarColorHex'] as String,
    );
  }

  String neighborName;

  String missionTitle;

  int pointsAwarded;

  DateTime completedAt;

  String avatarColorHex;

  /// Returns a shallow copy of this [ActivityEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActivityEntry copyWith({
    String? neighborName,
    String? missionTitle,
    int? pointsAwarded,
    DateTime? completedAt,
    String? avatarColorHex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActivityEntry',
      'neighborName': neighborName,
      'missionTitle': missionTitle,
      'pointsAwarded': pointsAwarded,
      'completedAt': completedAt.toJson(),
      'avatarColorHex': avatarColorHex,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActivityEntry',
      'neighborName': neighborName,
      'missionTitle': missionTitle,
      'pointsAwarded': pointsAwarded,
      'completedAt': completedAt.toJson(),
      'avatarColorHex': avatarColorHex,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ActivityEntryImpl extends ActivityEntry {
  _ActivityEntryImpl({
    required String neighborName,
    required String missionTitle,
    required int pointsAwarded,
    required DateTime completedAt,
    required String avatarColorHex,
  }) : super._(
         neighborName: neighborName,
         missionTitle: missionTitle,
         pointsAwarded: pointsAwarded,
         completedAt: completedAt,
         avatarColorHex: avatarColorHex,
       );

  /// Returns a shallow copy of this [ActivityEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActivityEntry copyWith({
    String? neighborName,
    String? missionTitle,
    int? pointsAwarded,
    DateTime? completedAt,
    String? avatarColorHex,
  }) {
    return ActivityEntry(
      neighborName: neighborName ?? this.neighborName,
      missionTitle: missionTitle ?? this.missionTitle,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      completedAt: completedAt ?? this.completedAt,
      avatarColorHex: avatarColorHex ?? this.avatarColorHex,
    );
  }
}
