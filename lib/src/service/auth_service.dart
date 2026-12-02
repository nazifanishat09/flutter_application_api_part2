// import 'package:dio/dio.dart';
// import 'package:flutter_application_api_part2/src/config/app_config.dart';
// import 'package:flutter_application_api_part2/src/model/models/login_model.dart';

// class AuthService {
//   final Dio dio = Dio(
//     BaseOptions(
//       baseUrl: baseUrl,
//       headers: {
//         'Content-Type': 'application/json',
//       },
//     ),
//   );

//   Future<LoginModel> login({
//     required String username,
//     required String password,
//   }) async {
//     try {
//       final response = await dio.post(
//         '/auth/login',
//         data: {
//           'username': username,
//           'password': password,
//         },
//       );

//       return LoginModel.fromJson(response.data);
//     } on DioException catch (e) {
//       final message = e.response?.data is Map
//           ? e.response?.data['message']
//           : null;

//       throw Exception(message ?? 'Something went wrong');
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:flutter_application_api_part2/src/config/app_config.dart';
import 'package:flutter_application_api_part2/src/model/models/login_model.dart';

class AuthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: BaseUrl,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<LoginModel> login(String username, String password, ) async {
    try {
      final res = await _dio.post(
        '/auth/login',
        data: {"username": username, "password": password},
      );

      return LoginModel.fromJson(res.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
