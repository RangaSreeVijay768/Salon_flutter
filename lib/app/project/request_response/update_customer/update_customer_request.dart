import 'package:json_annotation/json_annotation.dart';

part 'update_customer_request.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateCustomerRequest {
  String? id;
  String? name;
  String? contact;
  DateTime? birthDate;
  DateTime? anniversaryDate;


  factory UpdateCustomerRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateCustomerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateCustomerRequestToJson(this);

  UpdateCustomerRequest({this.id, this.name, this.contact, this.birthDate, this.anniversaryDate});
}
