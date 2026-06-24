import 'package:basic/app/project/models/records_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_previous_pending_records_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllPreviousPendingRecordsResponse extends RecordsModels{

  factory GetAllPreviousPendingRecordsResponse.fromJson(
      Map<String, dynamic> json) =>
      _$GetAllPreviousPendingRecordsResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllPreviousPendingRecordsResponseToJson(this);

  GetAllPreviousPendingRecordsResponse();
}
