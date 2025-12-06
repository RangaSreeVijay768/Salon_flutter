import 'package:basic/app/project/models/records_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_filtered_records_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetFilteredRecordsResponse extends RecordsModels{

  factory GetFilteredRecordsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetFilteredRecordsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetFilteredRecordsResponseToJson(this);

  GetFilteredRecordsResponse();
}
