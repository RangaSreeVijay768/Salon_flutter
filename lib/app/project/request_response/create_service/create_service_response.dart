import 'package:json_annotation/json_annotation.dart';

part 'create_service_response.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateServiceResponse {

  factory CreateServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateServiceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CreateServiceResponseToJson(this);

  CreateServiceResponse();
}
