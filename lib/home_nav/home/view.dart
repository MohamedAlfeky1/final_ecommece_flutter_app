import 'package:final_project/features/product_details/view.dart';
import 'package:final_project/home_nav/home/home_cubit.dart';
import 'package:final_project/home_nav/home/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/resources/app_colors.dart';
import '../../features/product_List/view.dart';
import '../../features/search_products_list/view.dart';
import '../../widget/carousel_section.dart';
import '../../widget/category_item.dart';
import '../../widget/product_card.dart';
import 'categories_cubit.dart';
import 'categories_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> imgList = [
    "assets/images/banner-1.webp",
    "assets/images/banner-2.webp",
    "assets/images/banner-3.webp",
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductsCubit()..getProducts()),
        BlocProvider(create: (context) => PopularCubit()..getPopularProducts()),
        BlocProvider(create: (context) => CategoriesCubit()..getCategories()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 20,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: AppColor.greyColor300,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.grey,
                          size: 35,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello!",
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                          Text(
                            "Emilys",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.notifications,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[100],
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Colors.transparent),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: AppColor.primary),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      hintText: "Search",
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    ),
                    textInputAction: TextInputAction.search,
                    onSubmitted: (query) {
                      if (query.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                SearchProductsList(searchQuery: query),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 15),

                  BlocBuilder<CategoriesCubit, CategoriesState>(
                    builder: (context, state) {
                      if (state is CategoriesSuccess) {
                        return SizedBox(
                          height: 40,
                          child: ListView.builder(
                            itemCount: state.categories.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final category = state.categories[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 7.0),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => ProductsList(
                                          categoryName: category.toString(),
                                        ),
                                      ),
                                    );
                                  },
                                  child: CategoryItem(
                                    CategoryName: category.toString(),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      } else if (state is ProductsFailure) {
                        return const Center(child: CircularProgressIndicator());
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                  const SizedBox(height: 15),
                  CarouselSection(imgList: imgList),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Features",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SearchProductsList(searchQuery: ""),
                            ),
                          );
                        },
                        child: Text(
                          "See All",
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColor.primary,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  BlocBuilder<ProductsCubit, ProductsState>(
                    builder: (context, state) {
                      if (state is ProductsSuccess) {
                        return SizedBox(
                          height: 245,
                          child: ListView.builder(
                            itemCount: state.products.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final product = state.products[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProductDetails(
                                          productId: product.id,
                                        ),
                                      ),
                                    );
                                  },
                                  child: ProductCard(
                                    productId:  product.id,
                                    image: product.image,
                                    title: product.title,
                                    price: product.price.toString(),
                                    rating: product.rating,

                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      } else if (state is ProductsFailure) {
                        return Center(child: Text(state.error));
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Most Popular",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColor.primary,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  BlocBuilder<PopularCubit, ProductsState>(
                    builder: (context, state) {
                      if (state is ProductsSuccess) {
                        return SizedBox(
                          height: 245,
                          child: ListView.builder(
                            itemCount: state.products.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              final product = state.products[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProductDetails(
                                          productId: product.id,
                                        ),
                                      ),
                                    );
                                  },
                                  child: ProductCard(
                                    productId:  product.id,
                                    image: product.image,
                                    title: product.title,
                                    price: product.price.toString(),
                                    rating: product.rating,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      } else if (state is ProductsFailure) {
                        return Center(child: Text(state.error));
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
