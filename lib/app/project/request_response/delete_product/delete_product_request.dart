import 'package:json_annotation/json_annotation.dart';

part 'delete_product_request.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteProductRequest {
  String? id;

  factory DeleteProductRequest.fromJson(Map<String, dynamic> json) =>
      _$DeleteProductRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteProductRequestToJson(this);

  DeleteProductRequest({this.id});
}
