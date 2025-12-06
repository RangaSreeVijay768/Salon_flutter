import 'package:json_annotation/json_annotation.dart';

part 'delete_service_request.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteServiceRequest {
  String? id;

  factory DeleteServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteServiceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteServiceRequestToJson(this);

  DeleteServiceRequest({this.id});
}
