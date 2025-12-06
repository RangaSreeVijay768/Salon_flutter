import 'package:json_annotation/json_annotation.dart';

part 'create_record_response.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateRecordResponse {

  factory CreateRecordResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateRecordResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CreateRecordResponseToJson(this);

  CreateRecordResponse();
}
