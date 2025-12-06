import 'package:json_annotation/json_annotation.dart';

part 'get_all_employees_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllEmployeesRequest {

  factory GetAllEmployeesRequest.fromJson(Map<String, dynamic> json) =>
      _$GetAllEmployeesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllEmployeesRequestToJson(this);

  GetAllEmployeesRequest();
}
