part of 'authentication_cubit.dart';

@freezed
abstract class AuthenticationState with _$AuthenticationState {
  const factory AuthenticationState.initial(
      {@Default(BooleanStatus.initial) BooleanStatus authenticationStatus,
      UserAccount? userAccount}) = _Initial;
}
