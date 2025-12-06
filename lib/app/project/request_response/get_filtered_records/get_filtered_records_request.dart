import 'package:json_annotation/json_annotation.dart';

part 'get_filtered_records_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetFilteredRecordsRequest {
  String? date;
  String? startDate;
  String? endDate;
  String? paymentType;
  String? serviceId;
  String? employeeId;
  String? customerId;
  String? userId;

  factory GetFilteredRecordsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetFilteredRecordsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetFilteredRecordsRequestToJson(this);

  GetFilteredRecordsRequest({this.serviceId, this.date, this.userId, this.customerId, this.employeeId, this.paymentType, this.endDate, this.startDate});
}
