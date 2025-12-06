import 'package:basic/app/project/models/records_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_records_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllRecordsResponse extends RecordsModels{

  factory GetAllRecordsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllRecordsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllRecordsResponseToJson(this);

  GetAllRecordsResponse();
}
