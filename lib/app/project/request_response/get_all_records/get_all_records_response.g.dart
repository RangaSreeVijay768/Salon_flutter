// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_records_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllRecordsResponse _$GetAllRecordsResponseFromJson(
  Map<String, dynamic> json,
) => GetAllRecordsResponse()
  ..message = json['message'] as String?
  ..records = (json['records'] as List<dynamic>?)
      ?.map((e) => Records.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetAllRecordsResponseToJson(
  GetAllRecordsResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'records': instance.records?.map((e) => e.toJson()).toList(),
};
