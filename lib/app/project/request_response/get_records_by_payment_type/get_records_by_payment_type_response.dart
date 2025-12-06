import 'package:json_annotation/json_annotation.dart';

part 'get_records_by_payment_type_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRecordsByPaymentTypeResponse {

  factory GetRecordsByPaymentTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$GetRecordsByPaymentTypeResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetRecordsByPaymentTypeResponseToJson(this);

  GetRecordsByPaymentTypeResponse();
}
