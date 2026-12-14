import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_task/core/class/status_class.dart';
import 'package:http_task/core/class/storage_data_manager.dart';
import 'package:http_task/core/constant/app_keys.dart';
import 'package:http_task/core/helper_function/check_internet.dart';

class Crud extends GetxService {
  Future<Either<StatusClasses, dynamic>> getData({
    required String uri,
    Map<String, String>? headers,
    String? token,
  }) async {
    try {
      if (await checkInternet()) {
        final response = await http.get(
          Uri.parse(uri),
          headers:
              headers ??
              ServerHelper.getHeaders(
                requridNoToken: token != null,
                token: token,
              ),
        );
        print("Response status: ${response.statusCode}");
        log("kkkkkkkkkkkkkkkkkkkkk");
        log(response.body);
        if (response.statusCode == 200 || response.statusCode == 201) {
          //the data paesinf for servire
          return Right(response.body);
        }
        if (response.statusCode == 401) {
          // Navigator.loginScreen
        }

        final data = jsonDecode(response.body);
        if (data["message"] != null) {
          return Left(StatusClasses.getAnotherError(message: data["message"]));
        }
        return Left(StatusClasses.serverError);
      } else {
        return Left(StatusClasses.noInternet);
      }
    } catch (e) {
      return Left(StatusClasses.anotherError);
    }
  }

  //post
  // Future<Either<StatusClasses, String>> postData({
  //   required String uri,
  //   Map<String, String>? headers,
  //   String? token,
  //   required Map body,
  //   bool returnOnlyMessage = false,
  //   bool withStoreToken = false,
  // }) async {
  //   try {
  //     if (await checkInternet()) {
  //       final response = await http.post(
  //         body: body,
  //         Uri.parse(uri),
  //         headers:
  //             headers ??
  //             ServerHelper.getHeaders(
  //               requridNoToken: token != null,
  //               token: token,
  //             ),
  //       );
  //       print("Response llllllllllllllllllllllstatus: ${response.statusCode}");
  //       print(response.body);
  //       try {
  //         Map<String, dynamic> data = jsonDecode(response.body);
  //         if (response.statusCode == 200 || response.statusCode == 201) {
  //           if (withStoreToken) {
  //             await StoreDataManager().saveData(
  //               key: AppKeys.token,
  //               value: data["token"],
  //             );
  //             await StoreDataManager().setToken();
  //           }
  //           return returnOnlyMessage
  //               ? Right(data["message"])
  //               : Right(response.body);
  //         } else {
  //           return Left(
  //             StatusClasses.getAnotherError(message: data["message"]),
  //           );
  //         }
  //       } catch (e) {
  //         return Left(StatusClasses.getAnotherError(message: e.toString()));
  //       }
  //     } else {
  //       return Left(StatusClasses.noInternet);
  //     }
  //   } catch (e) {
  //     return Left(StatusClasses.anotherError);
  //   }
  // }

  Future<Either<StatusClasses, String>> postData({
    required String uri,
    Map<String, String>? headers,
    String? token,
    required Map<String, dynamic> body,
    bool returnOnlyMessage = false,
    bool withStoreToken = false,
  }) async {
    try {
      if (!await checkInternet()) {
        return Left(StatusClasses.noInternet);
      }

      final response = await http.post(
        Uri.parse(uri),
        headers:
            headers ??
            {'Content-Type': 'application/json', 'Accept': 'application/json'},
        body: jsonEncode(body),
      );

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE BODY: ${response.body}");

      // try {
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (withStoreToken) {
          await StoreDataManager().saveData(
            key: AppKeys.token,

            value: data["access_token"],
          );

          await StoreDataManager().setToken();
        }

        return returnOnlyMessage
            ? Right(data["message"] ?? "Success")
            : Right(response.body);
      }

      return Left(
        StatusClasses.getAnotherError(
          message: data["message"]?.toString() ?? response.body,
        ),
      );
    } catch (e) {
      return Left(StatusClasses.getAnotherError(message: e.toString()));
    }
  }

  ///delete
  Future<Either<StatusClasses, dynamic>> deleteData({
    required String uri,
    Map<String, String>? headers,
    String? token,
  }) async {
    try {
      if (await checkInternet()) {
        final response = await http.delete(
          Uri.parse(uri),
          headers:
              headers ??
              ServerHelper.getHeaders(
                requridNoToken: token != null,
                token: token,
              ),
        );
        print("Response status: ${response.statusCode}");
        print(response.body);
        if (response.statusCode == 200 ||
            response.statusCode == 201 ||
            response.statusCode == 204) {
          return Right(response.body);
        }

        if (response.statusCode == 401) {
          return Left(
            StatusClasses.getAnotherError(message: 'انتهت صلاحية تسجيل الدخول'),
          );
        }

        final data = jsonDecode(response.body);

        if (data["message"] != null) {
          return Left(
            StatusClasses.getAnotherError(message: data["message"].toString()),
          );
        }

        return Left(StatusClasses.serverError);
      } else {
        return Left(StatusClasses.noInternet);
      }
    } catch (e) {
      return Left(StatusClasses.anotherError);
    }
  }
}

class ServerHelper {
  static Map<String, String> getHeaders({
    bool requridNoToken = false,
    String? token,
  }) {
    return requridNoToken
        ? {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          }
        : {"Content-Type": "application/json", "Accept": "application/json"};
  }
}
