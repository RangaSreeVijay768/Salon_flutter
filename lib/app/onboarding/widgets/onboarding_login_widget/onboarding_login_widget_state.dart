part of 'onboarding_login_widget_cubit.dart';

@freezed
abstract class OnboardingLoginWidgetState with _$OnboardingLoginWidgetState {
  const factory OnboardingLoginWidgetState.initial({
    UserLoginResponse? userLoginResponse,
    @Default(BooleanStatus.initial) BooleanStatus userLoginStatus,
    String? email,
    String? password
  }) = _Initial;
}
