import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/network/app_end_points.dart';
import '../../core/network/dio_helper.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  List<dynamic> _currentCartItems = [];
  double _currentTotalPrice = 0;
  int _currentCartId = 0;

  Future<void> getCart() async {
    try {
      emit(CartLoading());

      final Response response = await DioHelper.getResponse(
        endpoint: AppEndPoints.getCarts,
      );

      if (response.statusCode == 200) {
        final List<dynamic> carts = response.data['carts'];

        if (carts.isNotEmpty) {
          final Map<String, dynamic> myCart = carts[0];
          _currentCartItems = List<dynamic>.from(myCart['products']);
          _currentTotalPrice = (myCart['total'] as num).toDouble();
          _currentCartId = myCart['id'];

          emit(CartSuccess(
            cartId: _currentCartId,
            cartItems: _currentCartItems,
            totalPrice: _currentTotalPrice,
            totalQuantity: myCart['totalQuantity'],
          ));
        } else {
          emit(CartInitial());
        }
      } else {
        emit(CartFailure("Failed to load cart"));
      }
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }

  Future<void> addToCart({required int productId}) async {
    try {
      final Response response = await DioHelper.postResponse(
        endpoint: AppEndPoints.addToCart,
        data: {
          "userId": 5,
          "products": [
            {
              "id": productId,
              "quantity": 1,
            }
          ]
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = response.data;

        final List<dynamic> newProducts = data['products'];
        final double newProductsTotal = (data['total'] as num).toDouble();

        _currentCartItems.addAll(newProducts);

        _currentTotalPrice = _currentTotalPrice + newProductsTotal;

        emit(CartSuccess(
          cartId: data['id'],
          cartItems: List.from(_currentCartItems),
          totalPrice: _currentTotalPrice,
          totalQuantity: _currentCartItems.length,
        ));

      } else {
        emit(CartFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(CartFailure(e.message ?? e.toString()));
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }
}