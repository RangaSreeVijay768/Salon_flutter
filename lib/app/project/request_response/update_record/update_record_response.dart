import 'package:json_annotation/json_annotation.dart';

part 'update_record_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateRecordResponse {

  factory UpdateRecordResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateRecordResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateRecordResponseToJson(this);

  UpdateRecordResponse();
}
