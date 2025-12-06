import 'package:json_annotation/json_annotation.dart';

part 'get_records_by_date_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRecordsByDateRequest {
  String? dateTime;

  factory GetRecordsByDateRequest.fromJson(Map<String, dynamic> json) =>
      _$GetRecordsByDateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetRecordsByDateRequestToJson(this);

  GetRecordsByDateRequest({this.dateTime});
}
