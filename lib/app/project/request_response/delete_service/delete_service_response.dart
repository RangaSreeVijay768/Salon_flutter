import 'package:json_annotation/json_annotation.dart';

part 'delete_service_response.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteServiceResponse {

  factory DeleteServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteServiceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteServiceResponseToJson(this);

  DeleteServiceResponse();
}
