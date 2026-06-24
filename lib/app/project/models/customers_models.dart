import 'package:freezed_annotation/freezed_annotation.dart';

part 'customers_models.g.dart';

@JsonSerializable()
class CustomersModels {
  String? message;
  List<Customers>? customers;

  CustomersModels({this.message, this.customers});

    factory CustomersModels.fromJson(Map<String, dynamic> json) =>
          _$CustomersModelsFromJson(json);

      Map<String, dynamic> toJson() => _$CustomersModelsToJson(this);

}

@JsonSerializable()
class Customers {
  String? name;
  String? contact;
  DateTime? birthDate;
  DateTime? anniversaryDate;
  String? createdAt;
  String? updatedAt;
  CreatedBy? createdBy;
  String? id;

  Customers({this.name, this.contact, this.birthDate, this.anniversaryDate, this.createdAt, this.updatedAt, this.createdBy, this.id});

    factory Customers.fromJson(Map<String, dynamic> json) =>
          _$CustomersFromJson(json);

      Map<String, dynamic> toJson() => _$CustomersToJson(this);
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