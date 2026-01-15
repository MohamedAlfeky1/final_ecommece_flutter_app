import 'package:flutter/material.dart';

@immutable
abstract class CategoriesState {}

class CategoriesInitial extends CategoriesState {}

class CategoriesLoading extends CategoriesState {}

class CategoriesSuccess extends CategoriesState {
  final List<String> categories;
  CategoriesSuccess(this.categories);
}

class CategoryProductsSuccess extends CategoriesState {
  final List<dynamic> products;
  CategoryProductsSuccess(this.products);
}

class CategoriesFailure extends CategoriesState {
  final String error;
  CategoriesFailure(this.error);
}