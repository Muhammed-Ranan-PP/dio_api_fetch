abstract class ProductEvent {}
class GetProducts extends ProductEvent{}
class SearchProducts extends ProductEvent{
  String query;
  SearchProducts(this.query);
}
class GetProductDetails extends ProductEvent{
  int id;
  GetProductDetails(this.id);
}