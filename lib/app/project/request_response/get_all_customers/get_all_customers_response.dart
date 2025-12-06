import 'package:basic/app/project/models/customers_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_customers_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllCustomersResponse extends CustomersModels{

  factory GetAllCustomersResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllCustomersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllCustomersResponseToJson(this);

  GetAllCustomersResponse();
}
