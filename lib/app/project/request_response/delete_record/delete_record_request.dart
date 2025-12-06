import 'package:json_annotation/json_annotation.dart';

part 'delete_record_request.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteRecordRequest {
  String? id;

  factory DeleteRecordRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteRecordRequestToJson(this);

  DeleteRecordRequest({this.id});
}
