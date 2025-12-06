import 'package:json_annotation/json_annotation.dart';

part 'get_records_by_payment_status_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRecordsByPaymentStatusRequest {

  factory GetRecordsByPaymentStatusRequest.fromJson(
      Map<String, dynamic> json) =>
      _$GetRecordsByPaymentStatusRequestFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetRecordsByPaymentStatusRequestToJson(this);

  GetRecordsByPaymentStatusRequest();
}
