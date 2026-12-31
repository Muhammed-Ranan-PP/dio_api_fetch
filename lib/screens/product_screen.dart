import 'package:dio_api/bloc/product_bloc.dart';
import 'package:dio_api/bloc/product_event.dart';
import 'package:dio_api/bloc/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsScreen extends StatefulWidget {
  final int id;

  const ProductDetailsScreen({super.key, required this.id});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(GetProductDetails(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is ProductDetailsLoaded) {
            final product = state.product;

            return SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(product.thumbnail, height: 220),
                  SizedBox(height: 16),
                  Text(
                    product.title,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text('₹${product.price}', style: TextStyle(fontSize: 20)),
                  SizedBox(height: 10),
                  Text(product.description),
                  SizedBox(height: 10),
                  Text('Brand: ${product.brand ?? "Not available"}'),
                  Text('Category: ${product.category}'),
                  Text('Rating: ${product.rating}'),
                  Text('Stock: ${product.stock}'),
                ],
              ),
            );
          }

          if (state is ProductError) {
            return Center(child: Text('Failed to load product'));
          }

          return Center(child: Text('Loading product...'));
        },
      ),
    );
  }
}
