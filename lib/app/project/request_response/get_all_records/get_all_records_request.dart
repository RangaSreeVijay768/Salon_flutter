import 'package:json_annotation/json_annotation.dart';

part 'get_all_records_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllRecordsRequest {

  factory GetAllRecordsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetAllRecordsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllRecordsRequestToJson(this);

  GetAllRecordsRequest();
}
