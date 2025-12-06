import 'package:json_annotation/json_annotation.dart';

part 'create_record_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateRecordRequest {
  String? customerId;
  List<String?>? serviceId;
  List<String?>? employeeId;
  DateTime? date;
  double? amount;
  String? paymentStatus;
  String? paymentType;
  String? userId;

  factory CreateRecordRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateRecordRequestToJson(this);

  CreateRecordRequest({this.amount, this.date, this.paymentType, this.paymentStatus, this.customerId, this.employeeId, this.serviceId, this.userId});
}
