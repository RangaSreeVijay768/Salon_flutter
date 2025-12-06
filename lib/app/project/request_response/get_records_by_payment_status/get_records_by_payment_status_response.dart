import 'package:json_annotation/json_annotation.dart';

part 'get_records_by_payment_status_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRecordsByPaymentStatusResponse {

  factory GetRecordsByPaymentStatusResponse.fromJson(
      Map<String, dynamic> json) =>
      _$GetRecordsByPaymentStatusResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetRecordsByPaymentStatusResponseToJson(this);

  GetRecordsByPaymentStatusResponse();
}
