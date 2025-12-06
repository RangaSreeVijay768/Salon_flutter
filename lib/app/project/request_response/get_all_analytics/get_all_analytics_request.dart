import 'package:json_annotation/json_annotation.dart';

part 'get_all_analytics_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllAnalyticsRequest {
  String? startDate;
  String? endDate;

  factory GetAllAnalyticsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetAllAnalyticsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllAnalyticsRequestToJson(this);

  GetAllAnalyticsRequest({this.endDate, this.startDate});
}
