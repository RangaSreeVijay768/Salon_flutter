import 'package:json_annotation/json_annotation.dart';

part 'create_service_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateServiceRequest {
  String? name;
  int? price;
  String? userId;

  factory CreateServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateServiceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateServiceRequestToJson(this);

  CreateServiceRequest({this.name, this.price, this.userId});
}
