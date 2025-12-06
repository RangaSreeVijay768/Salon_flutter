part of 'project_update_service_popup_content_cubit.dart';

@freezed
abstract class ProjectUpdateServicePopupContentState
    with _$ProjectUpdateServicePopupContentState {
  const factory ProjectUpdateServicePopupContentState.initial({
    bool? loadingButton,
    UpdateServiceResponse? updateServiceResponse,
    @Default(BooleanStatus.initial) BooleanStatus updateServiceStatus,
    String? serviceName,
    int? servicePrice
  }) = _Initial;
}
