// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_record_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateRecordRequest _$CreateRecordRequestFromJson(Map<String, dynamic> json) =>
    CreateRecordRequest(
      amount: (json['amount'] as num?)?.toDouble(),
      date: json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String),
      paymentType: json['paymentType'] as String?,
      paymentStatus: json['paymentStatus'] as String?,
      customerId: json['customerId'] as String?,
      employeeId: (json['employeeId'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      serviceId: (json['serviceId'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$CreateRecordRequestToJson(
  CreateRecordRequest instance,
) => <String, dynamic>{
  'customerId': instance.customerId,
  'serviceId': instance.serviceId,
  'employeeId': instance.employeeId,
  'date': instance.date?.toIso8601String(),
  'amount': instance.amount,
  'paymentStatus': instance.paymentStatus,
  'paymentType': instance.paymentType,
  'userId': instance.userId,
};
