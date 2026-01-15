import 'package:final_project/models/product_model.dart';
import 'package:flutter/material.dart';

@immutable
abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<ProductModel> result;
  SearchSuccess(this.result);
}

class SearchFailure extends SearchState {
  final String error;
  SearchFailure(this.error);
}