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
import 'package:greenblock_client/src/protocol/issues/issue_category_info.dart'
    as _irurxu8a;
import 'package:greenblock_client/src/protocol/issues/issue_detail.dart'
    as _ido6xyo0;
import 'package:greenblock_client/src/protocol/issues/issue_update.dart'
    as _iu14dl9o;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i9zpdl2u.AuthSessionResult>,
          _isc.getType<_isz5oyfj.ResidentSession>,
          _isc.getType<_i6d5i2yz.ActionRecord>,
          _isc.getType<_ib4g5j8p.ActionVerificationStatus>,
          _isc.getType<_i614tijk.BadgeDefinition>,
          _isc.getType<_ig2msjeh.IssueReport>,
          _isc.getType<_idno76na.IssueStatus>,
          _isc.getType<_i7y3a9kc.Membership>,
          _isc.getType<_iiikq33e.MembershipRole>,
          _isc.getType<_iai2xhi6.Neighborhood>,
          _isc.getType<_i1mri9cb.NeighborhoodScoreSnapshot>,
          _isc.getType<_iawc64f4.PointsLedgerEntry>,
          _isc.getType<_iv4gabwh.StreakState>,
          _isc.getType<_i0dqch2f.UserBadge>,
          _isc.getType<_itcz1dcl.UserProfile>,
          _isc.getType<_ianuvd3r.ActivityEntry>,
          _isc.getType<_i11lw1eh.CompleteMissionResult>,
          _isc.getType<_idnag595.Mission>,
          _isc.getType<_i7er8bvr.MissionCompletion>,
          _isc.getType<_ir61fo3o.MissionStatus>,
          _isc.getType<_idy4bvyi.Neighbor>,
          _isc.getType<_inaot9ja.NeighborhoodSnapshot>,
          _isc.getType<_itcjp41a.CreateIssueRequest>,
          _isc.getType<_izy8rc0i.EnvironmentalIssue>,
          _isc.getType<_ieawux3e.IssueAttachment>,
          _isc.getType<_iqhg2ndo.IssueCategory>,
          _isc.getType<_igvev6wn.IssueCategoryInfo>,
          _isc.getType<_i80yhykr.IssueDetail>,
          _isc.getType<_i27ihrr3.IssueException>,
          _isc.getType<_igu4171s.IssuePriority>,
          _isc.getType<_in4yqtgw.EnvironmentalIssueStatus>,
          _isc.getType<_ixik5ob1.IssueUpdate>,
          _isc.getType<_ignv9bvf.ReverseGeocodeResult>,
          _isc.getType<_it1jqxiu.UploadPreparationResult>,
          _isc.getType<_i9zpdl2u.AuthSessionResult?>,
          _isc.getType<_isz5oyfj.ResidentSession?>,
          _isc.getType<_i6d5i2yz.ActionRecord?>,
          _isc.getType<_ib4g5j8p.ActionVerificationStatus?>,
          _isc.getType<_i614tijk.BadgeDefinition?>,
          _isc.getType<_ig2msjeh.IssueReport?>,
          _isc.getType<_idno76na.IssueStatus?>,
          _isc.getType<_i7y3a9kc.Membership?>,
          _isc.getType<_iiikq33e.MembershipRole?>,
          _isc.getType<_iai2xhi6.Neighborhood?>,
          _isc.getType<_i1mri9cb.NeighborhoodScoreSnapshot?>,
          _isc.getType<_iawc64f4.PointsLedgerEntry?>,
          _isc.getType<_iv4gabwh.StreakState?>,
          _isc.getType<_i0dqch2f.UserBadge?>,
          _isc.getType<_itcz1dcl.UserProfile?>,
          _isc.getType<_ianuvd3r.ActivityEntry?>,
          _isc.getType<_i11lw1eh.CompleteMissionResult?>,
          _isc.getType<_idnag595.Mission?>,
          _isc.getType<_i7er8bvr.MissionCompletion?>,
          _isc.getType<_ir61fo3o.MissionStatus?>,
          _isc.getType<_idy4bvyi.Neighbor?>,
          _isc.getType<_inaot9ja.NeighborhoodSnapshot?>,
          _isc.getType<_itcjp41a.CreateIssueRequest?>,
          _isc.getType<_izy8rc0i.EnvironmentalIssue?>,
          _isc.getType<_ieawux3e.IssueAttachment?>,
          _isc.getType<_iqhg2ndo.IssueCategory?>,
          _isc.getType<_igvev6wn.IssueCategoryInfo?>,
          _isc.getType<_i80yhykr.IssueDetail?>,
          _isc.getType<_i27ihrr3.IssueException?>,
          _isc.getType<_igu4171s.IssuePriority?>,
          _isc.getType<_in4yqtgw.EnvironmentalIssueStatus?>,
          _isc.getType<_ixik5ob1.IssueUpdate?>,
          _isc.getType<_ignv9bvf.ReverseGeocodeResult?>,
          _isc.getType<_it1jqxiu.UploadPreparationResult?>,
          _isc.getType<List<_ir61fo3o.MissionStatus>>,
          _isc.getType<List<_idy4bvyi.Neighbor>>,
          _isc.getType<List<_ianuvd3r.ActivityEntry>>,
          _isc.getType<List<_ixik5ob1.IssueUpdate>>,
          _isc.getType<List<_ieawux3e.IssueAttachment>>,
          _isc.getType<List<_irurxu8a.IssueCategoryInfo>>,
          _isc.getType<List<_ido6xyo0.IssueDetail>>,
          _isc.getType<List<_iu14dl9o.IssueUpdate>>,
        ],
        modules: const [],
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_i9zpdl2u.AuthSessionResult?>()) {
      return (data != null ? _i9zpdl2u.AuthSessionResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isz5oyfj.ResidentSession?>()) {
      return (data != null ? _isz5oyfj.ResidentSession.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6d5i2yz.ActionRecord?>()) {
      return (data != null ? _i6d5i2yz.ActionRecord.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ib4g5j8p.ActionVerificationStatus?>()) {
      return (data != null
              ? _ib4g5j8p.ActionVerificationStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i614tijk.BadgeDefinition?>()) {
      return (data != null ? _i614tijk.BadgeDefinition.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig2msjeh.IssueReport?>()) {
      return (data != null ? _ig2msjeh.IssueReport.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idno76na.IssueStatus?>()) {
      return (data != null ? _idno76na.IssueStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7y3a9kc.Membership?>()) {
      return (data != null ? _i7y3a9kc.Membership.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiikq33e.MembershipRole?>()) {
      return (data != null ? _iiikq33e.MembershipRole.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iai2xhi6.Neighborhood?>()) {
      return (data != null ? _iai2xhi6.Neighborhood.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1mri9cb.NeighborhoodScoreSnapshot?>()) {
      return (data != null
              ? _i1mri9cb.NeighborhoodScoreSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iawc64f4.PointsLedgerEntry?>()) {
      return (data != null ? _iawc64f4.PointsLedgerEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iv4gabwh.StreakState?>()) {
      return (data != null ? _iv4gabwh.StreakState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0dqch2f.UserBadge?>()) {
      return (data != null ? _i0dqch2f.UserBadge.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itcz1dcl.UserProfile?>()) {
      return (data != null ? _itcz1dcl.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ianuvd3r.ActivityEntry?>()) {
      return (data != null ? _ianuvd3r.ActivityEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i11lw1eh.CompleteMissionResult?>()) {
      return (data != null
              ? _i11lw1eh.CompleteMissionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idnag595.Mission?>()) {
      return (data != null ? _idnag595.Mission.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7er8bvr.MissionCompletion?>()) {
      return (data != null ? _i7er8bvr.MissionCompletion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir61fo3o.MissionStatus?>()) {
      return (data != null ? _ir61fo3o.MissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idy4bvyi.Neighbor?>()) {
      return (data != null ? _idy4bvyi.Neighbor.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inaot9ja.NeighborhoodSnapshot?>()) {
      return (data != null
              ? _inaot9ja.NeighborhoodSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itcjp41a.CreateIssueRequest?>()) {
      return (data != null ? _itcjp41a.CreateIssueRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izy8rc0i.EnvironmentalIssue?>()) {
      return (data != null ? _izy8rc0i.EnvironmentalIssue.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ieawux3e.IssueAttachment?>()) {
      return (data != null ? _ieawux3e.IssueAttachment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqhg2ndo.IssueCategory?>()) {
      return (data != null ? _iqhg2ndo.IssueCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igvev6wn.IssueCategoryInfo?>()) {
      return (data != null ? _igvev6wn.IssueCategoryInfo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i80yhykr.IssueDetail?>()) {
      return (data != null ? _i80yhykr.IssueDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i27ihrr3.IssueException?>()) {
      return (data != null ? _i27ihrr3.IssueException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igu4171s.IssuePriority?>()) {
      return (data != null ? _igu4171s.IssuePriority.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_in4yqtgw.EnvironmentalIssueStatus?>()) {
      return (data != null
              ? _in4yqtgw.EnvironmentalIssueStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixik5ob1.IssueUpdate?>()) {
      return (data != null ? _ixik5ob1.IssueUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ignv9bvf.ReverseGeocodeResult?>()) {
      return (data != null
              ? _ignv9bvf.ReverseGeocodeResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_it1jqxiu.UploadPreparationResult?>()) {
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
    if (t == List<_irurxu8a.IssueCategoryInfo>) {
      return (data as List)
              .map((e) => deserialize<_irurxu8a.IssueCategoryInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_ido6xyo0.IssueDetail>) {
      return (data as List)
              .map((e) => deserialize<_ido6xyo0.IssueDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_iu14dl9o.IssueUpdate>) {
      return (data as List)
              .map((e) => deserialize<_iu14dl9o.IssueUpdate>(e))
              .toList()
          as T;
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
    return super.deserializeByClassName(data);
  }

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
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
