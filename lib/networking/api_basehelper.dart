// ignore_for_file: unused_local_variable

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/networking/api_exceptions.dart';
import 'package:http/http.dart'
    as http;
import 'package:lcolink/pages/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../repository/auth_repository.dart';

class ApiBaseHelper {
  var responseJson;
  late BuildContext
      contexte;

  Future postWithoutToken(
      String url,
      Map<String, dynamic> body) async {
    try {
      var headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        "Access-Control-Allow-Origin": "*",
      };
      final response = await http.post(Uri.parse(url), body: jsonEncode(body), headers: headers);

      if (url == "signup") {
        if (response.statusCode == 400) {
          var jsonResponse = json.decode(response.body);
          showToast(jsonResponse["message"]);
        }
      }
      responseJson = _returnResponse(response);
    } catch (e) {
      print("Error : $e");
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future post(
      String url,
      body) async {
    var token =
        await AuthRepository.getUserToken();

    try {
      var headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Token': token,
      };

      final response = await http.post(Uri.parse(url),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Token': token,
          },
          body: jsonEncode(body));
      responseJson = _returnResponse(response);
    } catch (error) {
      print(error);
    }

    print('api post: ${jsonEncode(body)}');
    return responseJson;
  }

  Future
      getWithoutToken(String url) async {
    try {
      final response = await http.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      });
      responseJson = await _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future get(
      String url,
      BuildContext context) async {
    contexte =
        context;
    try {
      var token = await AuthRepository.getUserToken();
      //print(token);
      final response = await http.get(Uri.parse(url), headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Token': token, //'x4TzhGs6cxIVgg9sfImM',
        'Connection': 'keep-alive'
        //'Authorization': "Basic $token"
      });
      responseJson = await _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future put(
      String url,
      dynamic body) async {
    try {
      final response = await http.put(Uri.parse(url), body: body);
      responseJson = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  Future
      delete(String url) async {
    var apiResponse;
    try {
      final response = await http.delete(Uri.parse(url));
      apiResponse = _returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return apiResponse;
  }

  uploadFileToServer(
      url,
      File imagePath,
      {iswithtoken}) async {
    String
        responseJson;
    var request =
        http.MultipartRequest("POST", Uri.parse(url));

    if (iswithtoken ==
        true) {
      var token = await AuthRepository.getUserToken();
      request.headers.addAll({
        'Token': token
      });
    }

    request.files.add(await http.MultipartFile.fromPath('image',
        imagePath.path));
    var response =
        await request.send();
    var responseData =
        await response.stream.toBytes();
    responseJson =
        String.fromCharCodes(responseData);
    print(responseJson);
    return json.decode(responseJson);
  }

  dynamic
      _returnResponse(http.Response response) async {
    final Future<SharedPreferences>
        prefs0 =
        SharedPreferences.getInstance();
    print(response.statusCode);
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(response.body.toString());
        //print(responseJson);
        return responseJson;
      case 201:
        var responseJson = json.decode(response.body.toString());
        //print(responseJson);
        return responseJson;
      case 404:
        //showToast("Bad Request..");
        throw BadRequestException(response.body.toString());
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
        _navigateToLoginPage(contexte);
        showToast("Unauthorized... Please Login!....");
        throw UnauthorisedException(response.body.toString());
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException('Error occured while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }

// Function to navigate to the login page
}

void _navigateToLoginPage(
    context) {
  // Replace this with your actual navigation logic to the login page
  // Example:
  print(
      context);
  Navigator
      .pushReplacement(
    context!,
    MaterialPageRoute(builder: (context) => LoginPage()),
  );
}
