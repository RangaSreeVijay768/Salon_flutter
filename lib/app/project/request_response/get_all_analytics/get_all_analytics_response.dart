import 'package:basic/app/project/models/analytics_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_analytics_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllAnalyticsResponse extends Analytics{

  factory GetAllAnalyticsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllAnalyticsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllAnalyticsResponseToJson(this);

  GetAllAnalyticsResponse();
}
