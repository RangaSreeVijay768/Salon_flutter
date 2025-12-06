// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_filtered_records_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetFilteredRecordsResponse _$GetFilteredRecordsResponseFromJson(
  Map<String, dynamic> json,
) => GetFilteredRecordsResponse()
  ..message = json['message'] as String?
  ..records = (json['records'] as List<dynamic>?)
      ?.map((e) => Records.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetFilteredRecordsResponseToJson(
  GetFilteredRecordsResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'records': instance.records?.map((e) => e.toJson()).toList(),
};
