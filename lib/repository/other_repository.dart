import 'package:lcolink/networking/api_basehelper.dart';

class OtherRepository {
  final ApiBaseHelper
      _apiBaseHelper =
      ApiBaseHelper();

  getHomedata(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/homedata", context);
    return response;
  }

  getSearchdata(
      baseUrl,
      pattern,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/customers/search/" + pattern, context);
    return response;
  }

  getListCust(
      baseUrl,
      title,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/customers/" + title, context);
    return response;
  }

  getAllCust(
      baseUrl,
      context,
      status,
      payment,
      search) async {
    print(search);
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/adv-search?search=" + search + "&status=" + status + "&payment=" + payment, context);
    return response;
  }

  getCompType(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/comp_type", context);
    return response;
  }

  getComp(
      baseUrl,
      context,
      id) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/compliant/" + id, context);
    return response;
  }

  getCustDet(
      baseUrl,
      id,
      context) async {
    var response =
        await _apiBaseHelper.get('$baseUrl/api/customer/$id', context);
    return response;
  }

  getPendDet(
      baseUrl,
      id,
      context) async {
    var response =
        await _apiBaseHelper.get('$baseUrl/api/customer/pendings/$id', context);
    return response;
  }

  complaintAdd(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.post("$baseUrl/api/compliant", requestBody);
    return response;
  }

  complaintSts(
      baseUrl,
      requestBody,
      id) async {
    var response =
        await _apiBaseHelper.post("$baseUrl/api/compliant/$id", requestBody);
    return response;
  }

  getTechnician(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/users/t", context);
    return response;
  }

  getUser(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/users/", context);
    return response;
  }

  pay(
      baseUrl,
      requestBody,
      id) async {
    print(baseUrl +
        "/api/customer/payment/$id");
    var response =
        await _apiBaseHelper.post("$baseUrl/api/customer/payment/$id", requestBody);
    return response;
  }

  getWall(
      baseUrl,
      id,
      context) async {
    print(baseUrl +
        "/api/wallet$id");
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/wallet$id", context);
    return response;
  }

  wallPay(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.post(baseUrl + "/api/wallet", requestBody);
    return response;
  }

  billInfo(
      baseUrl,
      id,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/bill/$id", context);
    return response;
  }

  billReverse(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.post(baseUrl + "/api/bill-reverse", requestBody);
    return response;
  }

  grouppay(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.post("$baseUrl/api/group-pay", requestBody);
    return response;
  }

  quickpay(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.post("$baseUrl/api/quick-pay", requestBody);
    return response;
  }

  getStreet(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/streets", context);
    return response;
  }

  getCode(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/last_ccode", context);
    return response;
  }

  getDoor(
      baseUrl,
      no,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/last_dcode/" + no, context);
    return response;
  }

  customerAdd(
      baseUrl,
      requestBody) async {
    print(requestBody);
    print("$baseUrl/api/customer");
    var response =
        await _apiBaseHelper.post("$baseUrl/api/customer", requestBody);
    return response;
  }

  customerRequest(
      baseUrl,
      requestBody) async {
    print("$baseUrl/api/request");

    var response =
        await _apiBaseHelper.post("$baseUrl/api/request", requestBody);
    return response;
  }

  reqUpdate(
      baseUrl,
      id,
      requestBody) async {
    var response =
        await _apiBaseHelper.post(baseUrl + "/api/request/$id", requestBody);
    return response;
  }

  getCollArea(
      baseUrl,
      period,
      context) async {
    print(baseUrl +
        "/api/adm/col/area?period=" +
        period);
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/adm/collection/area?period=" + period, context);
    return response;
  }

  getCollCard(
      baseUrl,
      period,
      context) async {
    print(baseUrl +
        "/api/adm/col/card?period=" +
        period);
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/adm/collection/card?period=" + period, context);
    return response;
  }

  getCollMso(
      baseUrl,
      period,
      context) async {
    print(baseUrl +
        "/api/adm/col/mso?period=" +
        period);
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/adm/collection/mso?period=" + period, context);
    return response;
  }

  getClosed(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/acc_closed", context);
    return response;
  }

  getMSO(
      baseUrl,
      context) async {
    var response =
        await _apiBaseHelper.get(baseUrl + "/api/mso", context);
    return response;
  }

  changepswd(
      baseUrl,
      requestBody) async {
    var response =
        await _apiBaseHelper.post(baseUrl + "/api/changepassword", requestBody);
    return response;
  }
}
