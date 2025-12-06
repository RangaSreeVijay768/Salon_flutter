import 'package:json_annotation/json_annotation.dart';

part 'update_employee_request.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateEmployeeRequest {
  String? id;
  String? name;
  String? role;

  factory UpdateEmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateEmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateEmployeeRequestToJson(this);

  UpdateEmployeeRequest({this.id, this.name, this.role});
}
