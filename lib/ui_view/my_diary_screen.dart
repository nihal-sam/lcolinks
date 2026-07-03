import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/main.dart';
import 'package:lcolink/model/complaint.dart';
import 'package:lcolink/model/login.dart';
import 'package:lcolink/pages/customerlist_page.dart';
import 'package:lcolink/pages/login_page.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:flutter/material.dart';
import 'package:lcolink/model/meals_list_data.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class MyDiaryScreen
    extends StatefulWidget {
  const MyDiaryScreen(
      {Key? key})
      : super(key: key);

  @override
  _MyDiaryScreenState createState() =>
      _MyDiaryScreenState();
}

class _MyDiaryScreenState
    extends State<MyDiaryScreen>
    with
        TickerProviderStateMixin {
  final ScrollController
      scrollController =
      ScrollController();
  double
      topBarOpacity =
      0.0;
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  final OtherRepository
      _otherRepository =
      OtherRepository();
  String?
      curl;
  int?
      selectedLang;
  String
      cmpCode =
      '';
  bool
      isStatic1 =
      false;
  bool
      isStatic2 =
      false;
  bool
      isWallet =
      false;
  List<MealsListData>
      mealsListData =
      [];
  List<Books>
      booksList =
      [];
  String
      bannerImg =
      "";
  String
      bannerUrl =
      "";
  String
      bannerName =
      "";
  String
      bannerImg_stat =
      "";
  String
      bannerUrl_stat =
      "";
  String
      bannerName_stat =
      "";
  int unresolved =
      0;
  int unassigned =
      0;
  int assigned =
      0;
  String
      blnc =
      '0.00';
  String
      setteled =
      '';
  List<Assign>
      assigneeList =
      [];
  List<WalletD>
      walletList =
      [];
  final List<Color>
      backgroundColors =
      [
    Color(0xFFE5ED98),
    Color(0xFF7dd2f9),
    Color(0xFFfec979),
    Color(0xFFf48aae),
    Color(0xFF7bc8c2),
  ];
  bool
      _buttonDisabled =
      false;

  List<String>
      books =
      [];
  @override
  void
      initState() {
    getDetails();

    scrollController.addListener(() {
      if (scrollController.offset >= 24) {
        if (topBarOpacity != 1.0) {
          setState(() {
            topBarOpacity = 1.0;
          });
        }
      } else if (scrollController.offset <= 24 && scrollController.offset >= 0) {
        if (topBarOpacity != scrollController.offset / 24) {
          setState(() {
            topBarOpacity = scrollController.offset / 24;
          });
        }
      } else if (scrollController.offset <= 0) {
        if (topBarOpacity != 0.0) {
          setState(() {
            topBarOpacity = 0.0;
          });
        }
      }
    });
    super.initState();
  }

  void
      getDetails() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      selectedLang = prefs.getInt('language')!;
    });
    try {
      var response = await _otherRepository.getHomedata(curl, context);

      if (response['data']['compliant'].length > 0) {
        setState(() {
          unresolved = response['data']['compliant']['unresolved'];
          unassigned = response['data']['compliant']['unassigned'];
          assigned = response['data']['compliant']['assigned'];
          var reslength = (response['data']['compliant']['data'].length <= 5) ? response['data']['compliant']['data'].length : 5;
          for (int i = 0; i < reslength; i++) {
            final assignData = response['data']['compliant']['data'][i];
            assigneeList.add(Assign.fromJson(assignData));
          }
        });
      }
      if (response['data']['static-1'].length > 0) {
        setState(() {
          isStatic1 = true;

          bannerImg_stat = response['data']['static-1']['image'];
          bannerUrl_stat = response['data']['static-1']['url'];
          bannerName_stat = response['data']['static-1']['name'];

          if (bannerImg_stat.startsWith('http://')) {
            bannerImg_stat = bannerImg_stat.replaceFirst('http://', 'https://');
          }
        });
      }
      if (response['data']['wallet'].length > 0) {
        setState(() {
          isWallet = true;
          blnc = response['data']['wallet']['balance'];
          setteled = response['data']['wallet']['setteled'];
          var reslength = (response['data']['wallet']['data'].length <= 5) ? response['data']['wallet']['data'].length : 5;
          for (int i = 0; i < reslength; i++) {
            final walletData = response['data']['wallet']['data'][i];
            walletList.add(WalletD.fromJson(walletData));
          }
        });
      }
      if (response['data']['static-2'].length > 0) {
        setState(() {
          isStatic2 = true;

          bannerImg = response['data']['static-2']['image'];
          bannerUrl = response['data']['static-2']['url'];
          bannerName = response['data']['static-2']['name'];

          if (bannerImg.startsWith('http://')) {
            bannerImg = bannerImg.replaceFirst('http://', 'https://');
          }
        });
      }
      List<String> colorsUp = [
        '#FA7D82',
        '#738AE6',
        '#FE95B6',
        '#6F72CA'
      ];
      List<String> colorsDown = [
        '#FFB295',
        '#5C5EDD',
        '#FF5287',
        '#1E1466'
      ];

      setState(() {
        for (int i = 0; i < response['data']['books'].length; i++) {
          final bookData = response['data']['books'][i];
          booksList.add(Books.fromJson(bookData));
        }
        for (var j = 0; j <= booksList.length; j++) {
          MealsListData meal = MealsListData(
              titleTxt: booksList[j].area!, // Set the title to the current area
              startColor: colorsUp[j % 4],
              endColor: colorsDown[j % 4],
              meals: <String>[
                booksList[j].due!
              ],
              kacl: booksList[j].tot!);
          mealsListData.add(meal);
        }
      });

      if (response == "Unauthorized") {
        showToast("Unauthorized... Please Login");
        prefs.remove('authtoken');
        prefs.remove('userImage');
        prefs.remove('userName');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginPage(),
          ),
        );
      }
    } catch (_) {
      //showToast("Error saving data to SharedPreferences");
    }
  }

  requestApprove(
      id,
      action) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      _buttonDisabled = true;
    });
    try {
      var requestBody = {
        "action": action,
      };
      var response = await _otherRepository.reqUpdate(curl, id, requestBody);
      //print(response);
      showToast(response['message']);
      _buttonDisabled = false;
      Navigator.pop(context);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MyDiaryScreen()),
      );
    } catch (_) {
      //showToast("Unauthorised!...");
    }
  }

  @override
  Widget
      build(BuildContext context) {
    return Container(
      color: FitnessAppTheme.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: <Widget>[
            getMainListViewUI(),
            getAppBarUI(),
            SizedBox(
              height: MediaQuery.of(context).padding.bottom,
            ),
          ],
        ),
      ),
    );
  }

  Widget
      getMainListViewUI() {
    return Container(
        padding: EdgeInsets.only(top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 8, bottom: MediaQuery.of(context).padding.bottom + 50, left: 0, right: 0),
        child: SingleChildScrollView(
            controller: scrollController,
            child: Column(children: [
              titleView('Areas'),
              bookView(),
              titleView('Request'),
              requestView('compliant'),
              Visibility(
                visible: isStatic1,
                child: bannerView('static-1'),
              ),
              Visibility(
                visible: isWallet,
                child: titleView('Wallet'),
              ),
              Visibility(
                visible: isWallet,
                child: requestView('wallet'),
              ),
              Visibility(
                visible: isStatic2,
                child: bannerView('static-2'),
              )
            ])));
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
            children: <Widget>[
              SizedBox(
                height: MediaQuery.of(context).padding.top,
              ),
              Padding(
                padding: EdgeInsets.only(left: 16, right: 16, top: 16 - 8.0 * topBarOpacity, bottom: 12 - 8.0 * topBarOpacity),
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
                      maxLines: 2,
                      style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(130, 146, 169, 1), fontSize: 18, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget
      titleView(name) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                name,
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontFamily: FitnessAppTheme.fontName,
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  letterSpacing: 0.5,
                  color: FitnessAppTheme.lightText,
                ),
              ),
            ),
            InkWell(
              highlightColor: Colors.transparent,
              borderRadius: BorderRadius.all(Radius.circular(4.0)),
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Row(
                  children: <Widget>[
                    SizedBox(
                      height: 38,
                      width: 26,
                      child: Icon(
                        Icons.arrow_forward,
                        color: FitnessAppTheme.darkText,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget
      bookView() {
    return Container(
        height: 200,
        width: double.infinity,
        child: mealsListData.isNotEmpty
            ? ListView.builder(
                padding: const EdgeInsets.only(top: 0, bottom: 0, right: 16, left: 16),
                itemCount: mealsListData.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  //print(mealsListData[index]);

                  return SizedBox(
                    width: 130,
                    child: Stack(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: <BoxShadow>[
                                BoxShadow(color: HexColor(mealsListData[index].endColor).withOpacity(0.6), offset: const Offset(1.1, 4.0), blurRadius: 8.0),
                              ],
                              gradient: LinearGradient(
                                colors: <HexColor>[
                                  HexColor(mealsListData[index].startColor),
                                  HexColor(mealsListData[index].endColor),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: const BorderRadius.only(
                                bottomRight: Radius.circular(8.0),
                                bottomLeft: Radius.circular(8.0),
                                topLeft: Radius.circular(8.0),
                                topRight: Radius.circular(54.0),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                              child: InkWell(
                                  onTap: () {
                                    //print(mealsListData!.titleTxt);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => CustomerList(title: mealsListData[index].titleTxt),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        mealsListData[index].titleTxt,
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        style: const TextStyle(
                                          fontFamily: FitnessAppTheme.fontName,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          letterSpacing: 0.2,
                                          color: FitnessAppTheme.white,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              mealsListData[index].meals!.join(),
                                              style: const TextStyle(
                                                fontFamily: FitnessAppTheme.fontName,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 24,
                                                letterSpacing: 0.2,
                                                color: FitnessAppTheme.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: <Widget>[
                                          Text(
                                            '/ ${mealsListData[index].kacl.toString()}',
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontFamily: FitnessAppTheme.fontName,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                              letterSpacing: 0.2,
                                              color: FitnessAppTheme.white,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  )),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          child: Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              color: FitnessAppTheme.nearlyWhite.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )
            : const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No Books Here!...',
                  style: TextStyle(color: Colors.orangeAccent),
                ),
              ));
  }

  Widget
      bannerView(name) {
    return GestureDetector(
        onTap: () async {
          var urllaunchable = await canLaunch(name == 'static-1' ? bannerUrl_stat : bannerUrl);
          if (urllaunchable) {
            await launch(name == 'static-1' ? bannerUrl_stat : bannerUrl);
          } else {
            print("URL can't be launched.");
          }
        },
        child: Padding(
          padding: EdgeInsets.only(right: 8, left: 8, top: 16, bottom: 16),
          child: Container(
            width: 250,
            height: 130,
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white60,
              borderRadius: BorderRadius.circular(12.5),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(10, 20),
                  blurRadius: 10,
                  spreadRadius: 0,
                  color: Colors.grey.withOpacity(.05),
                ),
              ],
              image: DecorationImage(
                image: NetworkImage(name == 'static-1' ? bannerImg_stat : bannerImg),
                fit: BoxFit.fill,
              ),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                Positioned(
                  bottom: 20,
                  right: 10,
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 16.0,
                          sigmaY: 16.0,
                        ),
                        child: Container(
                            padding: const EdgeInsets.all(12),
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: name == 'static-1' ? bannerName_stat : bannerName,
                                    style: const TextStyle(fontSize: 16, color: Colors.amberAccent, letterSpacing: 0.6, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            )),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  Widget
      requestView(name) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 18),
      child: Container(
        decoration: BoxDecoration(
          color: FitnessAppTheme.white,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(8.0), bottomLeft: Radius.circular(8.0), bottomRight: Radius.circular(8.0), topRight: Radius.circular(68.0)),
          boxShadow: <BoxShadow>[
            BoxShadow(color: FitnessAppTheme.grey.withOpacity(0.2), offset: const Offset(1.1, 1.1), blurRadius: 10.0),
          ],
        ),
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(left: 8, right: 8, top: 4),
              child: Row(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        height: 48,
                        width: 2,
                        decoration: BoxDecoration(
                          color: HexColor('#87A0E5').withOpacity(0.5),
                          borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Padding(
                              padding: const EdgeInsets.only(left: 4, bottom: 2),
                              child: Text(
                                name == 'compliant' ? 'Unresolved' : 'Balance',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: FitnessAppTheme.fontName,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  letterSpacing: -0.1,
                                  color: FitnessAppTheme.grey.withOpacity(0.5),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.only(left: 4, bottom: 3),
                                  child: Text(
                                    name == 'compliant' ? '${unresolved.toInt()}' : blnc,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: FitnessAppTheme.fontName,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: FitnessAppTheme.darkerText,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: <Widget>[
                      Container(
                        height: 48,
                        width: 2,
                        decoration: BoxDecoration(
                          color: HexColor('#F56E98').withOpacity(0.5),
                          borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Padding(
                              padding: const EdgeInsets.only(left: 4, bottom: 2),
                              child: Text(
                                name == 'compliant' ? 'Unassigned' : 'Settled',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: FitnessAppTheme.fontName,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                  letterSpacing: -0.1,
                                  color: FitnessAppTheme.grey.withOpacity(0.5),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.only(left: 4, bottom: 3),
                                  child: Text(
                                    name == 'compliant' ? '${unassigned.toInt()}' : setteled,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: FitnessAppTheme.fontName,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: FitnessAppTheme.darkerText,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  if (name == 'compliant')
                    Row(
                      children: <Widget>[
                        Container(
                          height: 48,
                          width: 2,
                          decoration: BoxDecoration(
                            color: HexColor('#fec979').withOpacity(0.5),
                            borderRadius: BorderRadius.all(Radius.circular(4.0)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Padding(
                                padding: const EdgeInsets.only(left: 4, bottom: 2),
                                child: Text(
                                  'Assigned',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: FitnessAppTheme.fontName,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                    letterSpacing: -0.1,
                                    color: FitnessAppTheme.grey.withOpacity(0.5),
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: <Widget>[
                                  Padding(
                                    padding: const EdgeInsets.only(left: 4, bottom: 3),
                                    child: Text(
                                      '${assigned.toInt()}',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: FitnessAppTheme.fontName,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                        color: FitnessAppTheme.darkerText,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    )
                ],
              ),
            ),
            SizedBox(
                height: 300,
                child: ListView.builder(
                    itemExtent: 60,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.only(top: 0, bottom: 0),
                    itemCount: name == 'compliant' ? assigneeList.length : walletList.length,
                    itemBuilder: (context, index) {
                      //var comp = name == 'compliant' ? assigneeList[index] : walletList[index];
                      return Container(
                          color: backgroundColors[index],
                          child: ListTile(
                            onLongPress: () {
                              assigneeList[index].type == "Request"
                                  ? showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        final Map<String, dynamic> data = json.decode(name == 'compliant' ? assigneeList[index].usernote! : walletList[index].usernote!);
                                        return AlertDialog(
                                          scrollable: true,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          elevation: 0,
                                          backgroundColor: Colors.transparent,
                                          content: Stack(children: <Widget>[
                                            Container(
                                              width: MediaQuery.of(context).size.width,
                                              height: assigneeList[index].details == "Address Change" ? 350 : 300,
                                              padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 10),
                                              margin: const EdgeInsets.only(top: 45),
                                              decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                                BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                              ]),
                                              child: Column(
                                                children: [
                                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          name == 'compliant' ? assigneeList[index].name!.toUpperCase() : walletList[index].name!.toUpperCase(),
                                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
                                                        ),
                                                        Text(
                                                          name == 'compliant' ? assigneeList[index].codeNo! : walletList[index].codeNo!,
                                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey),
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.end,
                                                      children: [
                                                        Text(
                                                          name == 'compliant' ? assigneeList[index].cNo! : walletList[index].cNo!,
                                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.black),
                                                        ),
                                                        Text(
                                                          name == 'compliant' ? assigneeList[index].type! : walletList[index].type!,
                                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey),
                                                        ),
                                                        Text(name == 'compliant' ? assigneeList[index].street! : walletList[index].street!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),
                                                      ],
                                                    ),
                                                  ]),
                                                  const SizedBox(height: 15),
                                                  const Divider(
                                                    height: 2,
                                                    color: FitnessAppTheme.background,
                                                    thickness: 2,
                                                    endIndent: 4,
                                                    indent: 4,
                                                  ),
                                                  const SizedBox(height: 15),
                                                  Text(name == 'compliant' ? assigneeList[index].details! : walletList[index].details!),
                                                  ListView(
                                                      shrinkWrap: true,
                                                      padding: const EdgeInsets.all(4.0),
                                                      children: data.entries.map((entry) {
                                                        return Padding(
                                                          padding: EdgeInsets.symmetric(vertical: 2.0),
                                                          child: Row(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                '${entry.key}: ',
                                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
                                                              ),
                                                              Expanded(
                                                                child: Text(
                                                                  entry.value != null ? entry.value.toString() : 'null',
                                                                  style: const TextStyle(fontSize: 10),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      }).toList()),
                                                  const SizedBox(height: 5),
                                                  Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        _buttonDisabled ? null : requestApprove(name == 'compliant' ? assigneeList[index].cid! : walletList[index].cid!, "Cancel");
                                                      },
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: FitnessAppTheme.nearlyDarkBlue, // Fixed: Use backgroundColor
                                                        foregroundColor: Colors.white, // Optional: Set text color
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(8.0),
                                                        ),
                                                      ),
                                                      child: const Text(
                                                        "Cancel",
                                                        style: TextStyle(
                                                          fontWeight: FontWeight.w600,
                                                          fontSize: 14,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 20),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        _buttonDisabled ? null : requestApprove(name == 'compliant' ? assigneeList[index].cid! : walletList[index].cid!, "Approve");
                                                      },
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: FitnessAppTheme.nearlyDarkBlue, // Fixed: Use backgroundColor
                                                        foregroundColor: Colors.white, // Optional: Set text color
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(8.0),
                                                        ),
                                                      ),
                                                      child: const Text(
                                                        "Approve",
                                                        style: TextStyle(
                                                          fontWeight: FontWeight.w600,
                                                          fontSize: 14,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ])
                                                ],
                                              ),
                                            ),
                                            Positioned(
                                                left: 20,
                                                right: 20,
                                                child: CircleAvatar(
                                                  backgroundColor: Colors.transparent,
                                                  radius: 40,
                                                  child: ClipRRect(
                                                      borderRadius: BorderRadius.all(Radius.circular(45)),
                                                      child: Image.asset(
                                                        "assets/complaint.gif",
                                                        width: 72,
                                                        height: 72,
                                                      )),
                                                )), // top part
                                          ]),
                                        );
                                      },
                                    )
                                  : null;
                            },
                            dense: true,
                            leading: CircleAvatar(
                              backgroundColor: Colors.white,
                              maxRadius: 24,
                              child: Text(
                                name == 'compliant' ? assigneeList[index].type!.toUpperCase() : walletList[index].type!.toUpperCase(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 8, color: Colors.black45, fontWeight: FontWeight.w700),
                              ),
                            ),
                            title: RichText(
                              text: TextSpan(
                                children: <TextSpan>[
                                  TextSpan(
                                    text: name == 'compliant' ? assigneeList[index].name!.toUpperCase() : walletList[index].name!.toUpperCase(),
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black54),
                                  ),
                                  TextSpan(
                                    text: '\n${name == 'compliant' ? assigneeList[index].street! : walletList[index].street!}',
                                    style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 10, color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                            subtitle: Text(name == 'compliant' ? assigneeList[index].cNo! : walletList[index].cNo!, style: const TextStyle(fontSize: 10, color: Colors.black)),
                            trailing: Text(
                              name == 'compliant' ? assigneeList[index].details! : walletList[index].details!,
                              style: const TextStyle(fontSize: 8, color: Colors.black45, fontWeight: FontWeight.w700),
                            ),
                          ));
                    }))
          ],
        ),
      ),
    );
  }
}
