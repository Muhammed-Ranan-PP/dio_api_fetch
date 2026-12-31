import 'package:dio_api/bloc/product_event.dart';
import 'package:dio_api/bloc/product_state.dart';
import 'package:dio_api/service/product_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductService productService;

  ProductBloc(this.productService) : super(ProductInitial()) {
    on<GetProducts>((event, emit) async {
      emit(ProductLoading());

      try {
        final products = await productService.getProducts();

        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError());
      }
    });

    on<SearchProducts>((event, emit) async {
      emit(ProductLoading());

      try {
        final products = await productService.searchProducts(event.query);

        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError());
      }
    });

    on<GetProductDetails>((event, emit) async {
      emit(ProductLoading());

      try {
        final product = await productService.getProductDetails(event.id);

        emit(ProductDetailsLoaded(product));
      } catch (e) {
        emit(ProductError());
      }
    });
  }
}
