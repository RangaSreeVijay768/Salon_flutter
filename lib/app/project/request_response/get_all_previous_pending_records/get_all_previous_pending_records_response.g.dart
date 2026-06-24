// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_previous_pending_records_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllPreviousPendingRecordsResponse
_$GetAllPreviousPendingRecordsResponseFromJson(Map<String, dynamic> json) =>
    GetAllPreviousPendingRecordsResponse()
      ..message = json['message'] as String?
      ..records = (json['records'] as List<dynamic>?)
          ?.map((e) => Records.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetAllPreviousPendingRecordsResponseToJson(
  GetAllPreviousPendingRecordsResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'records': instance.records?.map((e) => e.toJson()).toList(),
};
