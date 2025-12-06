import 'package:json_annotation/json_annotation.dart';

part 'update_service_request.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateServiceRequest {
  String? id;
  String? name;
  int? price;

  factory UpdateServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateServiceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateServiceRequestToJson(this);

  UpdateServiceRequest({this.id, this.name, this.price});
}
