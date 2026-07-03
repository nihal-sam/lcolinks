import 'package:lcolink/networking/api_basehelper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final ApiBaseHelper
      _apiBaseHelper =
      ApiBaseHelper();

  getCompanycode(
      baseUrl,
      request) async {
    var response = await _apiBaseHelper.getWithoutToken(baseUrl +
        "company/" +
        request);
    return response;
  }

  login(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.postWithoutToken(baseUrl + "/api/login", requestBody);
    return response;
  }

  otpVerification(
      requestBody) async {
    var response =
        await _apiBaseHelper.postWithoutToken("verify", requestBody);
    return response;
  }

  signup(
      requestBody) async {
    var response =
        await _apiBaseHelper.postWithoutToken("signup", requestBody);
    return response;
  }

  //SharedPreference
  Future<void> persistToken(
      int token,
      name,
      mobile,
      email,
      userImage) async {
    SharedPreferences
        preferences =
        await SharedPreferences.getInstance();
    preferences.setInt('userid',
        token);
    preferences.setString('name',
        name);
    preferences.setString('phone',
        mobile);
    preferences.setString('email',
        email);
    preferences.setString('userImage',
        userImage);
    return;
  }

  static getUserToken() async {
    SharedPreferences
        preferences =
        await SharedPreferences.getInstance();
    return preferences.getString("authtoken");
  }

  Future<void>
      deleteToken() async {
    SharedPreferences
        preferences =
        await SharedPreferences.getInstance();
    await preferences.clear();
    return;
  }

  Future<bool>
      hasToken() async {
    SharedPreferences
        preferences =
        await SharedPreferences.getInstance();

    if (preferences.getInt("userid") !=
        null) {
      return true;
    } else {
      return false;
    }
  }
}
