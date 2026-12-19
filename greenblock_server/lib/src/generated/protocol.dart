/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'game/activity_entry.dart' as _ianuvd3r;
import 'game/complete_mission_result.dart' as _i11lw1eh;
import 'game/mission.dart' as _idnag595;
import 'game/mission_completion.dart' as _i7er8bvr;
import 'game/mission_status.dart' as _ir61fo3o;
import 'game/neighbor.dart' as _idy4bvyi;
import 'game/neighborhood_snapshot.dart' as _inaot9ja;
export 'game/activity_entry.dart';
export 'game/complete_mission_result.dart';
export 'game/mission.dart';
export 'game/mission_completion.dart';
export 'game/mission_status.dart';
export 'game/neighbor.dart';
export 'game/neighborhood_snapshot.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ianuvd3r.ActivityEntry>,
          _is.getType<_i11lw1eh.CompleteMissionResult>,
          _is.getType<_idnag595.Mission>,
          _is.getType<_i7er8bvr.MissionCompletion>,
          _is.getType<_ir61fo3o.MissionStatus>,
          _is.getType<_idy4bvyi.Neighbor>,
          _is.getType<_inaot9ja.NeighborhoodSnapshot>,
          _is.getType<_ianuvd3r.ActivityEntry?>,
          _is.getType<_i11lw1eh.CompleteMissionResult?>,
          _is.getType<_idnag595.Mission?>,
          _is.getType<_i7er8bvr.MissionCompletion?>,
          _is.getType<_ir61fo3o.MissionStatus?>,
          _is.getType<_idy4bvyi.Neighbor?>,
          _is.getType<_inaot9ja.NeighborhoodSnapshot?>,
          _is.getType<List<_ir61fo3o.MissionStatus>>,
          _is.getType<List<_idy4bvyi.Neighbor>>,
          _is.getType<List<_ianuvd3r.ActivityEntry>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'ActivityEntry',
          'CompleteMissionResult',
          'Mission',
          'MissionCompletion',
          'MissionStatus',
          'Neighbor',
          'NeighborhoodSnapshot',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'mission',
      dartName: 'Mission',
      schema: 'public',
      module: 'greenblock',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'iconKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'co2SavedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mission_slug_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'mission_completion',
      dartName: 'MissionCompletion',
      schema: 'public',
      module: 'greenblock',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'missionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'neighborId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pointsAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'co2SavedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'completion_mission_neighbor_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'missionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'neighbor',
      dartName: 'Neighbor',
      schema: 'public',
      module: 'greenblock',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'handle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'street',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'missionsCompleted',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'avatarColorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'neighbor_handle_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'handle',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ianuvd3r.ActivityEntry) {
      return _ianuvd3r.ActivityEntry.fromJson(data) as T;
    }
    if (t == _i11lw1eh.CompleteMissionResult) {
      return _i11lw1eh.CompleteMissionResult.fromJson(data) as T;
    }
    if (t == _idnag595.Mission) {
      return _idnag595.Mission.fromJson(data) as T;
    }
    if (t == _i7er8bvr.MissionCompletion) {
      return _i7er8bvr.MissionCompletion.fromJson(data) as T;
    }
    if (t == _ir61fo3o.MissionStatus) {
      return _ir61fo3o.MissionStatus.fromJson(data) as T;
    }
    if (t == _idy4bvyi.Neighbor) {
      return _idy4bvyi.Neighbor.fromJson(data) as T;
    }
    if (t == _inaot9ja.NeighborhoodSnapshot) {
      return _inaot9ja.NeighborhoodSnapshot.fromJson(data) as T;
    }
    if (t == _is.getType<_ianuvd3r.ActivityEntry?>()) {
      return (data != null ? _ianuvd3r.ActivityEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i11lw1eh.CompleteMissionResult?>()) {
      return (data != null
              ? _i11lw1eh.CompleteMissionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idnag595.Mission?>()) {
      return (data != null ? _idnag595.Mission.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7er8bvr.MissionCompletion?>()) {
      return (data != null ? _i7er8bvr.MissionCompletion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir61fo3o.MissionStatus?>()) {
      return (data != null ? _ir61fo3o.MissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idy4bvyi.Neighbor?>()) {
      return (data != null ? _idy4bvyi.Neighbor.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inaot9ja.NeighborhoodSnapshot?>()) {
      return (data != null
              ? _inaot9ja.NeighborhoodSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == List<_ir61fo3o.MissionStatus>) {
      return (data as List)
              .map((e) => deserialize<_ir61fo3o.MissionStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_idy4bvyi.Neighbor>) {
      return (data as List)
              .map((e) => deserialize<_idy4bvyi.Neighbor>(e))
              .toList()
          as T;
    }
    if (t == List<_ianuvd3r.ActivityEntry>) {
      return (data as List)
              .map((e) => deserialize<_ianuvd3r.ActivityEntry>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ianuvd3r.ActivityEntry => 'ActivityEntry',
      _i11lw1eh.CompleteMissionResult => 'CompleteMissionResult',
      _idnag595.Mission => 'Mission',
      _i7er8bvr.MissionCompletion => 'MissionCompletion',
      _ir61fo3o.MissionStatus => 'MissionStatus',
      _idy4bvyi.Neighbor => 'Neighbor',
      _inaot9ja.NeighborhoodSnapshot => 'NeighborhoodSnapshot',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('greenblock.', '');
    }

    switch (data) {
      case _ianuvd3r.ActivityEntry():
        return 'ActivityEntry';
      case _i11lw1eh.CompleteMissionResult():
        return 'CompleteMissionResult';
      case _idnag595.Mission():
        return 'Mission';
      case _i7er8bvr.MissionCompletion():
        return 'MissionCompletion';
      case _ir61fo3o.MissionStatus():
        return 'MissionStatus';
      case _idy4bvyi.Neighbor():
        return 'Neighbor';
      case _inaot9ja.NeighborhoodSnapshot():
        return 'NeighborhoodSnapshot';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActivityEntry') {
      return deserialize<_ianuvd3r.ActivityEntry>(data['data']);
    }
    if (dataClassName == 'CompleteMissionResult') {
      return deserialize<_i11lw1eh.CompleteMissionResult>(data['data']);
    }
    if (dataClassName == 'Mission') {
      return deserialize<_idnag595.Mission>(data['data']);
    }
    if (dataClassName == 'MissionCompletion') {
      return deserialize<_i7er8bvr.MissionCompletion>(data['data']);
    }
    if (dataClassName == 'MissionStatus') {
      return deserialize<_ir61fo3o.MissionStatus>(data['data']);
    }
    if (dataClassName == 'Neighbor') {
      return deserialize<_idy4bvyi.Neighbor>(data['data']);
    }
    if (dataClassName == 'NeighborhoodSnapshot') {
      return deserialize<_inaot9ja.NeighborhoodSnapshot>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _idnag595.Mission:
        return _idnag595.Mission.t;
      case _i7er8bvr.MissionCompletion:
        return _i7er8bvr.MissionCompletion.t;
      case _idy4bvyi.Neighbor:
        return _idy4bvyi.Neighbor.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'greenblock';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
