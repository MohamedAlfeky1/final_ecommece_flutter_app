import 'package:dio/dio.dart';
import 'package:final_project/core/network/app_end_points.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/network/dio_helper.dart';
import '../../models/product_model.dart';
import 'home_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());

  Future<void> getProducts() async {
    try {
      emit(ProductsLoading());
      const String targetEndpoint = AppEndPoints.getAllProducts;
      final Response response = await DioHelper.getResponse(
        endpoint: '$targetEndpoint/?limit=10',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['products'];

        final List<ProductModel> products = data
            .map((json) => ProductModel.fromJson(json))
            .toList();

        emit(ProductsSuccess(products));
      } else {
        emit(ProductsFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(ProductsFailure(e.message ?? ''));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }


}

class PopularCubit extends Cubit<ProductsState> {
  PopularCubit() : super(ProductsInitial());
  Future<void> getPopularProducts() async {
    try {
      emit(ProductsLoading());
      final Response response = await DioHelper.getResponse(
        endpoint: AppEndPoints.getPopularProducts,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['products'];
        final List<ProductModel> products = data
            .map((json) => ProductModel.fromJson(json))
            .toList();
        emit(ProductsSuccess(products));
      }
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }
}

class SingleProductCubit extends Cubit<ProductsState> {
  SingleProductCubit() : super(ProductsInitial());

  Future<void> getSingleProduct(int productId) async {
    try {
      emit(ProductsLoading());
      final Response response = await DioHelper.getResponse(
        endpoint: '${AppEndPoints.getAllProducts}/$productId',
      );

      if (response.statusCode == 200) {
        final ProductModel product = ProductModel.fromJson(response.data);
        emit(SingleProductSuccess(product));
      } else {
        emit(ProductsFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(ProductsFailure(e.message ?? ''));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }
}
