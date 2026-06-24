import 'package:basic/app/project/models/products_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'records_models.g.dart';

@JsonSerializable()
class RecordsModels {
  String? message;
  List<Records>? records;

  RecordsModels({this.message, this.records});

    factory RecordsModels.fromJson(Map<String, dynamic> json) =>
          _$RecordsModelsFromJson(json);

      Map<String, dynamic> toJson() => _$RecordsModelsToJson(this);

}

@JsonSerializable()
class Records {
  Customer? customer;
  List<Service>? service;
  List<Employee>? employee;
  List<Products>? product;
  DateTime? date;
  double? amount;
  String? paymentStatus;
  String? paymentType;
  DateTime? createdAt;
  DateTime? updatedAt;
  CreatedBy? createdBy;
  String? id;

  Records(
      {this.customer,
        this.service,
        this.employee,
        this.product,
        this.date,
        this.amount,
        this.paymentStatus,
        this.paymentType,
        this.createdAt,
        this.updatedAt,
        this.createdBy,
        this.id});

    factory Records.fromJson(Map<String, dynamic> json) =>
          _$RecordsFromJson(json);

      Map<String, dynamic> toJson() => _$RecordsToJson(this);

}

@JsonSerializable()
class Customer {
  String? name;
  String? contact;
  String? id;

  Customer({this.name, this.contact, this.id});

    factory Customer.fromJson(Map<String, dynamic> json) =>
          _$CustomerFromJson(json);

      Map<String, dynamic> toJson() => _$CustomerToJson(this);

}

@JsonSerializable()
class Service {
  String? name;
  int? price;
  String? id;

  Service({this.name, this.price, this.id});

    factory Service.fromJson(Map<String, dynamic> json) =>
          _$ServiceFromJson(json);

      Map<String, dynamic> toJson() => _$ServiceToJson(this);

}

@JsonSerializable()
class Employee {
  String? name;
  String? role;
  String? id;

  Employee({this.name, this.role, this.id});

    factory Employee.fromJson(Map<String, dynamic> json) =>
          _$EmployeeFromJson(json);

      Map<String, dynamic> toJson() => _$EmployeeToJson(this);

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