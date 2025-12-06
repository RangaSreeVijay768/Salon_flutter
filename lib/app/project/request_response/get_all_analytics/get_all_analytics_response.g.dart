// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_analytics_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllAnalyticsResponse _$GetAllAnalyticsResponseFromJson(
  Map<String, dynamic> json,
) => GetAllAnalyticsResponse()
  ..message = json['message'] as String?
  ..filters = json['filters'] == null
      ? null
      : Filters.fromJson(json['filters'] as Map<String, dynamic>)
  ..kpis = json['kpis'] == null
      ? null
      : Kpis.fromJson(json['kpis'] as Map<String, dynamic>)
  ..revenueTrend = (json['revenueTrend'] as List<dynamic>?)
      ?.map((e) => RevenueTrend.fromJson(e as Map<String, dynamic>))
      .toList()
  ..paymentBreakdown = (json['paymentBreakdown'] as List<dynamic>?)
      ?.map((e) => PaymentBreakdown.fromJson(e as Map<String, dynamic>))
      .toList()
  ..topServices = (json['topServices'] as List<dynamic>?)
      ?.map((e) => TopServices.fromJson(e as Map<String, dynamic>))
      .toList()
  ..employeePerformance = (json['employeePerformance'] as List<dynamic>?)
      ?.map((e) => EmployeePerformance.fromJson(e as Map<String, dynamic>))
      .toList()
  ..userPerformance = (json['userPerformance'] as List<dynamic>?)
      ?.map((e) => UserPerformance.fromJson(e as Map<String, dynamic>))
      .toList()
  ..customerStats = json['customerStats'] == null
      ? null
      : CustomerStats.fromJson(json['customerStats'] as Map<String, dynamic>)
  ..topCustomers = (json['topCustomers'] as List<dynamic>?)
      ?.map((e) => TopCustomers.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetAllAnalyticsResponseToJson(
  GetAllAnalyticsResponse instance,
) => <String, dynamic>{
  'message': instance.message,
  'filters': instance.filters?.toJson(),
  'kpis': instance.kpis?.toJson(),
  'revenueTrend': instance.revenueTrend?.map((e) => e.toJson()).toList(),
  'paymentBreakdown': instance.paymentBreakdown
      ?.map((e) => e.toJson())
      .toList(),
  'topServices': instance.topServices?.map((e) => e.toJson()).toList(),
  'employeePerformance': instance.employeePerformance
      ?.map((e) => e.toJson())
      .toList(),
  'userPerformance': instance.userPerformance?.map((e) => e.toJson()).toList(),
  'customerStats': instance.customerStats?.toJson(),
  'topCustomers': instance.topCustomers?.map((e) => e.toJson()).toList(),
};
