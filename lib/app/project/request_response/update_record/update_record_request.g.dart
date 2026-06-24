// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_record_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateRecordRequest _$UpdateRecordRequestFromJson(Map<String, dynamic> json) =>
    UpdateRecordRequest(
      id: json['id'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      serviceId: (json['serviceId'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      employeeId: (json['employeeId'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList(),
      customerId: json['customerId'] as String?,
      productList: (json['productList'] as List<dynamic>?)
          ?.map((e) => ProductList.fromJson(e as Map<String, dynamic>))
          .toList(),
      paymentType: json['paymentType'] as String?,
      paymentStatus: json['paymentStatus'] as String?,
      date: json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$UpdateRecordRequestToJson(
  UpdateRecordRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'customerId': instance.customerId,
  'serviceId': instance.serviceId,
  'employeeId': instance.employeeId,
  'productList': instance.productList?.map((e) => e.toJson()).toList(),
  'date': instance.date?.toIso8601String(),
  'amount': instance.amount,
  'paymentStatus': instance.paymentStatus,
  'paymentType': instance.paymentType,
};
