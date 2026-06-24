import 'package:json_annotation/json_annotation.dart';

part 'get_all_previous_pending_records_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllPreviousPendingRecordsRequest {

  factory GetAllPreviousPendingRecordsRequest.fromJson(
      Map<String, dynamic> json) =>
      _$GetAllPreviousPendingRecordsRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllPreviousPendingRecordsRequestToJson(this);

  GetAllPreviousPendingRecordsRequest();
}
