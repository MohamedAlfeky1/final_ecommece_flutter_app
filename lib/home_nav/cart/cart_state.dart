import 'package:flutter/material.dart';

@immutable
abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final List<dynamic> cartItems;
  final double totalPrice;
  final int totalQuantity;
  final int cartId;

  CartSuccess({
    required this.cartItems,
    required this.totalPrice,
    required this.totalQuantity,
    required this.cartId,
  });
}

class CartFailure extends CartState {
  final String error;
  CartFailure(this.error);
}