// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'dart:math';
import 'package:lcolink/pages/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lcolink/custom_drawer/common.dart';
import '../repository/auth_repository.dart';

class CodePage
    extends StatefulWidget {
  CodePage(
      {Key? key,
      this.title})
      : super(key: key);

  final String?
      title;
  @override
  _CodePageState createState() =>
      _CodePageState();
}

class _CodePageState
    extends State<CodePage> {
  final AuthRepository
      _authRepository =
      AuthRepository();
  final _codeController =
      TextEditingController();

// BaseUrl
  String
      base_url =
      'https://app.lcolink.com/api/';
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
                'Submit',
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
          try {
            final code = (_codeController.text).toLowerCase();
            var response = await _authRepository.getCompanycode(base_url, code);
            showToast('Success');
            setState(() {
              isLoading = false;
            });
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            );
            saveDetails(response["msg"]["code"], response["msg"]["url"], response["msg"]["title"]);
          } catch (_) {
            showToast("Try Again!");
            setState(() {
              isLoading = false;
            });
          }
        },
      ),
    );
  }

  void saveDetails(
      String code,
      String curl,
      String cable) async {
    final prefs =
        await SharedPreferences.getInstance();
    prefs.setString('code',
        code);
    prefs.setString('curl',
        curl);
    prefs.setString('cable',
        cable);
  }

  @override
  Widget
      build(BuildContext context) {
    final height =
        MediaQuery.of(context).size.height;
    return Scaffold(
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
                  SizedBox(height: height * .3),
                  titleText(),
                  SizedBox(height: 50),
                  buildTextField("Company Code", TextInputType.text, _codeController),
                  SizedBox(height: 50),
                  _submitButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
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
