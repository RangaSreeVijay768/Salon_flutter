import 'package:json_annotation/json_annotation.dart';

part 'create_product_request.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateProductRequest {
  String? name;
  double? price;
  double? stock;
  String? description;
  String? userId;

  factory CreateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateProductRequestToJson(this);

  CreateProductRequest({this.userId, this.name, this.price, this.description, this.stock});
}
