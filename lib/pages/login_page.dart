import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/pages/code_page.dart';
import 'package:lcolink/pages/home_screen.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lcolink/custom_drawer/common.dart';
import '../repository/auth_repository.dart';

class LoginPage
    extends StatefulWidget {
  LoginPage(
      {Key? key,
      this.title})
      : super(key: key);

  final String?
      title;
  @override
  _LoginPageState createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {
  final AuthRepository
      _authRepository =
      AuthRepository();
  final _noController =
      TextEditingController();
  final _passwordController =
      TextEditingController();
  bool
      passwordVisible =
      false;
  String?
      curl;
  String?
      code;
  String?
      cable;
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  @override
  void
      initState() {
    super.initState();
    getDetails();
    passwordVisible =
        true;
  }

  Future<Map<String, String?>>
      getDetails() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      code = prefs.getString('code');
      cable = prefs.getString('cable');
    });
    print('cable-----$cable');
    print('curl-----$curl');
    print('code-----$code');
    return {
      'code': code,
      'cable': cable,
      'curl': curl
    };
  }

  Widget
      _backButton() {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CodePage()),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: <Widget>[
            Container(
              padding: EdgeInsets.only(left: 0, top: 10, bottom: 10),
              child: Icon(Icons.keyboard_arrow_left, color: Colors.black),
            ),
            Text('Back', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500))
          ],
        ),
      ),
    );
  }

  bool
      isLoading =
      false;
  Widget
      _submitButton() {
    return Container(
      width: MediaQuery.of(context).size.width / 3.5,
      //padding: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: Colors.grey.shade200, offset: Offset(2, 4), blurRadius: 5, spreadRadius: 2)
          ],
          gradient: const LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [
            Color.fromRGBO(255, 208, 0, 1),
            Color.fromRGBO(255, 216, 0, 1)
          ])),
      child: MaterialButton(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Visibility(
              visible: !isLoading,
              child: Text(
                'Login',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            Visibility(
              visible: isLoading,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 1.0,
              ),
            ),
          ],
        ),
        onPressed: () async {
          setState(() {
            isLoading = true;
          });
          final mobile = _noController.text;
          final password = _passwordController.text;
          loginDet(mobile, password);
        },
      ),
    );
  }

  loginDet(
      mobile,
      password) async {
    try {
      var requestBody = {
        "mobile": mobile,
        "password": password
      };
      print(curl);
      var response = await _authRepository.login(curl, requestBody);
      //showToast(response["message"]);
      print(response);
      setState(() {
        isLoading = false;
      });
      if (response["data"]["email"] == null || response["data"]["email"] == '') {
        saveDetails(response["data"]["empid"], response["data"]["authtoken"], response["data"]["image"], '-', response["data"]["name"], response["data"]["type"]);
      } else {
        saveDetails(response["data"]["empid"], response["data"]["authtoken"], response["data"]["image"], response["data"]["email"], response["data"]["name"], response["data"]["type"]);
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } catch (_) {
      showToast("Try again later!");
      setState(() {
        isLoading = false;
      });
    }
  }

  void saveDetails(
      int empid,
      String authtoken,
      String uimg,
      String uemail,
      String uname,
      utype) async {
    final prefs =
        await SharedPreferences.getInstance();
    prefs.setInt('empid',
        empid);
    prefs.setInt('language',
        1);
    prefs.setString('authtoken',
        authtoken);
    prefs.setString('userImage',
        uimg);
    prefs.setString('userEmail',
        uemail);
    prefs.setString('userName',
        uname);
    prefs.setString('userType',
        utype);
  }

  @override
  Widget
      build(BuildContext context) {
    final height =
        MediaQuery.of(context).size.height;
    return WillPopScope(
        onWillPop: () async {
          // Add your custom logic here, such as showing a dialog
          // Return true to allow back navigation, false to prevent it
          return false; // Prevent back navigation
        },
        child: Scaffold(
            body: Container(
          height: height,
          child: Stack(
            children: <Widget>[
              Positioned(top: -height * .15, right: -MediaQuery.of(context).size.width * .4, child: BezierContainer()),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      SizedBox(height: height * .30),
                      titleText(),
                      InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => CodePage()),
                            );
                          },
                          child: Text(
                            cable!.toUpperCase(),
                            style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(130, 146, 169, 1), fontSize: 20, fontWeight: FontWeight.w600)),
                          )),
                      SizedBox(height: 40),
                      buildTextField("Mobile No.", TextInputType.number, _noController),
                      SizedBox(height: 10),
                      TextField(
                        controller: _passwordController,
                        obscureText: passwordVisible,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          focusColor: const Color.fromARGB(255, 87, 87, 87),
                          labelStyle: const TextStyle(
                            fontFamily: "WorkSans",
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          hintText: "Password",
                          labelText: "Password",
                          helperStyle: TextStyle(color: Color.fromARGB(255, 162, 162, 162), fontSize: 12),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(15),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: const BorderRadius.all(Radius.circular(15.0)),
                            borderSide: BorderSide(color: Colors.yellow, width: 1),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: const BorderRadius.all(Radius.circular(15.0)),
                            borderSide: BorderSide(color: Colors.yellowAccent, width: 1),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(passwordVisible ? Icons.visibility : Icons.visibility_off),
                            color: Color.fromARGB(255, 87, 87, 87),
                            onPressed: () {
                              setState(
                                () {
                                  passwordVisible = !passwordVisible;
                                },
                              );
                            },
                          ),
                          alignLabelWithHint: false,
                        ),
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                      ),
                      SizedBox(height: 50),
                      _submitButton(),
                    ],
                  ),
                ),
              ),
              //Positioned(top: 40, left: 0, child: _backButton()),
            ],
          ),
        )));
  }
}

class BezierContainer
    extends StatelessWidget {
  const BezierContainer(
      {Key? key})
      : super(key: key);

  @override
  Widget
      build(BuildContext context) {
    return Container(
        child: Transform.rotate(
      angle: -pi / 3.5,
      child: ClipPath(
        clipper: ClipPainter(),
        child: Container(
          height: MediaQuery.of(context).size.height * .5,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [
            Color.fromRGBO(255, 216, 0, 1),
            Color.fromRGBO(255, 216, 0, 1)
          ])),
        ),
      ),
    ));
  }
}

class ClipPainter
    extends CustomClipper<Path> {
  @override
  Path getClip(
      Size size) {
    var height =
        size.height;
    var width =
        size.width;
    var path =
        new Path();

    path.lineTo(0,
        size.height);
    path.lineTo(size.width,
        height);
    path.lineTo(size.width,
        0);

    /// [Top Left corner]
    var secondControlPoint =
        Offset(0, 0);
    var secondEndPoint =
        Offset(width * .2, height * .3);
    path.quadraticBezierTo(
        secondControlPoint.dx,
        secondControlPoint.dy,
        secondEndPoint.dx,
        secondEndPoint.dy);

    /// [Left Middle]
    var fifthControlPoint =
        Offset(width * .3, height * .5);
    var fiftEndPoint =
        Offset(width * .23, height * .6);
    path.quadraticBezierTo(
        fifthControlPoint.dx,
        fifthControlPoint.dy,
        fiftEndPoint.dx,
        fiftEndPoint.dy);

    /// [Bottom Left corner]
    var thirdControlPoint =
        Offset(0, height);
    var thirdEndPoint =
        Offset(width, height);
    path.quadraticBezierTo(
        thirdControlPoint.dx,
        thirdControlPoint.dy,
        thirdEndPoint.dx,
        thirdEndPoint.dy);

    path.lineTo(0,
        size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(
      CustomClipper<Path> oldClipper) {
    // TODO: implement shouldReclip
    return true;
  }
}
