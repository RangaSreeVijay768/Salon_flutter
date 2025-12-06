import 'package:json_annotation/json_annotation.dart';

part 'delete_customer_request.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteCustomerRequest {
  String? id;

  factory DeleteCustomerRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteCustomerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteCustomerRequestToJson(this);

  DeleteCustomerRequest({this.id});
}
