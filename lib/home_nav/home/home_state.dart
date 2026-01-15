import 'package:flutter/material.dart';

import '../../models/product_model.dart';


@immutable
abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;
  ProductsSuccess(this.products);
}

class SingleProductSuccess extends ProductsState {
  final ProductModel product;
  SingleProductSuccess(this.product);
}

class ProductsFailure extends ProductsState {
  final String error;
  ProductsFailure(this.error);
}
