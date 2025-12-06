import 'package:basic/app/project/models/services_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_services_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllServicesResponse extends ServicesModels{

  factory GetAllServicesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllServicesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllServicesResponseToJson(this);

  GetAllServicesResponse();
}
