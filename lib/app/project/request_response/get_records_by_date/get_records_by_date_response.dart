import 'package:basic/app/project/models/records_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_records_by_date_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRecordsByDateResponse extends RecordsModels{

  factory GetRecordsByDateResponse.fromJson(Map<String, dynamic> json) =>
      _$GetRecordsByDateResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetRecordsByDateResponseToJson(this);

  GetRecordsByDateResponse();
}
