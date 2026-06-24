import 'package:basic/app/project/models/products_models.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_products_response.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllProductsResponse extends ProductsModels{

  factory GetAllProductsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllProductsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllProductsResponseToJson(this);

  GetAllProductsResponse();
}
