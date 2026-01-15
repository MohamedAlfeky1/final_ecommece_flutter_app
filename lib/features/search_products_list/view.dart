import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../home_nav/search/search_cubit.dart';
import '../../home_nav/search/search_state.dart';
import '../../widget/product_card.dart';

class SearchProductsList extends StatefulWidget {
  final String searchQuery;
  const SearchProductsList({super.key, required this.searchQuery});

  @override
  State<SearchProductsList> createState() => _ProductsListState();
}

class _ProductsListState extends State<SearchProductsList> {
  late TextEditingController _searchController;
  late String _currentQuery;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery);
    _currentQuery = widget.searchQuery;
  }

  void _goBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit()..searchProducts(widget.searchQuery),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15.0,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: _goBack,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          return Container(
                            height: 45,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: TextField(
                              controller: _searchController,
                              textInputAction: TextInputAction.search,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                              decoration: InputDecoration(
                                hintText: "Search for products...",
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                filled: true,
                                fillColor: Colors.grey[200],
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                              ),

                              onSubmitted: (query) {
                                if (query.isNotEmpty) {
                                  setState(() {
                                    _currentQuery = query;
                                  });
                                  context.read<SearchCubit>().searchProducts(
                                    query,
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),


              Expanded(
                child: BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, state) {
                    if (state is SearchLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is SearchFailure) {
                      return Center(child: Text(state.error));
                    } else if (state is SearchSuccess) {
                      if (state.result.isEmpty) {
                        return Center( // وضعنا كل شيء في Center
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center, // محاذاة العناصر في المنتصف عمودياً
                            children: [
                              Lottie.asset(
                                'assets/json/no_data.json',
                                width: 200, // قللت الحجم قليلاً ليكون متناسقاً
                                height: 200, // يفضل تحديد الطول أيضاً لضمان حجز المساحة
                                fit: BoxFit.contain,
                                // إضافة هذا الجزء لتتأكد إذا كان هناك خطأ في التحميل
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.error, color: Colors.red, size: 50);
                                },
                              ),
                              const SizedBox(height: 20), // مسافة بين الصورة والنص
                              Text(
                                "No products found for '$_currentQuery'",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                              vertical: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    text: 'Results for ',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '" $_currentQuery "',
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  "${state.result.length} Results Found",
                                  style: const TextStyle(
                                    color: Color(0xFF5C61F4),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: GridView.builder(
                              padding: const EdgeInsets.all(15),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 17,
                                    mainAxisSpacing: 20,
                                    childAspectRatio: 0.6,
                                  ),
                              itemCount: state.result.length,
                              itemBuilder: (context, index) {
                                final product = state.result[index];
                                return ProductCard(
                                  productId: product.id,
                                  addButon: true,
                                  image: product.image,
                                  title: product.title,
                                  price: product.price.toString(),
                                  rating: product.rating,
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
