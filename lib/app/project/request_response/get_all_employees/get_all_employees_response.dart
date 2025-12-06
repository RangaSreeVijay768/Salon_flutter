import 'package:basic/app/project/models/employees_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_employees_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllEmployeesResponse extends EmployeesModels{

  factory GetAllEmployeesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllEmployeesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllEmployeesResponseToJson(this);

  GetAllEmployeesResponse();
}
