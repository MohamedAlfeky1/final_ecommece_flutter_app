import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import '../../core/network/app_end_points.dart';
import '../../core/network/dio_helper.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> userLogin() async {
    if (!formKey.currentState!.validate()) return;

    emit(LoginLoading());

    try {
      final Response response = await DioHelper.postResponse(
        endpoint: AppEndPoints.login,
        data: {
          'username': usernameController.text,
          'password': passwordController.text,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;

        emit(LoginSuccess(
          token: data['accessToken'] ?? "",
          userId: data['id'],
        ));
      } else {
        emit(LoginFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      emit(LoginFailure(e.message ?? e.toString()));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}