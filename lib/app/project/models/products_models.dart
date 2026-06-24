import 'package:freezed_annotation/freezed_annotation.dart';

part 'products_models.g.dart';

@JsonSerializable()
class ProductsModels {
  String? message;
  List<Products>? products;

  ProductsModels({this.message, this.products});

    factory ProductsModels.fromJson(Map<String, dynamic> json) =>
          _$ProductsModelsFromJson(json);

      Map<String, dynamic> toJson() => _$ProductsModelsToJson(this);

}

@JsonSerializable()
class Products {
  String? name;
  double? price;
  double? quantity;
  String? description;
  CreatedBy? createdBy;
  String? createdAt;
  String? updatedAt;
  String? id;

  Products(
      {this.name,
        this.price,
        this.quantity,
        this.description,
        this.createdBy,
        this.createdAt,
        this.updatedAt,
        this.id});

    factory Products.fromJson(Map<String, dynamic> json) =>
          _$ProductsFromJson(json);

      Map<String, dynamic> toJson() => _$ProductsToJson(this);

}

@JsonSerializable()
class CreatedBy {
  String? name;
  String? email;
  int? role;
  String? id;

  CreatedBy({this.name, this.email, this.role, this.id});

    factory CreatedBy.fromJson(Map<String, dynamic> json) =>
          _$CreatedByFromJson(json);

      Map<String, dynamic> toJson() => _$CreatedByToJson(this);

}
