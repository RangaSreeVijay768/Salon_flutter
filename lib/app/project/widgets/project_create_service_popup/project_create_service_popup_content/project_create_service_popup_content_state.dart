part of 'project_create_service_popup_content_cubit.dart';

@freezed
abstract class ProjectCreateServicePopupContentState
    with _$ProjectCreateServicePopupContentState {
  const factory ProjectCreateServicePopupContentState.initial({
    bool? loadingButton,
    String? serviceName,
    CreateServiceResponse? createServiceResponse,
    @Default(BooleanStatus.initial) BooleanStatus createServiceStatus,
  }) = _Initial;
}

