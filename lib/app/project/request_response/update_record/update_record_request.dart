import 'package:basic/app/project/request_response/create_record/create_record_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_record_request.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateRecordRequest {
  String? id;
  String? customerId;
  List<String?>? serviceId;
  List<String?>? employeeId;
  List<ProductList>? productList;
  DateTime? date;
  double? amount;
  String? paymentStatus;
  String? paymentType;

  factory UpdateRecordRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateRecordRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateRecordRequestToJson(this);

  UpdateRecordRequest({this.id, this.amount, this.serviceId, this.employeeId, this.customerId, this.productList, this.paymentType, this.paymentStatus, this.date});
}
