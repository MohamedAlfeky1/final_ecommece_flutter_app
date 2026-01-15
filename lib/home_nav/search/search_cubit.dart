import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/network/app_end_points.dart';
import '../../core/network/dio_helper.dart';
import '../../models/product_model.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  Future<void> searchProducts(String query) async {
    try {
      emit(SearchLoading());

      final Response response = await DioHelper.getResponse(
        endpoint: '${AppEndPoints.getAllProducts}/search?q=$query',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['products'];

        final List<ProductModel> products = data
            .map((item) => ProductModel.fromJson(item))
            .toList();

        if (products.isEmpty) {
          emit(SearchFailure("No products found for '$query'"));
        } else {
          emit(SearchSuccess(products));
        }
      } else {
        emit(SearchFailure(response.data.toString()));
      }
    } catch (e) {
      emit(SearchFailure("Something went wrong: ${e.toString()}"));
    }
  }
}