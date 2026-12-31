import 'package:dio_api/models/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState{}
class ProductLoading extends ProductState{}
class ProductLoaded extends ProductState{
  List<ProductModel>products;
  ProductLoaded(this.products);
}
class ProductDetailsLoaded extends ProductState{
  ProductModel product;
  ProductDetailsLoaded(this.product);
}
class ProductError extends ProductState{}