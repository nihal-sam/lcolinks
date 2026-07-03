import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/pages/home_screen.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangePswd
    extends StatefulWidget {
  const ChangePswd(
      {Key? key})
      : super(key: key);
  @override
  State<ChangePswd> createState() =>
      _ChangePswdState();
}

class _ChangePswdState
    extends State<ChangePswd>
    with
        TickerProviderStateMixin {
  String?
      curl;
  double
      topBarOpacity =
      1.0;
  String
      cmpCode =
      '';
  String
      cname =
      '';
  bool
      isLoading =
      false;
  final ScrollController
      _scrollController =
      ScrollController();
  final GlobalKey<ScaffoldState>
      _scaffoldKey =
      GlobalKey<ScaffoldState>();
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  final OtherRepository
      _otherRepository =
      OtherRepository();
  final TextEditingController
      oldpswd =
      TextEditingController();
  final TextEditingController
      newpswd =
      TextEditingController();
  final TextEditingController
      cnfrmpswd =
      TextEditingController();
  bool
      passwordOVisible =
      true;
  bool
      passwordVisible =
      true;
  bool
      passwordCVisible =
      true;
  int?
      empid;

  @override
  void
      initState() {
    _scrollController.addListener(() {
      if (_scrollController.offset >= 24) {
        if (topBarOpacity != 1.0) {
          setState(() {
            topBarOpacity = 1.0;
          });
        }
      } else if (_scrollController.offset <= 24 && _scrollController.offset >= 0) {
        if (topBarOpacity != _scrollController.offset / 24) {
          setState(() {
            topBarOpacity = _scrollController.offset / 24;
          });
        }
      } else if (_scrollController.offset <= 0) {
        if (topBarOpacity != 0.0) {
          setState(() {
            topBarOpacity = 0.0;
          });
        }
      }
    });
    super.initState();
    getDetails();
  }

  void
      dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  getDetails() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      cname = prefs.getString('userName')!;
    });
  }

  Widget
      getAppBarUI() {
    return Column(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            color: FitnessAppTheme.white.withOpacity(topBarOpacity),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(32.0),
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(color: FitnessAppTheme.grey.withOpacity(0.4 * topBarOpacity), offset: const Offset(1.1, 1.1), blurRadius: 10.0),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: MediaQuery.of(context).padding.top,
              ),
              Padding(
                padding: EdgeInsets.only(left: 16, right: 16, top: 16 - 8.0 * topBarOpacity),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.left,
                        text: TextSpan(text: 'LCO', style: GoogleFonts.cairo(textStyle: const TextStyle(fontSize: 40, fontWeight: FontWeight.w300, color: Color.fromRGBO(70, 70, 70, 1))), children: [
                          TextSpan(
                            text: 'LINK',
                            style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(130, 146, 169, 1), fontSize: 40, fontWeight: FontWeight.w300)),
                          ),
                        ]),
                        textScaleFactor: 0.7,
                      ),
                    ),
                    Text(
                      cmpCode.length > 15 ? '${cmpCode.substring(0, 15)}...' : cmpCode.toUpperCase(),
                      style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(130, 146, 169, 1), fontSize: 20, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
              Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, bottom: 12 - 8.0 * topBarOpacity),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(
                      "CHANGE PASSWORD",
                      style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                    ),
                    Text(cname),
                  ]))
            ],
          ),
        ),
      ],
    );
  }

  Widget
      getListUI() {
    return Padding(
        padding: EdgeInsets.only(
          top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 72,
          bottom: 2 + MediaQuery.of(context).padding.bottom,
        ),
        child: SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.vertical,
            child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Padding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0),
                  child: TextField(
                    controller: oldpswd,
                    obscureText: passwordOVisible,
                    decoration: InputDecoration(
                      labelText: 'Old Password',
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
                      labelStyle: TextStyle(color: Colors.black),
                      suffixIcon: IconButton(
                        icon: Icon(passwordOVisible ? Icons.visibility : Icons.visibility_off),
                        color: Color.fromARGB(255, 87, 87, 87),
                        onPressed: () {
                          setState(
                            () {
                              passwordOVisible = !passwordOVisible;
                            },
                          );
                        },
                      ),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                  )),
              Padding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0),
                  child: TextField(
                    controller: newpswd,
                    obscureText: passwordVisible,
                    decoration: InputDecoration(
                      labelText: 'New Password',
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
                      labelStyle: TextStyle(color: Colors.black),
                      suffixIcon: IconButton(
                        icon: Icon(passwordOVisible ? Icons.visibility : Icons.visibility_off),
                        color: Color.fromARGB(255, 87, 87, 87),
                        onPressed: () {
                          setState(
                            () {
                              passwordVisible = !passwordVisible;
                            },
                          );
                        },
                      ),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                  )),
              Padding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0),
                  child: TextField(
                    controller: cnfrmpswd,
                    obscureText: passwordCVisible,
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
                      labelStyle: TextStyle(color: Colors.black),
                      suffixIcon: IconButton(
                        icon: Icon(passwordOVisible ? Icons.visibility : Icons.visibility_off),
                        color: Color.fromARGB(255, 87, 87, 87),
                        onPressed: () {
                          setState(
                            () {
                              passwordCVisible = !passwordCVisible;
                            },
                          );
                        },
                      ),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                  )),
              const SizedBox(height: 30),
              _submitButton()
            ])));
  }

  submitCus(
      opassword,
      cpassword) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      empid = prefs.getInt('empid');
    });
    try {
      var requestBody = {
        "cusId": empid,
        "new_pswd": cpassword,
        "old_pswd": opassword
      };

      var response = await _otherRepository.changepswd(curl, requestBody);
      showToast(response["message"]);
      Navigator.pop(context);
      setState(() {
        isLoading = false;
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
      });
    } catch (_) {
      //showToast("Try Again!");
    }
  }

  Widget
      _submitButton() {
    return Container(
      width: MediaQuery.of(context).size.width / 3.5,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: Colors.grey.shade200, offset: const Offset(2, 4), blurRadius: 5, spreadRadius: 2)
          ],
          gradient: const LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [
            Colors.orangeAccent,
            Colors.orangeAccent
          ])),
      child: MaterialButton(
        onPressed: () async {
          setState(() {
            isLoading = true;
          });
          final opassword = oldpswd.text;
          final npassword = newpswd.text;
          final cpassword = cnfrmpswd.text;
          if (npassword == cpassword) {
            submitCus(opassword, cpassword);
          } else {
            showToast('New password and Confirm password mismatch!...');
          }
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            Visibility(
              visible: !isLoading,
              child: const Text(
                'Submit',
                style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w400),
              ),
            ),
            Visibility(
              visible: isLoading,
              child: const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget
      build(BuildContext context) {
    return Container(
      color: const Color.fromRGBO(242, 243, 248, 1),
      width: MediaQuery.of(context).size.width,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.transparent,
        body: Stack(children: <Widget>[
          getListUI(),
          getAppBarUI(),
          SizedBox(
            height: MediaQuery.of(context).padding.bottom,
          ),
        ]),
      ),
    );
  }
}
