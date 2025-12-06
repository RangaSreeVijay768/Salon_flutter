import 'package:json_annotation/json_annotation.dart';

part 'delete_employee_request.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteEmployeeRequest {
  String? id;

  factory DeleteEmployeeRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteEmployeeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteEmployeeRequestToJson(this);

  DeleteEmployeeRequest({this.id});
}
