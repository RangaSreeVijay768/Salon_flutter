import 'package:json_annotation/json_annotation.dart';

part 'update_service_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateServiceResponse {

  factory UpdateServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateServiceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateServiceResponseToJson(this);

  UpdateServiceResponse();
}
