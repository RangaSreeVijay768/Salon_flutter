import 'package:json_annotation/json_annotation.dart';

part 'create_customer_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateCustomerRequest {
  String? name;
  String? contact;
  String? userId;

  factory CreateCustomerRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateCustomerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCustomerRequestToJson(this);

  CreateCustomerRequest({this.name, this.contact, this.userId});
}
