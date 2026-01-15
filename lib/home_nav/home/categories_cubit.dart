import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/app_end_points.dart';
import '../../core/network/dio_helper.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());

  Future<void> getCategories() async {
    try {
      emit(CategoriesLoading());
      final Response response = await DioHelper.getResponse(
        endpoint: AppEndPoints.getAllCategories,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final List<String> categories = data.map((item) => item.toString()).toList();
        emit(CategoriesSuccess(categories));
      } else {
        emit(CategoriesFailure("Error: ${response.statusCode}"));
      }
    } catch (e) {
      emit(CategoriesFailure(e.toString()));
    }
  }

  Future<void> getProductsByCategory({required String categoryName}) async {
    try {
      emit(CategoriesLoading());

      final String endpointPath = "${AppEndPoints.getProductsByCategory}/$categoryName";

      final Response response = await DioHelper.getResponse(
        endpoint: endpointPath,
      );

      if (response.statusCode == 200) {
        final List<dynamic> products = response.data['products'];

        emit(CategoryProductsSuccess(products));
      } else {
        emit(CategoriesFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(CategoriesFailure(e.message ?? e.toString()));
    } catch (e) {
      emit(CategoriesFailure(e.toString()));
    }
  }
}