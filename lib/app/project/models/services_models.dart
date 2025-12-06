import 'package:freezed_annotation/freezed_annotation.dart';

part 'services_models.g.dart';

@JsonSerializable()
class ServicesModels {
  String? message;
  List<Services>? services;

  ServicesModels({this.message, this.services});

    factory ServicesModels.fromJson(Map<String, dynamic> json) =>
          _$ServicesModelsFromJson(json);

      Map<String, dynamic> toJson() => _$ServicesModelsToJson(this);

}

@JsonSerializable()
class Services {
  String? name;
  int? price;
  String? createdAt;
  String? updatedAt;
  CreatedBy? createdBy;
  String? id;

  Services({this.name, this.price, this.createdAt, this.updatedAt, this.createdBy, this.id});

    factory Services.fromJson(Map<String, dynamic> json) =>
          _$ServicesFromJson(json);

      Map<String, dynamic> toJson() => _$ServicesToJson(this);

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