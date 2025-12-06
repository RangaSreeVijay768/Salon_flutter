// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_analytics_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllAnalyticsRequest _$GetAllAnalyticsRequestFromJson(
  Map<String, dynamic> json,
) => GetAllAnalyticsRequest(
  endDate: json['endDate'] as String?,
  startDate: json['startDate'] as String?,
);

Map<String, dynamic> _$GetAllAnalyticsRequestToJson(
  GetAllAnalyticsRequest instance,
) => <String, dynamic>{
  'startDate': instance.startDate,
  'endDate': instance.endDate,
};
