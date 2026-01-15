import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../home_nav/home/categories_cubit.dart';
import '../../home_nav/home/categories_state.dart';
import '../../widget/product_card.dart';

class ProductsList extends StatelessWidget {
  final String categoryName;

  const ProductsList({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoriesCubit()..getProductsByCategory(categoryName: categoryName),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),

          title: Text(
            categoryName.toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 21),
          ),
          centerTitle: true,
          scrolledUnderElevation: 0.0,
          surfaceTintColor: Colors.transparent,
        ),
        body: BlocBuilder<CategoriesCubit, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            else if (state is CategoryProductsSuccess) {
              final products = state.products;

              if (products.isEmpty) {
                return const Center(child: Text("No products found"));
              }
              return GridView.builder(
                padding: const EdgeInsets.all(10.0),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    productId: product['id'] ?? 0,
                    image: product['thumbnail'] ?? '',
                    title: product['title'] ?? 'No Title',
                    price: product['price'].toString(),
                    rating: product['rating'] ?? 0.0,
                  );
                },
              );
            }

            else if (state is CategoriesFailure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 40),
                    const SizedBox(height: 10),
                    Text(state.error),
                    TextButton(
                      onPressed: () {
                        context.read<CategoriesCubit>().getProductsByCategory(categoryName: categoryName);
                      },
                      child: const Text("Try Again"),
                    )
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}