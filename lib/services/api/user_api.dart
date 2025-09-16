import 'dart:convert';
import 'dart:io';

import 'package:aplikasi_absensi/models/regist_user_model.dart';
import 'package:aplikasi_absensi/services/api/endpoint/api_endpoint.dart';
import 'package:aplikasi_absensi/services/local/shared_prefs.dart';
import 'package:http/http.dart' as http;

class AuthenticationAPIUser {
  static Future<RegisterUserModel> registerUser({
    required String name,
    required String email,
    required String password,
    required String jenisKelamin,
    required File profilePhoto,
    required int batchId,
    required int trainingId,
  }) async {
    final url = Uri.parse(ApiEndpoint.register);

    // baca file foto → base64
    final readImage = profilePhoto.readAsBytesSync();
    final b64 = base64Encode(readImage);

    // tambahkan prefix supaya sama kayak Postman
    final imageWithPrefix = "data:image/png;base64,$b64";

    // body request
    final response = await http.post(
      url,
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
        "jenis_kelamin": jenisKelamin,
        "profile_photo": imageWithPrefix,
        "batch_id": batchId.toString(),
        "training_id": trainingId.toString(),
      }),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return RegisterUserModel.fromJson(json.decode(response.body));
    } else {
      final error = json.decode(response.body);
      throw Exception(error["message"] ?? "Failed to Register");
    }
  }

  static Future<RegisterUserModel> loginUser({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(ApiEndpoint.login);
    final response = await http.post(
      url,
      body: {"email": email, "password": password},
      headers: {"Accept": "application/json"},
    );
    if (response.statusCode == 200) {
      final data = RegisterUserModel.fromJson(json.decode(response.body));
      await PreferenceHandler.saveToken(data.data?.token ?? "");
      await PreferenceHandler.saveLogin();

      final userId = data.data?.user?.id;
      if (userId != null) {
        await PreferenceHandler.saveUserId(userId);
        print("UserId saved: $userId");
      } else {
        print("UserId tidak ada di response");
      }

      return data;
    } else {
      final error = json.decode(response.body);
      throw Exception(error["message"] ?? "Something went wrong");
    }
  }

  static Future<GetUserModels> getProfile() async {
    final url = Uri.parse(ApiEndpoint.profile);
    final token = await PreferenceHandler.getToken();
    final response = await http.get(
      url,
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );
    if (response.statusCode == 200) {
      return GetUserModels.fromJson(json.decode(response.body));
    } else {
      final error = json.decode(response.body);
      throw Exception(error["message"] ?? "Get data is not valid");
    }
  }
}

class GetUserModels {
}
