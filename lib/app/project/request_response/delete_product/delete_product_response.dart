import 'package:json_annotation/json_annotation.dart';

part 'delete_product_response.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteProductResponse {

  factory DeleteProductResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteProductResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteProductResponseToJson(this);

  DeleteProductResponse();
}
