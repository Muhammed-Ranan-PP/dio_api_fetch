import 'package:dio_api/bloc/product_bloc.dart';
import 'package:dio_api/bloc/product_event.dart';
import 'package:dio_api/bloc/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio_api/screens/product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(GetProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Review')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              onSubmitted: (value) {
                context.read<ProductBloc>().add(SearchProducts(value));
              },
              controller: searchController,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    searchController.clear();
                    context.read<ProductBloc>().add(GetProducts());
                  },
                  icon: Icon(Icons.clear),
                ),
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is ProductLoaded) {
                  return ListView.builder(
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final product = state.products[index];
                      return ListTile(
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsScreen(id: product.id),
                            ),
                          );
                        },
                        leading: Image.network(product.thumbnail),
                        title: Text(product.title),
                        subtitle: Text("₹${product.price}"),
                      );
                    },
                  );
                }
                if (state is ProductError) {
                  return Center(child: Text("Failed to Load Products"));
                }
                return Center(child: Text("Please wait"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
