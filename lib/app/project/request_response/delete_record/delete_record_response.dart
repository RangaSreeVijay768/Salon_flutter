import 'package:json_annotation/json_annotation.dart';

part 'delete_record_response.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteRecordResponse {

  factory DeleteRecordResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteRecordResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteRecordResponseToJson(this);

  DeleteRecordResponse();
}
