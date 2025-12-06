// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_records_by_date_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetRecordsByDateResponse _$GetRecordsByDateResponseFromJson(
  Map<String, dynamic> json,
) => GetRecordsByDateResponse()
  ..message = json['message'] as String?
  ..records = (json['records'] as List<dynamic>?)
      ?.map((e) => Records.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetRecordsByDateResponseToJson(
  GetRecordsByDateResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'records': instance.records?.map((e) => e.toJson()).toList(),
};
