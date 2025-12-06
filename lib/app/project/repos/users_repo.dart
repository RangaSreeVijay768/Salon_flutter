import 'package:basic/app/core/network/dio_client.dart';
import 'package:basic/app/core/api_url/api_url.dart';
import 'package:basic/app/project/request_response/create_user/create_user_request.dart';
import 'package:basic/app/project/request_response/create_user/create_user_response.dart';
import 'package:basic/app/project/request_response/delete_user/delete_user_request.dart';
import 'package:basic/app/project/request_response/delete_user/delete_user_response.dart';
import 'package:basic/app/project/request_response/get_all_users/get_all_users_request.dart';
import 'package:basic/app/project/request_response/get_all_users/get_all_users_response.dart';
import 'package:basic/app/project/request_response/update_user/update_user_request.dart';
import 'package:basic/app/project/request_response/update_user/update_user_response.dart';
import 'package:basic/app/project/request_response/user_login/user_login_request.dart';
import 'package:basic/app/project/request_response/user_login/user_login_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/error_logger.dart';


part 'users_repo.g.dart';


@RestApi()
abstract class UsersRestClient {
  factory UsersRestClient(Dio dio, {String baseUrl}) = _UsersRestClient;

  @POST("/users/login")
  Future<UserLoginResponse> login(@Body() UserLoginRequest userLoginRequest);

  @GET("/users/getAll")
  Future<GetAllUsersResponse> getAllUsers(@Body() GetAllUsersRequest request);

  @POST("/users/create")
  Future<CreateUserResponse> createUser(@Body() CreateUserRequest request);

  @PUT("/users/update/{id}")
  Future<UpdateUserResponse> updateUser(@Body() UpdateUserRequest request, @Path("id") String id);

  @DELETE("/users/delete/{id}")
  Future<DeleteUserResponse> deleteUser(@Body() DeleteUserRequest request, @Path("id") String id);

}


@singleton
class UsersRepo extends RestService {
  late UsersRestClient usersRestClient;

  UsersRepo() : super() {
    this.usersRestClient = UsersRestClient(getDioClient(), baseUrl: ApiUrl.url);
  }

  Future<UserLoginResponse> login(UserLoginRequest userLoginRequest) {
    return usersRestClient.login(userLoginRequest);
  }

  Future<GetAllUsersResponse> getAllUsers(GetAllUsersRequest request) {
    return usersRestClient.getAllUsers(request);
  }

  Future<CreateUserResponse> createUser(CreateUserRequest request) {
    return usersRestClient.createUser(request);
  }

  Future<UpdateUserResponse> updateUser(UpdateUserRequest request) {
    return usersRestClient.updateUser(request, request.id!);
  }

  Future<DeleteUserResponse> deleteUser(DeleteUserRequest request) {
    return usersRestClient.deleteUser(request, request.id!);
  }

}
