import 'package:json_annotation/json_annotation.dart';

part 'create_employee_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateEmployeeRequest {
  String? name;
  String? role;
  String? userId;

  factory CreateEmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateEmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateEmployeeRequestToJson(this);

  CreateEmployeeRequest({this.name, this.role, this.userId});
}
