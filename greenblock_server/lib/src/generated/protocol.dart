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
import 'package:greenblock_server/src/generated/issues/issue_category_info.dart'
    as _ifneeazj;
import 'package:greenblock_server/src/generated/issues/issue_detail.dart'
    as _i7dn9jt7;
import 'package:greenblock_server/src/generated/issues/issue_update.dart'
    as _isonp668;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'auth/auth_session_result.dart' as _i9zpdl2u;
import 'auth/resident_session.dart' as _isz5oyfj;
import 'foundation/action_record.dart' as _i6d5i2yz;
import 'foundation/action_verification_status.dart' as _ib4g5j8p;
import 'foundation/badge_definition.dart' as _i614tijk;
import 'foundation/issue_report.dart' as _ig2msjeh;
import 'foundation/issue_status.dart' as _idno76na;
import 'foundation/membership.dart' as _i7y3a9kc;
import 'foundation/membership_role.dart' as _iiikq33e;
import 'foundation/neighborhood.dart' as _iai2xhi6;
import 'foundation/neighborhood_score_snapshot.dart' as _i1mri9cb;
import 'foundation/points_ledger_entry.dart' as _iawc64f4;
import 'foundation/streak_state.dart' as _iv4gabwh;
import 'foundation/user_badge.dart' as _i0dqch2f;
import 'foundation/user_profile.dart' as _itcz1dcl;
import 'game/activity_entry.dart' as _ianuvd3r;
import 'game/complete_mission_result.dart' as _i11lw1eh;
import 'game/mission.dart' as _idnag595;
import 'game/mission_completion.dart' as _i7er8bvr;
import 'game/mission_status.dart' as _ir61fo3o;
import 'game/neighbor.dart' as _idy4bvyi;
import 'game/neighborhood_snapshot.dart' as _inaot9ja;
import 'issues/create_issue_request.dart' as _itcjp41a;
import 'issues/environmental_issue.dart' as _izy8rc0i;
import 'issues/issue_attachment.dart' as _ieawux3e;
import 'issues/issue_category.dart' as _iqhg2ndo;
import 'issues/issue_category_info.dart' as _igvev6wn;
import 'issues/issue_detail.dart' as _i80yhykr;
import 'issues/issue_exception.dart' as _i27ihrr3;
import 'issues/issue_priority.dart' as _igu4171s;
import 'issues/issue_status.dart' as _in4yqtgw;
import 'issues/issue_update.dart' as _ixik5ob1;
import 'issues/reverse_geocode_result.dart' as _ignv9bvf;
import 'issues/upload_preparation_result.dart' as _it1jqxiu;
export 'auth/auth_session_result.dart';
export 'auth/resident_session.dart';
export 'foundation/action_record.dart';
export 'foundation/action_verification_status.dart';
export 'foundation/badge_definition.dart';
export 'foundation/issue_report.dart';
export 'foundation/issue_status.dart';
export 'foundation/membership.dart';
export 'foundation/membership_role.dart';
export 'foundation/neighborhood.dart';
export 'foundation/neighborhood_score_snapshot.dart';
export 'foundation/points_ledger_entry.dart';
export 'foundation/streak_state.dart';
export 'foundation/user_badge.dart';
export 'foundation/user_profile.dart';
export 'game/activity_entry.dart';
export 'game/complete_mission_result.dart';
export 'game/mission.dart';
export 'game/mission_completion.dart';
export 'game/mission_status.dart';
export 'game/neighbor.dart';
export 'game/neighborhood_snapshot.dart';
export 'issues/create_issue_request.dart';
export 'issues/environmental_issue.dart';
export 'issues/issue_attachment.dart';
export 'issues/issue_category.dart';
export 'issues/issue_category_info.dart';
export 'issues/issue_detail.dart';
export 'issues/issue_exception.dart';
export 'issues/issue_priority.dart';
export 'issues/issue_status.dart';
export 'issues/issue_update.dart';
export 'issues/reverse_geocode_result.dart';
export 'issues/upload_preparation_result.dart';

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
          _is.getType<_i9zpdl2u.AuthSessionResult>,
          _is.getType<_isz5oyfj.ResidentSession>,
          _is.getType<_i6d5i2yz.ActionRecord>,
          _is.getType<_ib4g5j8p.ActionVerificationStatus>,
          _is.getType<_i614tijk.BadgeDefinition>,
          _is.getType<_ig2msjeh.IssueReport>,
          _is.getType<_idno76na.IssueStatus>,
          _is.getType<_i7y3a9kc.Membership>,
          _is.getType<_iiikq33e.MembershipRole>,
          _is.getType<_iai2xhi6.Neighborhood>,
          _is.getType<_i1mri9cb.NeighborhoodScoreSnapshot>,
          _is.getType<_iawc64f4.PointsLedgerEntry>,
          _is.getType<_iv4gabwh.StreakState>,
          _is.getType<_i0dqch2f.UserBadge>,
          _is.getType<_itcz1dcl.UserProfile>,
          _is.getType<_ianuvd3r.ActivityEntry>,
          _is.getType<_i11lw1eh.CompleteMissionResult>,
          _is.getType<_idnag595.Mission>,
          _is.getType<_i7er8bvr.MissionCompletion>,
          _is.getType<_ir61fo3o.MissionStatus>,
          _is.getType<_idy4bvyi.Neighbor>,
          _is.getType<_inaot9ja.NeighborhoodSnapshot>,
          _is.getType<_itcjp41a.CreateIssueRequest>,
          _is.getType<_izy8rc0i.EnvironmentalIssue>,
          _is.getType<_ieawux3e.IssueAttachment>,
          _is.getType<_iqhg2ndo.IssueCategory>,
          _is.getType<_igvev6wn.IssueCategoryInfo>,
          _is.getType<_i80yhykr.IssueDetail>,
          _is.getType<_i27ihrr3.IssueException>,
          _is.getType<_igu4171s.IssuePriority>,
          _is.getType<_in4yqtgw.EnvironmentalIssueStatus>,
          _is.getType<_ixik5ob1.IssueUpdate>,
          _is.getType<_ignv9bvf.ReverseGeocodeResult>,
          _is.getType<_it1jqxiu.UploadPreparationResult>,
          _is.getType<_i9zpdl2u.AuthSessionResult?>,
          _is.getType<_isz5oyfj.ResidentSession?>,
          _is.getType<_i6d5i2yz.ActionRecord?>,
          _is.getType<_ib4g5j8p.ActionVerificationStatus?>,
          _is.getType<_i614tijk.BadgeDefinition?>,
          _is.getType<_ig2msjeh.IssueReport?>,
          _is.getType<_idno76na.IssueStatus?>,
          _is.getType<_i7y3a9kc.Membership?>,
          _is.getType<_iiikq33e.MembershipRole?>,
          _is.getType<_iai2xhi6.Neighborhood?>,
          _is.getType<_i1mri9cb.NeighborhoodScoreSnapshot?>,
          _is.getType<_iawc64f4.PointsLedgerEntry?>,
          _is.getType<_iv4gabwh.StreakState?>,
          _is.getType<_i0dqch2f.UserBadge?>,
          _is.getType<_itcz1dcl.UserProfile?>,
          _is.getType<_ianuvd3r.ActivityEntry?>,
          _is.getType<_i11lw1eh.CompleteMissionResult?>,
          _is.getType<_idnag595.Mission?>,
          _is.getType<_i7er8bvr.MissionCompletion?>,
          _is.getType<_ir61fo3o.MissionStatus?>,
          _is.getType<_idy4bvyi.Neighbor?>,
          _is.getType<_inaot9ja.NeighborhoodSnapshot?>,
          _is.getType<_itcjp41a.CreateIssueRequest?>,
          _is.getType<_izy8rc0i.EnvironmentalIssue?>,
          _is.getType<_ieawux3e.IssueAttachment?>,
          _is.getType<_iqhg2ndo.IssueCategory?>,
          _is.getType<_igvev6wn.IssueCategoryInfo?>,
          _is.getType<_i80yhykr.IssueDetail?>,
          _is.getType<_i27ihrr3.IssueException?>,
          _is.getType<_igu4171s.IssuePriority?>,
          _is.getType<_in4yqtgw.EnvironmentalIssueStatus?>,
          _is.getType<_ixik5ob1.IssueUpdate?>,
          _is.getType<_ignv9bvf.ReverseGeocodeResult?>,
          _is.getType<_it1jqxiu.UploadPreparationResult?>,
          _is.getType<List<_ir61fo3o.MissionStatus>>,
          _is.getType<List<_idy4bvyi.Neighbor>>,
          _is.getType<List<_ianuvd3r.ActivityEntry>>,
          _is.getType<List<_ixik5ob1.IssueUpdate>>,
          _is.getType<List<_ieawux3e.IssueAttachment>>,
          _is.getType<List<_ifneeazj.IssueCategoryInfo>>,
          _is.getType<List<_i7dn9jt7.IssueDetail>>,
          _is.getType<List<_isonp668.IssueUpdate>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'AuthSessionResult',
          'ResidentSession',
          'ActionRecord',
          'ActionVerificationStatus',
          'BadgeDefinition',
          'IssueReport',
          'IssueStatus',
          'Membership',
          'MembershipRole',
          'Neighborhood',
          'NeighborhoodScoreSnapshot',
          'PointsLedgerEntry',
          'StreakState',
          'UserBadge',
          'UserProfile',
          'ActivityEntry',
          'CompleteMissionResult',
          'Mission',
          'MissionCompletion',
          'MissionStatus',
          'Neighbor',
          'NeighborhoodSnapshot',
          'CreateIssueRequest',
          'EnvironmentalIssue',
          'IssueAttachment',
          'IssueCategory',
          'IssueCategoryInfo',
          'IssueDetail',
          'IssueException',
          'IssuePriority',
          'EnvironmentalIssueStatus',
          'IssueUpdate',
          'ReverseGeocodeResult',
          'UploadPreparationResult',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'action_record',
      dartName: 'ActionRecord',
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
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'neighborhoodId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actionType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'missionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'issueReportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'eventRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'verificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActionVerificationStatus',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedBy',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rejectionReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'action_record_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'action_record_fk_1',
          columns: ['neighborhoodId'],
          referenceTable: 'neighborhood',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'action_record_fk_2',
          columns: ['missionId'],
          referenceTable: 'mission',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'action_record_fk_3',
          columns: ['issueReportId'],
          referenceTable: 'issue_report',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'action_record_user_date_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submittedAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'actionType',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'action_record_neighborhood_status_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborhoodId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'verificationStatus',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submittedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'action_record_issue_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'issueReportId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'badge_definition',
      dartName: 'BadgeDefinition',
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
          name: 'badgeKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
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
          name: 'criteriaType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'criteriaThreshold',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'criteriaMetadataJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'iconKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'badge_definition_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'badgeKey',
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
      name: 'environmental_issue',
      dartName: 'EnvironmentalIssue',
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
          name: 'complaintId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'clientRequestId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'issueName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IssueCategory',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IssuePriority',
        ),
        _isp.ColumnDefinition(
          name: 'suggestedPriority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IssuePriority',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'locationAccuracy',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'locationCapturedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'originalLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'originalLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'village',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mandal',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'district',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pinCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nearbyAddress',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'landmark',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'locationManuallyCorrected',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'photoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'photoStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EnvironmentalIssueStatus',
        ),
        _isp.ColumnDefinition(
          name: 'slaDueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'closedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'environmental_issue_fk_0',
          columns: ['userId'],
          referenceTable: 'neighbor',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'env_issue_complaint_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'complaintId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'env_issue_idempotency_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'clientRequestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'env_issue_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'env_issue_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'issue_attachment',
      dartName: 'IssueAttachment',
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
          name: 'issueId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'uploadedByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'attachmentType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'publicUrl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'capturedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'issue_attachment_fk_0',
          columns: ['issueId'],
          referenceTable: 'environmental_issue',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'issue_attachment_issue_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'issueId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'issue_report',
      dartName: 'IssueReport',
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
          name: 'reporterUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'neighborhoodId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'category',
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
          name: 'photoRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IssueStatus',
        ),
        _isp.ColumnDefinition(
          name: 'assignedBody',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'issue_report_fk_0',
          columns: ['reporterUserId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'issue_report_fk_1',
          columns: ['neighborhoodId'],
          referenceTable: 'neighborhood',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'issue_report_neighborhood_status_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborhoodId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'issue_report_reporter_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reporterUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'issue_update',
      dartName: 'IssueUpdate',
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
          name: 'issueId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EnvironmentalIssueStatus',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'actorUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'actorRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actorLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'issue_update_fk_0',
          columns: ['issueId'],
          referenceTable: 'environmental_issue',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'issue_update_issue_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'issueId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'membership',
      dartName: 'Membership',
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
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'neighborhoodId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MembershipRole',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'membership_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'membership_fk_1',
          columns: ['neighborhoodId'],
          referenceTable: 'neighborhood',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'membership_user_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'membership_neighborhood_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborhoodId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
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
    _isp.TableDefinition(
      name: 'neighborhood',
      dartName: 'Neighborhood',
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
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'wardOrBlock',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'neighborhood_slug_idx',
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
        _isp.IndexDefinition(
          indexName: 'neighborhood_active_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'neighborhood_score_snapshot',
      dartName: 'NeighborhoodScoreSnapshot',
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
          name: 'neighborhoodId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'periodKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'periodStartUtc',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'periodEndUtc',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'scoreValue',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalLedgerPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedActionsCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedIssuesCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'activeResidentsCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'componentBreakdownJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'calculatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'neighborhood_score_snapshot_fk_0',
          columns: ['neighborhoodId'],
          referenceTable: 'neighborhood',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'score_snapshot_neighborhood_period_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborhoodId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'periodKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'score_snapshot_period_score_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'periodKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'scoreValue',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'points_ledger_entry',
      dartName: 'PointsLedgerEntry',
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
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'neighborhoodId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actionRecordId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reasonType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pointsAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'idempotencyKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'points_ledger_entry_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'points_ledger_entry_fk_1',
          columns: ['neighborhoodId'],
          referenceTable: 'neighborhood',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'points_ledger_entry_fk_2',
          columns: ['actionRecordId'],
          referenceTable: 'action_record',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'points_ledger_action_reason_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'actionRecordId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reasonType',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'points_ledger_idempotency_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'idempotencyKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'points_ledger_user_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'points_ledger_neighborhood_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborhoodId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'resident_session',
      dartName: 'ResidentSession',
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
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'neighborId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'resident_session_token_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'resident_session_neighbor_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'neighborId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'streak_state',
      dartName: 'StreakState',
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
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actionType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'longestStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lastQualifyingDateUtc',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'streak_state_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'streak_state_user_action_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'actionType',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'streak_state_user_updated_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'updatedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_badge',
      dartName: 'UserBadge',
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
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'badgeDefinitionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceActionRecordId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'awardedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_badge_fk_0',
          columns: ['userId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'user_badge_fk_1',
          columns: ['badgeDefinitionId'],
          referenceTable: 'badge_definition',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'user_badge_fk_2',
          columns: ['sourceActionRecordId'],
          referenceTable: 'action_record',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_badge_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'badgeDefinitionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_badge_user_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'awardedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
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
          name: 'authUserId',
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
          name: 'avatarRef',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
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

    if (t == _i9zpdl2u.AuthSessionResult) {
      return _i9zpdl2u.AuthSessionResult.fromJson(data) as T;
    }
    if (t == _isz5oyfj.ResidentSession) {
      return _isz5oyfj.ResidentSession.fromJson(data) as T;
    }
    if (t == _i6d5i2yz.ActionRecord) {
      return _i6d5i2yz.ActionRecord.fromJson(data) as T;
    }
    if (t == _ib4g5j8p.ActionVerificationStatus) {
      return _ib4g5j8p.ActionVerificationStatus.fromJson(data) as T;
    }
    if (t == _i614tijk.BadgeDefinition) {
      return _i614tijk.BadgeDefinition.fromJson(data) as T;
    }
    if (t == _ig2msjeh.IssueReport) {
      return _ig2msjeh.IssueReport.fromJson(data) as T;
    }
    if (t == _idno76na.IssueStatus) {
      return _idno76na.IssueStatus.fromJson(data) as T;
    }
    if (t == _i7y3a9kc.Membership) {
      return _i7y3a9kc.Membership.fromJson(data) as T;
    }
    if (t == _iiikq33e.MembershipRole) {
      return _iiikq33e.MembershipRole.fromJson(data) as T;
    }
    if (t == _iai2xhi6.Neighborhood) {
      return _iai2xhi6.Neighborhood.fromJson(data) as T;
    }
    if (t == _i1mri9cb.NeighborhoodScoreSnapshot) {
      return _i1mri9cb.NeighborhoodScoreSnapshot.fromJson(data) as T;
    }
    if (t == _iawc64f4.PointsLedgerEntry) {
      return _iawc64f4.PointsLedgerEntry.fromJson(data) as T;
    }
    if (t == _iv4gabwh.StreakState) {
      return _iv4gabwh.StreakState.fromJson(data) as T;
    }
    if (t == _i0dqch2f.UserBadge) {
      return _i0dqch2f.UserBadge.fromJson(data) as T;
    }
    if (t == _itcz1dcl.UserProfile) {
      return _itcz1dcl.UserProfile.fromJson(data) as T;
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
    if (t == _itcjp41a.CreateIssueRequest) {
      return _itcjp41a.CreateIssueRequest.fromJson(data) as T;
    }
    if (t == _izy8rc0i.EnvironmentalIssue) {
      return _izy8rc0i.EnvironmentalIssue.fromJson(data) as T;
    }
    if (t == _ieawux3e.IssueAttachment) {
      return _ieawux3e.IssueAttachment.fromJson(data) as T;
    }
    if (t == _iqhg2ndo.IssueCategory) {
      return _iqhg2ndo.IssueCategory.fromJson(data) as T;
    }
    if (t == _igvev6wn.IssueCategoryInfo) {
      return _igvev6wn.IssueCategoryInfo.fromJson(data) as T;
    }
    if (t == _i80yhykr.IssueDetail) {
      return _i80yhykr.IssueDetail.fromJson(data) as T;
    }
    if (t == _i27ihrr3.IssueException) {
      return _i27ihrr3.IssueException.fromJson(data) as T;
    }
    if (t == _igu4171s.IssuePriority) {
      return _igu4171s.IssuePriority.fromJson(data) as T;
    }
    if (t == _in4yqtgw.EnvironmentalIssueStatus) {
      return _in4yqtgw.EnvironmentalIssueStatus.fromJson(data) as T;
    }
    if (t == _ixik5ob1.IssueUpdate) {
      return _ixik5ob1.IssueUpdate.fromJson(data) as T;
    }
    if (t == _ignv9bvf.ReverseGeocodeResult) {
      return _ignv9bvf.ReverseGeocodeResult.fromJson(data) as T;
    }
    if (t == _it1jqxiu.UploadPreparationResult) {
      return _it1jqxiu.UploadPreparationResult.fromJson(data) as T;
    }
    if (t == _is.getType<_i9zpdl2u.AuthSessionResult?>()) {
      return (data != null ? _i9zpdl2u.AuthSessionResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isz5oyfj.ResidentSession?>()) {
      return (data != null ? _isz5oyfj.ResidentSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6d5i2yz.ActionRecord?>()) {
      return (data != null ? _i6d5i2yz.ActionRecord.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ib4g5j8p.ActionVerificationStatus?>()) {
      return (data != null
              ? _ib4g5j8p.ActionVerificationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i614tijk.BadgeDefinition?>()) {
      return (data != null ? _i614tijk.BadgeDefinition.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig2msjeh.IssueReport?>()) {
      return (data != null ? _ig2msjeh.IssueReport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idno76na.IssueStatus?>()) {
      return (data != null ? _idno76na.IssueStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7y3a9kc.Membership?>()) {
      return (data != null ? _i7y3a9kc.Membership.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiikq33e.MembershipRole?>()) {
      return (data != null ? _iiikq33e.MembershipRole.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iai2xhi6.Neighborhood?>()) {
      return (data != null ? _iai2xhi6.Neighborhood.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1mri9cb.NeighborhoodScoreSnapshot?>()) {
      return (data != null
              ? _i1mri9cb.NeighborhoodScoreSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iawc64f4.PointsLedgerEntry?>()) {
      return (data != null ? _iawc64f4.PointsLedgerEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iv4gabwh.StreakState?>()) {
      return (data != null ? _iv4gabwh.StreakState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0dqch2f.UserBadge?>()) {
      return (data != null ? _i0dqch2f.UserBadge.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itcz1dcl.UserProfile?>()) {
      return (data != null ? _itcz1dcl.UserProfile.fromJson(data) : null) as T;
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
    if (t == _is.getType<_itcjp41a.CreateIssueRequest?>()) {
      return (data != null ? _itcjp41a.CreateIssueRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izy8rc0i.EnvironmentalIssue?>()) {
      return (data != null ? _izy8rc0i.EnvironmentalIssue.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ieawux3e.IssueAttachment?>()) {
      return (data != null ? _ieawux3e.IssueAttachment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqhg2ndo.IssueCategory?>()) {
      return (data != null ? _iqhg2ndo.IssueCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igvev6wn.IssueCategoryInfo?>()) {
      return (data != null ? _igvev6wn.IssueCategoryInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i80yhykr.IssueDetail?>()) {
      return (data != null ? _i80yhykr.IssueDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i27ihrr3.IssueException?>()) {
      return (data != null ? _i27ihrr3.IssueException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igu4171s.IssuePriority?>()) {
      return (data != null ? _igu4171s.IssuePriority.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_in4yqtgw.EnvironmentalIssueStatus?>()) {
      return (data != null
              ? _in4yqtgw.EnvironmentalIssueStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixik5ob1.IssueUpdate?>()) {
      return (data != null ? _ixik5ob1.IssueUpdate.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ignv9bvf.ReverseGeocodeResult?>()) {
      return (data != null
              ? _ignv9bvf.ReverseGeocodeResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_it1jqxiu.UploadPreparationResult?>()) {
      return (data != null
              ? _it1jqxiu.UploadPreparationResult.fromJson(data)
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
    if (t == List<_ixik5ob1.IssueUpdate>) {
      return (data as List)
              .map((e) => deserialize<_ixik5ob1.IssueUpdate>(e))
              .toList()
          as T;
    }
    if (t == List<_ieawux3e.IssueAttachment>) {
      return (data as List)
              .map((e) => deserialize<_ieawux3e.IssueAttachment>(e))
              .toList()
          as T;
    }
    if (t == List<_ifneeazj.IssueCategoryInfo>) {
      return (data as List)
              .map((e) => deserialize<_ifneeazj.IssueCategoryInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i7dn9jt7.IssueDetail>) {
      return (data as List)
              .map((e) => deserialize<_i7dn9jt7.IssueDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_isonp668.IssueUpdate>) {
      return (data as List)
              .map((e) => deserialize<_isonp668.IssueUpdate>(e))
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
      _i9zpdl2u.AuthSessionResult => 'AuthSessionResult',
      _isz5oyfj.ResidentSession => 'ResidentSession',
      _i6d5i2yz.ActionRecord => 'ActionRecord',
      _ib4g5j8p.ActionVerificationStatus => 'ActionVerificationStatus',
      _i614tijk.BadgeDefinition => 'BadgeDefinition',
      _ig2msjeh.IssueReport => 'IssueReport',
      _idno76na.IssueStatus => 'IssueStatus',
      _i7y3a9kc.Membership => 'Membership',
      _iiikq33e.MembershipRole => 'MembershipRole',
      _iai2xhi6.Neighborhood => 'Neighborhood',
      _i1mri9cb.NeighborhoodScoreSnapshot => 'NeighborhoodScoreSnapshot',
      _iawc64f4.PointsLedgerEntry => 'PointsLedgerEntry',
      _iv4gabwh.StreakState => 'StreakState',
      _i0dqch2f.UserBadge => 'UserBadge',
      _itcz1dcl.UserProfile => 'UserProfile',
      _ianuvd3r.ActivityEntry => 'ActivityEntry',
      _i11lw1eh.CompleteMissionResult => 'CompleteMissionResult',
      _idnag595.Mission => 'Mission',
      _i7er8bvr.MissionCompletion => 'MissionCompletion',
      _ir61fo3o.MissionStatus => 'MissionStatus',
      _idy4bvyi.Neighbor => 'Neighbor',
      _inaot9ja.NeighborhoodSnapshot => 'NeighborhoodSnapshot',
      _itcjp41a.CreateIssueRequest => 'CreateIssueRequest',
      _izy8rc0i.EnvironmentalIssue => 'EnvironmentalIssue',
      _ieawux3e.IssueAttachment => 'IssueAttachment',
      _iqhg2ndo.IssueCategory => 'IssueCategory',
      _igvev6wn.IssueCategoryInfo => 'IssueCategoryInfo',
      _i80yhykr.IssueDetail => 'IssueDetail',
      _i27ihrr3.IssueException => 'IssueException',
      _igu4171s.IssuePriority => 'IssuePriority',
      _in4yqtgw.EnvironmentalIssueStatus => 'EnvironmentalIssueStatus',
      _ixik5ob1.IssueUpdate => 'IssueUpdate',
      _ignv9bvf.ReverseGeocodeResult => 'ReverseGeocodeResult',
      _it1jqxiu.UploadPreparationResult => 'UploadPreparationResult',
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
      case _i9zpdl2u.AuthSessionResult():
        return 'AuthSessionResult';
      case _isz5oyfj.ResidentSession():
        return 'ResidentSession';
      case _i6d5i2yz.ActionRecord():
        return 'ActionRecord';
      case _ib4g5j8p.ActionVerificationStatus():
        return 'ActionVerificationStatus';
      case _i614tijk.BadgeDefinition():
        return 'BadgeDefinition';
      case _ig2msjeh.IssueReport():
        return 'IssueReport';
      case _idno76na.IssueStatus():
        return 'IssueStatus';
      case _i7y3a9kc.Membership():
        return 'Membership';
      case _iiikq33e.MembershipRole():
        return 'MembershipRole';
      case _iai2xhi6.Neighborhood():
        return 'Neighborhood';
      case _i1mri9cb.NeighborhoodScoreSnapshot():
        return 'NeighborhoodScoreSnapshot';
      case _iawc64f4.PointsLedgerEntry():
        return 'PointsLedgerEntry';
      case _iv4gabwh.StreakState():
        return 'StreakState';
      case _i0dqch2f.UserBadge():
        return 'UserBadge';
      case _itcz1dcl.UserProfile():
        return 'UserProfile';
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
      case _itcjp41a.CreateIssueRequest():
        return 'CreateIssueRequest';
      case _izy8rc0i.EnvironmentalIssue():
        return 'EnvironmentalIssue';
      case _ieawux3e.IssueAttachment():
        return 'IssueAttachment';
      case _iqhg2ndo.IssueCategory():
        return 'IssueCategory';
      case _igvev6wn.IssueCategoryInfo():
        return 'IssueCategoryInfo';
      case _i80yhykr.IssueDetail():
        return 'IssueDetail';
      case _i27ihrr3.IssueException():
        return 'IssueException';
      case _igu4171s.IssuePriority():
        return 'IssuePriority';
      case _in4yqtgw.EnvironmentalIssueStatus():
        return 'EnvironmentalIssueStatus';
      case _ixik5ob1.IssueUpdate():
        return 'IssueUpdate';
      case _ignv9bvf.ReverseGeocodeResult():
        return 'ReverseGeocodeResult';
      case _it1jqxiu.UploadPreparationResult():
        return 'UploadPreparationResult';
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
    if (dataClassName == 'AuthSessionResult') {
      return deserialize<_i9zpdl2u.AuthSessionResult>(data['data']);
    }
    if (dataClassName == 'ResidentSession') {
      return deserialize<_isz5oyfj.ResidentSession>(data['data']);
    }
    if (dataClassName == 'ActionRecord') {
      return deserialize<_i6d5i2yz.ActionRecord>(data['data']);
    }
    if (dataClassName == 'ActionVerificationStatus') {
      return deserialize<_ib4g5j8p.ActionVerificationStatus>(data['data']);
    }
    if (dataClassName == 'BadgeDefinition') {
      return deserialize<_i614tijk.BadgeDefinition>(data['data']);
    }
    if (dataClassName == 'IssueReport') {
      return deserialize<_ig2msjeh.IssueReport>(data['data']);
    }
    if (dataClassName == 'IssueStatus') {
      return deserialize<_idno76na.IssueStatus>(data['data']);
    }
    if (dataClassName == 'Membership') {
      return deserialize<_i7y3a9kc.Membership>(data['data']);
    }
    if (dataClassName == 'MembershipRole') {
      return deserialize<_iiikq33e.MembershipRole>(data['data']);
    }
    if (dataClassName == 'Neighborhood') {
      return deserialize<_iai2xhi6.Neighborhood>(data['data']);
    }
    if (dataClassName == 'NeighborhoodScoreSnapshot') {
      return deserialize<_i1mri9cb.NeighborhoodScoreSnapshot>(data['data']);
    }
    if (dataClassName == 'PointsLedgerEntry') {
      return deserialize<_iawc64f4.PointsLedgerEntry>(data['data']);
    }
    if (dataClassName == 'StreakState') {
      return deserialize<_iv4gabwh.StreakState>(data['data']);
    }
    if (dataClassName == 'UserBadge') {
      return deserialize<_i0dqch2f.UserBadge>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_itcz1dcl.UserProfile>(data['data']);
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
    if (dataClassName == 'CreateIssueRequest') {
      return deserialize<_itcjp41a.CreateIssueRequest>(data['data']);
    }
    if (dataClassName == 'EnvironmentalIssue') {
      return deserialize<_izy8rc0i.EnvironmentalIssue>(data['data']);
    }
    if (dataClassName == 'IssueAttachment') {
      return deserialize<_ieawux3e.IssueAttachment>(data['data']);
    }
    if (dataClassName == 'IssueCategory') {
      return deserialize<_iqhg2ndo.IssueCategory>(data['data']);
    }
    if (dataClassName == 'IssueCategoryInfo') {
      return deserialize<_igvev6wn.IssueCategoryInfo>(data['data']);
    }
    if (dataClassName == 'IssueDetail') {
      return deserialize<_i80yhykr.IssueDetail>(data['data']);
    }
    if (dataClassName == 'IssueException') {
      return deserialize<_i27ihrr3.IssueException>(data['data']);
    }
    if (dataClassName == 'IssuePriority') {
      return deserialize<_igu4171s.IssuePriority>(data['data']);
    }
    if (dataClassName == 'EnvironmentalIssueStatus') {
      return deserialize<_in4yqtgw.EnvironmentalIssueStatus>(data['data']);
    }
    if (dataClassName == 'IssueUpdate') {
      return deserialize<_ixik5ob1.IssueUpdate>(data['data']);
    }
    if (dataClassName == 'ReverseGeocodeResult') {
      return deserialize<_ignv9bvf.ReverseGeocodeResult>(data['data']);
    }
    if (dataClassName == 'UploadPreparationResult') {
      return deserialize<_it1jqxiu.UploadPreparationResult>(data['data']);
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
      case _isz5oyfj.ResidentSession:
        return _isz5oyfj.ResidentSession.t;
      case _i6d5i2yz.ActionRecord:
        return _i6d5i2yz.ActionRecord.t;
      case _i614tijk.BadgeDefinition:
        return _i614tijk.BadgeDefinition.t;
      case _ig2msjeh.IssueReport:
        return _ig2msjeh.IssueReport.t;
      case _i7y3a9kc.Membership:
        return _i7y3a9kc.Membership.t;
      case _iai2xhi6.Neighborhood:
        return _iai2xhi6.Neighborhood.t;
      case _i1mri9cb.NeighborhoodScoreSnapshot:
        return _i1mri9cb.NeighborhoodScoreSnapshot.t;
      case _iawc64f4.PointsLedgerEntry:
        return _iawc64f4.PointsLedgerEntry.t;
      case _iv4gabwh.StreakState:
        return _iv4gabwh.StreakState.t;
      case _i0dqch2f.UserBadge:
        return _i0dqch2f.UserBadge.t;
      case _itcz1dcl.UserProfile:
        return _itcz1dcl.UserProfile.t;
      case _idnag595.Mission:
        return _idnag595.Mission.t;
      case _i7er8bvr.MissionCompletion:
        return _i7er8bvr.MissionCompletion.t;
      case _idy4bvyi.Neighbor:
        return _idy4bvyi.Neighbor.t;
      case _izy8rc0i.EnvironmentalIssue:
        return _izy8rc0i.EnvironmentalIssue.t;
      case _ieawux3e.IssueAttachment:
        return _ieawux3e.IssueAttachment.t;
      case _ixik5ob1.IssueUpdate:
        return _ixik5ob1.IssueUpdate.t;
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
