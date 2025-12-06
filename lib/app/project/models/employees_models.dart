import 'package:freezed_annotation/freezed_annotation.dart';

part 'employees_models.g.dart';

@JsonSerializable()
class EmployeesModels {
  String? message;
  List<Employees>? employees;

  EmployeesModels({this.message, this.employees});

    factory EmployeesModels.fromJson(Map<String, dynamic> json) =>
          _$EmployeesModelsFromJson(json);

      Map<String, dynamic> toJson() => _$EmployeesModelsToJson(this);

}

@JsonSerializable()
class Employees {
  String? name;
  String? role;
  String? createdAt;
  String? updatedAt;
  CreatedBy? createdBy;
  String? id;

  Employees({this.name, this.role, this.createdAt, this.updatedAt, this.createdBy, this.id});

    factory Employees.fromJson(Map<String, dynamic> json) =>
          _$EmployeesFromJson(json);

      Map<String, dynamic> toJson() => _$EmployeesToJson(this);

}

@JsonSerializable()
class CreatedBy {
  String? name;
  String? email;
  dynamic role;
  String? id;

  CreatedBy({this.name, this.email, this.role, this.id});

  factory CreatedBy.fromJson(Map<String, dynamic> json) =>
      _$CreatedByFromJson(json);

  Map<String, dynamic> toJson() => _$CreatedByToJson(this);

}