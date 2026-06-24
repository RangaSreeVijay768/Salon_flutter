import 'package:json_annotation/json_annotation.dart';

part 'update_product_response.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateProductResponse {

  factory UpdateProductResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProductResponseToJson(this);

  UpdateProductResponse();
}
