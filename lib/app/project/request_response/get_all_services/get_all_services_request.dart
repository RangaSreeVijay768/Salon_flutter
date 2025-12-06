import 'package:json_annotation/json_annotation.dart';

part 'get_all_services_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllServicesRequest {

  factory GetAllServicesRequest.fromJson(Map<String, dynamic> json) =>
      _$GetAllServicesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllServicesRequestToJson(this);

  GetAllServicesRequest();
}
