import 'package:json_annotation/json_annotation.dart';

part 'delete_employee_response.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteEmployeeResponse {

  factory DeleteEmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteEmployeeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteEmployeeResponseToJson(this);

  DeleteEmployeeResponse();
}
