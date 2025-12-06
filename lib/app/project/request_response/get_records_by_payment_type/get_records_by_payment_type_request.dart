import 'package:json_annotation/json_annotation.dart';

part 'get_records_by_payment_type_request.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRecordsByPaymentTypeRequest {

  factory GetRecordsByPaymentTypeRequest.fromJson(Map<String, dynamic> json) =>
      _$GetRecordsByPaymentTypeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetRecordsByPaymentTypeRequestToJson(this);

  GetRecordsByPaymentTypeRequest();
}
