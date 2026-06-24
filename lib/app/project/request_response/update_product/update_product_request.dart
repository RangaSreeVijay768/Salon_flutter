import 'package:json_annotation/json_annotation.dart';

part 'update_product_request.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateProductRequest {
  String? id;
  String? name;
  double? price;
  double? quantity;
  String? description;

  factory UpdateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProductRequestToJson(this);

  UpdateProductRequest({this.description, this.quantity, this.price, this.name, this.id});
}
