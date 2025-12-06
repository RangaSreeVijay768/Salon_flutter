part of 'project_delete_service_popup_content_cubit.dart';

@freezed
abstract class ProjectDeleteServicePopupContentState
    with _$ProjectDeleteServicePopupContentState {
  const factory ProjectDeleteServicePopupContentState.initial({
    bool? loadingButton,
    DeleteServiceResponse? deleteServiceResponse,
    @Default(BooleanStatus.initial) BooleanStatus deleteServiceStatus,
  }) = _Initial;
}
