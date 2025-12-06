// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_filtered_records_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetFilteredRecordsRequest _$GetFilteredRecordsRequestFromJson(
  Map<String, dynamic> json,
) => GetFilteredRecordsRequest(
  serviceId: json['serviceId'] as String?,
  date: json['date'] as String?,
  userId: json['userId'] as String?,
  customerId: json['customerId'] as String?,
  employeeId: json['employeeId'] as String?,
  paymentType: json['paymentType'] as String?,
  endDate: json['endDate'] as String?,
  startDate: json['startDate'] as String?,
);

Map<String, dynamic> _$GetFilteredRecordsRequestToJson(
  GetFilteredRecordsRequest instance,
) => <String, dynamic>{
  'date': instance.date,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'paymentType': instance.paymentType,
  'serviceId': instance.serviceId,
  'employeeId': instance.employeeId,
  'customerId': instance.customerId,
  'userId': instance.userId,
};
