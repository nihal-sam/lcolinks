import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/main.dart';
import 'package:lcolink/model/admin.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Admin_page
    extends StatefulWidget {
  const Admin_page(
      {super.key});

  @override
  State<Admin_page> createState() =>
      _Admin_pageState();
}

class _Admin_pageState
    extends State<Admin_page>
    with
        TickerProviderStateMixin {
  double
      topBarOpacity =
      0.0;
  String
      cmpCode =
      '';
  List<AnimationController>
      _controllers =
      [];
  final ScrollController
      scrollController =
      ScrollController();
  late AnimationController
      _controller;
  final OtherRepository
      _otherRepository =
      OtherRepository();
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  bool
      isAreaClicked =
      false;
  bool
      isMSOClicked =
      false;
  bool
      isStaffClicked =
      false;
  String?
      _selectedItem =
      'This Year';
  String?
      curl;
  List<Area>
      areawiseList =
      [];
  List<CCard>
      cardwiseList =
      [];
  List<Mso>
      msowiseList =
      [];
  List<String>
      closedmonthList =
      [
    'Today',
    'Yesterday',
    'This week',
    'Last week',
    'This month',
    'Last month',
    'Custom'
  ];
  List
      startColor =
      [
    '#FA7D82',
    '#738AE6',
    '#FE95B6',
    '#6F72CA',
  ];

  List
      endColor =
      [
    '#FFB295',
    '#5C5EDD',
    '#FF5287',
    '#1E1466',
  ];
  String?
      selectedValue =
      "This month";
  String?
      selectedUI =
      "Area";

  @override
  void
      initState() {
    //getAccClsd();
    getAdminArea(closedmonthList[4]);
    //getAdminCard(closedmonthList[4]);
    //getAdminMso(closedmonthList[4]);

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

  @override
  void
      dispose() {
    for (var controller
        in _controllers) {
      controller.dispose();
      _controller.dispose();
    }
    super.dispose();
  }

  getAdminArea(
      period) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });

    print(prefs.getString('authtoken'));
    try {
      var response = await _otherRepository.getCollArea(curl, period.toLowerCase(), context);
      setState(() {
        for (int i = 0; i < response['data'].length; i++) {
          areawiseList = List<Area>.from(response["data"].map((item) => Area.fromJson(item)));
        }
      });
    } catch (_) {
      print("E-Area");
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  getAdminCard(
      period) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      var response = await _otherRepository.getCollCard(curl, period.toLowerCase(), context);
      setState(() {
        for (int i = 0; i < response['data'].length; i++) {
          cardwiseList = List<CCard>.from(response["data"].map((item) => CCard.fromJson(item)));
        }
      });
      print(cardwiseList);
    } catch (_) {
      print("card");
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  getAdminMso(
      period) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      var response = await _otherRepository.getCollMso(curl, period.toLowerCase(), context);
      setState(() {
        for (int i = 0; i < response['data'].length; i++) {
          msowiseList = List<Mso>.from(response["data"].map((item) => Mso.fromJson(item)));
        }
      });
    } catch (_) {
      print("Error1");
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  getAccClsd() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      var response = await _otherRepository.getClosed(curl, context);
      setState(() {
        selectedValue = (response['data'][0]);
        for (int i = 0; i < response['data'].length; i++) {
          closedmonthList.add('${response["data"][i]}');
        }
      });
    } catch (_) {
      print("Error");
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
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
                    "SUMMARY",
                    style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ],
    );
  }

/*   Widget
      getAreaUI() {
    return ListView.builder(
        controller: scrollController,
        padding: EdgeInsets.only(
          bottom: 62 + MediaQuery.of(context).padding.bottom,
        ),
        itemCount: areawiseList.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return SizedBox(
            width: 130,
            child: Stack(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: HexColor('#FFB295').withOpacity(0.6),
                          offset: const Offset(1.1, 4.0),
                          blurRadius: 8.0,
                        ),
                      ],
                      gradient: LinearGradient(
                        colors: <HexColor>[
                          HexColor('#FA7D82'),
                          HexColor('#FFB295'),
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
                    child: const Padding(
                        padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Hi',
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: TextStyle(
                                fontFamily: FitnessAppTheme.fontName,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                letterSpacing: 0.2,
                                color: FitnessAppTheme.white,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 8, bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    '',
                                    style: TextStyle(
                                      fontFamily: FitnessAppTheme.fontName,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      letterSpacing: 0.2,
                                      color: FitnessAppTheme.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'AREA',
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: TextStyle(
                                fontFamily: FitnessAppTheme.fontName,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                letterSpacing: 0.2,
                                color: FitnessAppTheme.white,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        )),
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
        });
  }
 */

  Widget
      getAreaUI() {
    return Stack(children: [
      ListView.builder(
          padding: EdgeInsets.only(
            bottom: 62 + MediaQuery.of(context).padding.bottom,
          ),
          itemCount: areawiseList.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            final areawise = areawiseList[index];
            return Stack(children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Container(
                  width: 500,
                  height: 130,
                  decoration: BoxDecoration(
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: HexColor(endColor[index % 4]).withOpacity(0.6),
                        offset: const Offset(1.1, 4.0),
                        blurRadius: 8.0,
                      ),
                    ],
                    gradient: LinearGradient(
                      colors: <HexColor>[
                        HexColor(startColor[index % 4]),
                        HexColor(endColor[index % 4]),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10, left: 10),
                            child: Text(areawise.area!,
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )),
                          ),
                          Padding(
                              padding: const EdgeInsets.only(top: 10, right: 40),
                              child: Text(
                                areawise.bCount!,
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(top: 16, left: 16),
                              child: Column(children: [
                                Text(
                                  'Count',
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(color: Colors.white, fontSize: 14),
                                  ),
                                ),
                                Text(
                                  areawise.cCount!,
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ])),
                          Padding(
                            padding: const EdgeInsets.only(top: 16, left: 16),
                            child: Column(
                              children: [
                                Text(
                                  'Amount',
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      // fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                                Text(
                                  areawise.cAmt.toString(),
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16, left: 16),
                            child: Column(
                              children: [
                                Text(
                                  'Balance',
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      // fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                                Text(
                                  areawise.cBal!,
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16, left: 16),
                            child: Column(
                              children: [
                                Text(
                                  'Total',
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      // fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                                Text(
                                  areawise.cTot.toString(),
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16, left: 16),
                            child: Column(
                              children: [
                                Text(
                                  'B.Amount',
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      // fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                                Text(
                                  areawise.bAmt.toString(),
                                  style: GoogleFonts.mPlus1(
                                    textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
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
            ]);
          })
    ]);
  }

  Widget
      getMSOUI() {
    return ListView.builder(
        padding: EdgeInsets.only(
          bottom: 62 + MediaQuery.of(context).padding.bottom,
        ),
        itemCount: msowiseList.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          final msowise = msowiseList[index];
          return Stack(children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Container(
                width: 500,
                height: 130,
                decoration: BoxDecoration(
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: HexColor(endColor[index % 4]).withOpacity(0.6),
                      offset: const Offset(1.1, 4.0),
                      blurRadius: 8.0,
                    ),
                  ],
                  gradient: LinearGradient(
                    colors: <HexColor>[
                      HexColor(startColor[index % 4]),
                      HexColor(endColor[index % 4]),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: Text(msowise.area!,
                              style: GoogleFonts.mPlus1(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              )),
                        ),
                        Padding(
                            padding: const EdgeInsets.only(top: 10, right: 40),
                            child: Text(
                              msowise.active.toString(),
                              style: GoogleFonts.mPlus1(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'Paid',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14),
                                ),
                              ),
                              Text(
                                msowise.paid.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'A.Paid',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                              Text(
                                msowise.advPaid.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'OMF',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                              Text(
                                msowise.omf.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'Pending',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Text(
                                msowise.pending.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'UNPCARDPND',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                              Text(
                                msowise.unpcardpnd.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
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
          ]);
        });
  }

  Widget
      getStaffUI() {
    return ListView.builder(
        padding: EdgeInsets.only(
          bottom: 62 + MediaQuery.of(context).padding.bottom,
        ),
        itemCount: cardwiseList.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          final msowise = cardwiseList[index];
          return Stack(children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Container(
                width: 500,
                height: 130,
                decoration: BoxDecoration(
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: HexColor(endColor[index % 4]).withOpacity(0.6),
                      offset: const Offset(1.1, 4.0),
                      blurRadius: 8.0,
                    ),
                  ],
                  gradient: LinearGradient(
                    colors: <HexColor>[
                      HexColor(startColor[index % 4]),
                      HexColor(endColor[index % 4]),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: Text(msowise.area!,
                              style: GoogleFonts.mPlus1(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              )),
                        ),
                        Padding(
                            padding: const EdgeInsets.only(top: 10, right: 40),
                            child: Text(
                              msowise.active.toString(),
                              style: GoogleFonts.mPlus1(
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'Paid',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14),
                                ),
                              ),
                              Text(
                                msowise.paid.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'A.Paid',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                              Text(
                                msowise.advPaid.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'OMF',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                              Text(
                                msowise.omf.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'Pending',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Text(
                                msowise.pending.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 16, left: 16),
                          child: Column(
                            children: [
                              Text(
                                'UNPCARDPND',
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    // fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                              Text(
                                msowise.unpcardpnd.toString(),
                                style: GoogleFonts.mPlus1(
                                  textStyle: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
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
          ]);
        });
  }

  Widget
      getSelectedUI() {
    switch (selectedUI) {
      case 'Area':
        return getAreaUI();
      case 'MSO':
        return getMSOUI();
      case 'Staff':
        return getStaffUI();
      default:
        return Container(); // Default empty container if no match found
    }
  }

  Widget
      getListUI() {
    return Padding(
        padding: EdgeInsets.only(
          top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 52,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              TabBar(
                indicatorColor: Colors.amber,
                labelStyle: (GoogleFonts.mPlus1(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    // fontWeight: FontWeight.bold
                  ),
                )),
                tabs: const [
                  Tab(text: 'Cash Book'),
                  Tab(text: 'Collection'),
                  Tab(text: 'Cards'),
                  Tab(text: 'Complaints'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // Cash Book Tab Content
                    ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.only(
                          bottom: 62 + MediaQuery.of(context).padding.bottom,
                        ),
                        itemCount: areawiseList.length,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Stack(children: <Widget>[
                                Padding(
                                  padding: const EdgeInsets.only(top: 16, right: 16.0, left: 16),
                                  child: Container(
                                    width: 500,
                                    height: 130,
                                    decoration: BoxDecoration(
                                      boxShadow: <BoxShadow>[
                                        BoxShadow(
                                          color: HexColor('#FFB295').withOpacity(0.6),
                                          offset: const Offset(1.1, 4.0),
                                          blurRadius: 8.0,
                                        ),
                                      ],
                                      gradient: LinearGradient(
                                        colors: <HexColor>[
                                          HexColor('#FA7D82'),
                                          HexColor('#FFB295'),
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
                                    child: Column(
                                      // mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 15, left: 10),
                                              child: Text('Today',
                                                  style: GoogleFonts.mPlus1(
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  )),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 20, left: 150),
                                              child: Text('441',
                                                  style: GoogleFonts.mPlus1(
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 30,
                                                      // fontWeight:FontWeight.bold
                                                    ),
                                                  )),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 0, left: 10),
                                              child: Text('Name',
                                                  style: GoogleFonts.mPlus1(
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 14,
                                                      // fontWeight: FontWeight.bold
                                                    ),
                                                  )),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 0, left: 30),
                                              child: Text('Rahul',
                                                  style: GoogleFonts.mPlus1(
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 14,
                                                      // fontWeight: FontWeight.bold
                                                    ),
                                                  )),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 0, left: 25),
                                              child: Text('Amount',
                                                  style: GoogleFonts.mPlus1(
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 14,
                                                      // fontWeight: FontWeight.bold
                                                    ),
                                                  )),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(top: 0, left: 25),
                                              child: Text('453',
                                                  style: GoogleFonts.mPlus1(
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 14,
                                                      // fontWeight: FontWeight.bold
                                                    ),
                                                  )),
                                            ),
                                          ],
                                        ),
                                      ],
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
                              ]),
                              const SizedBox(height: 10),
                            ],
                          );
                        }),
                    SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.only(left: 16, right: 16, top: 20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // DropdownButton for UI selection
                                DropdownButton<String>(
                                  value: selectedUI, // This should be null to show hint text initially
                                  hint: Text('Select an option'), // Text when no value is selected
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedUI = newValue; // Update the selected value
                                    });
                                  },
                                  items: [
                                    'Area',
                                    'MSO',
                                    'Staff'
                                  ].map((ui) {
                                    return DropdownMenuItem<String>(
                                      value: ui,
                                      child: Text(ui),
                                    );
                                  }).toList(),
                                  style: GoogleFonts.cairo(
                                    textStyle: const TextStyle(
                                      color: Color.fromRGBO(70, 70, 70, 1),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),

                                // DropdownButton for month selection
                                DropdownButton<String>(
                                  value: selectedValue, // Ensure selectedValue is set appropriately
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedValue = newValue!;
                                      getAdminArea(selectedValue);
                                      getAdminMso(selectedValue);
                                      getAdminCard(selectedValue);
                                    });
                                  },
                                  items: closedmonthList.map((month) {
                                    return DropdownMenuItem<String>(
                                      value: month,
                                      child: Text(month),
                                    );
                                  }).toList(),
                                  style: GoogleFonts.cairo(
                                    textStyle: const TextStyle(
                                      color: Color.fromRGBO(70, 70, 70, 1),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  hint: Text('Select'), // Text when no value is selected
                                ),
                              ],
                            ),

                            SizedBox(height: 20),

                            // Container with fixed height to display the selected UI
                            Container(
                              width: double.infinity, // Full width
                              height: 600, // Adjust the height as needed
                              child: getSelectedUI(),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /*SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 30,
                          ),
                          Padding(
                              padding: EdgeInsets.only(left: 32),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isAreaClicked = !isAreaClicked;
                                        if (isAreaClicked) {
                                          isMSOClicked = false;
                                          isStaffClicked = false;
                                        }
                                      });
                                    },
                                    child: Container(
                                      width: 80,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                            color: isAreaClicked ? Colors.green : Color.fromARGB(255, 135, 226, 249),
                                            offset: Offset(1.1, 4.0),
                                            blurRadius: 8.0,
                                          )
                                        ],
                                        color: isAreaClicked ? Color.fromARGB(255, 20, 206, 131) : Colors.cyan,
                                        borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(15),
                                          topLeft: Radius.circular(15),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Area',
                                          style: GoogleFonts.mPlus1(
                                            textStyle: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 25),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isMSOClicked = !isMSOClicked;
                                        if (isMSOClicked) {
                                          isAreaClicked = false;
                                          isStaffClicked = false;
                                        }
                                      });
                                    },
                                    child: Container(
                                      width: 80,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                            color: isMSOClicked ? Colors.green : Color.fromARGB(255, 135, 226, 249),
                                            offset: Offset(1.1, 4.0),
                                            blurRadius: 8.0,
                                          )
                                        ],
                                        color: isMSOClicked ? Color.fromARGB(255, 20, 206, 131) : Colors.cyan,
                                        borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(15),
                                          topLeft: Radius.circular(15),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'MSO',
                                          style: GoogleFonts.mPlus1(
                                            textStyle: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 25),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isStaffClicked = !isStaffClicked;
                                        if (isStaffClicked) {
                                          isAreaClicked = false;
                                          isMSOClicked = false;
                                        }
                                      });
                                    },
                                    child: Container(
                                      width: 80,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                            color: isStaffClicked ? Colors.green : Color.fromARGB(255, 135, 226, 249),
                                            offset: Offset(1.1, 4.0),
                                            blurRadius: 8.0,
                                          )
                                        ],
                                        color: isStaffClicked ? Color.fromARGB(255, 20, 206, 131) : Colors.cyan,
                                        borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(15),
                                          topLeft: Radius.circular(15),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Staff',
                                          style: GoogleFonts.mPlus1(
                                            textStyle: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )),
                          SizedBox(height: 20),
                          Visibility(visible: isAreaClicked, child: getAreaUI()),
                          Visibility(
                            visible: isMSOClicked,
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(width: 40),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#5C5EDD').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#738AE6'),
                                                    HexColor('#5C5EDD'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'MSO',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                    SizedBox(width: 20),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#158a42').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#52e389'),
                                                    HexColor('#158a42'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'MSO',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  children: [
                                    SizedBox(width: 40),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#5C5EDD').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#738AE6'),
                                                    HexColor('#5C5EDD'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'MSO',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                    SizedBox(width: 20),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#158a42').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#52e389'),
                                                    HexColor('#158a42'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'MSO',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          Visibility(
                            visible: isStaffClicked,
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(width: 40),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#1E1466').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#6F72CA'),
                                                    HexColor('#1E1466'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Staff',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                    SizedBox(width: 20),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#FF5287').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#FE95B6'),
                                                    HexColor('#FF5287'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Staff',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  children: [
                                    SizedBox(width: 40),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#1E1466').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#6F72CA'),
                                                    HexColor('#1E1466'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Staff',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                    SizedBox(width: 20),
                                    SizedBox(
                                      width: 130,
                                      child: Stack(
                                        children: <Widget>[
                                          Padding(
                                            padding: const EdgeInsets.only(top: 16, left: 8, right: 8, bottom: 16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                boxShadow: <BoxShadow>[
                                                  BoxShadow(
                                                    color: HexColor('#FF5287').withOpacity(0.6),
                                                    offset: const Offset(1.1, 4.0),
                                                    blurRadius: 8.0,
                                                  ),
                                                ],
                                                gradient: LinearGradient(
                                                  colors: <HexColor>[
                                                    HexColor('#FE95B6'),
                                                    HexColor('#FF5287'),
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
                                              child: const Padding(
                                                  padding: EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 8),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: <Widget>[
                                                      Text(
                                                        'Hi',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 8, bottom: 8),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.start,
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: <Widget>[
                                                            Text(
                                                              '',
                                                              style: TextStyle(
                                                                fontFamily: FitnessAppTheme.fontName,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 16,
                                                                letterSpacing: 0.2,
                                                                color: FitnessAppTheme.white,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Staff',
                                                        textAlign: TextAlign.center,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                          fontFamily: FitnessAppTheme.fontName,
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          letterSpacing: 0.2,
                                                          color: FitnessAppTheme.white,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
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
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),*/
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Stack(children: <Widget>[
                            Padding(
                              padding: const EdgeInsets.only(top: 16, right: 16.0, left: 16),
                              child: Container(
                                width: 500,
                                height: 240,
                                decoration: BoxDecoration(
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                      color: HexColor('#FFB295').withOpacity(0.6),
                                      offset: const Offset(1.1, 4.0),
                                      blurRadius: 8.0,
                                    ),
                                  ],
                                  gradient: LinearGradient(
                                    colors: <HexColor>[
                                      HexColor('#FA7D82'),
                                      HexColor('#FFB295'),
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
                                child: Column(
                                  // mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /* Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 10, left: 10),
                                          child: Container(
                                            width: 92,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(
                                                  8), // Adjust the radius as needed
                                              color: Colors.grey[
                                                  200], // Sets background color for the box
                                              border: Border.all(
                                                  color: Colors
                                                      .black), // Sets border color
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                      8.0), // Adjust padding as needed
                                              child: DropdownButton<String>(
                                                value: _selectedItem,
                                                onChanged: (String? newValue) {
                                                  // Accepts nullable String
                                                  setState(() {
                                                    _selectedItem = newValue;
                                                  });
                                                },
                                                underline:
                                                    Container(), // Removes the default underline
                                                dropdownColor: Colors.grey[
                                                    200], // Sets dropdown background color
                                                style: TextStyle(
                                                    color: Colors
                                                        .white), // Sets text color for dropdown values
                                                items: <String>[
                                                  'Option 1',
                                                  'Option 2',
                                                  'Option 3',
                                                  'Option 4'
                                                ].map((String value) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: value,
                                                    child: Text(
                                                      value,
                                                      style: GoogleFonts.mPlus1(
                                                        textStyle:
                                                            const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 10,
                                                          // fontWeight: FontWeight.bold
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),*/
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 10, left: 10),
                                          child: Text('Total Collected',
                                              style: GoogleFonts.mPlus1(
                                                textStyle: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              )),
                                        ),
                                        SizedBox(
                                          width: 55,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 15, left: 10),
                                          child: Container(
                                            width: 100,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8), // Adjust the radius as needed
                                              color: HexColor('#FA7D82'), // Sets background color for the box
                                              //  border: Border.all( color: Colors.black), // Sets border color
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 4), // Adjust padding as needed
                                              child: DropdownButton<String>(
                                                value: _selectedItem,
                                                onChanged: (String? newValue) {
                                                  // Accepts nullable String
                                                  setState(() {
                                                    _selectedItem = newValue;
                                                  });
                                                },
                                                underline: Container(), // Removes the default underline
                                                dropdownColor: Colors.grey[600], // Sets dropdown background color
                                                style: TextStyle(color: Colors.white), // Sets text color for dropdown values
                                                items: <String>[
                                                  'This Year',
                                                  'Last Week',
                                                  'This Month',
                                                  'Last Month'
                                                ].map((String value) {
                                                  return DropdownMenuItem<String>(
                                                    value: value,
                                                    child: Text(
                                                      value,
                                                      style: GoogleFonts.mPlus1(
                                                        textStyle: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          // fontWeight: FontWeight.bold
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('\$65,78,978',
                                              style: GoogleFonts.workSans(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                        SizedBox(
                                          width: 70,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10), // Adjust the padding as needed
                                          child: Row(
                                            children: [
                                              ValueArrow(value: 40), // Change the value here
                                              Text(
                                                '40%',
                                                style: GoogleFonts.workSans(
                                                  textStyle: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    // fontWeight: FontWeight.bold
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('Total Outstanding',
                                              style: GoogleFonts.mPlus1(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                        SizedBox(width: 50),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('Total Overdue',
                                              style: GoogleFonts.mPlus1(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('\$1,345',
                                              style: GoogleFonts.workSans(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                        SizedBox(width: 120),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('\$4,653',
                                              style: GoogleFonts.workSans(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('Total Clients',
                                              style: GoogleFonts.mPlus1(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 10),
                                          child: Text('88',
                                              style: GoogleFonts.workSans(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                        SizedBox(width: 130),
                                        Icon(
                                          Icons.account_box,
                                          color: Color.fromARGB(255, 71, 71, 71),
                                          size: 25,
                                        ),
                                        //SizedBox(width: 5),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 0, left: 1),
                                          child: Text('See All Clients',
                                              style: GoogleFonts.mPlus1(
                                                textStyle: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                                              )),
                                        ),
                                      ],
                                    ),
                                  ],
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
                          ]),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                              // Properties
                              width: 400.0,
                              height: 130.0,
                              padding: EdgeInsets.all(16.0),
                              margin: EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 234, 236, 242),
                                borderRadius: BorderRadius.circular(10.0),
                                /* boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: Offset(
                                      0, 3), // changes position of shadow
                                ),
                              ],*/
                              ),
                              // Child widget
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text('Task Summary',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 15,
                                              //fontWeight:FontWeight.bold
                                            ),
                                          )),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      SizedBox(width: 15),
                                      Text('6',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(color: Color.fromARGB(255, 165, 10, 10), fontSize: 30, fontWeight: FontWeight.bold),
                                          )),
                                      SizedBox(width: 95),
                                      Text('0',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(color: Color.fromARGB(255, 16, 152, 215), fontSize: 30, fontWeight: FontWeight.bold),
                                          )),
                                      SizedBox(
                                        width: 95,
                                      ),
                                      Text('0',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(color: Color.fromARGB(255, 8, 137, 6), fontSize: 30, fontWeight: FontWeight.bold),
                                          )),
                                    ],
                                  ),
                                  // SizedBox(height:10),
                                  Row(
                                    children: [
                                      //SizedBox(width:15),
                                      Text('OverDue',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              color: Color.fromARGB(255, 165, 10, 10),
                                              fontSize: 13,
                                              //fontWeight:FontWeight.bold
                                            ),
                                          )),
                                      SizedBox(width: 48),
                                      Text('Assigned',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              color: Color.fromARGB(255, 16, 152, 215),
                                              fontSize: 13,
                                              // fontWeight:FontWeight.bold
                                            ),
                                          )),
                                      SizedBox(
                                        width: 70,
                                      ),
                                      Text('New',
                                          style: GoogleFonts.nunitoSans(
                                            textStyle: const TextStyle(
                                              color: Color.fromARGB(255, 8, 137, 6),
                                              fontSize: 13,
                                              // fontWeight:FontWeight.bold
                                            ),
                                          )),
                                    ],
                                  )
                                ],
                              )),
                          Row(
                            children: [
                              Padding(
                                  padding: EdgeInsets.only(
                                    left: 20,
                                  ),
                                  child: Text('Details',
                                      style: GoogleFonts.nunitoSans(
                                        textStyle: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                                      )))
                            ],
                          ),
                          Row(
                            children: [
                              Row(
                                children: [
                                  Container(
                                      width: 145.0,
                                      height: 130.0,
                                      padding: EdgeInsets.all(16.0),
                                      margin: EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: Color.fromARGB(255, 245, 246, 250),
                                        borderRadius: BorderRadius.circular(10.0),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color.fromARGB(255, 213, 213, 213).withOpacity(0.5),
                                            spreadRadius: 3,
                                            blurRadius: 3,
                                            offset: Offset(0, 3), // changes position of shadow
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Row(children: [
                                            Icon(
                                              Icons.event_note,
                                              color: const Color.fromARGB(255, 17, 103, 174),
                                              size: 28,
                                            )
                                          ]),
                                          // SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('6',
                                                  style: GoogleFonts.nunitoSans(
                                                    textStyle: const TextStyle(color: Color.fromARGB(255, 66, 66, 66), fontSize: 30, fontWeight: FontWeight.bold),
                                                  )),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text('Todays Tasks',
                                                  style: GoogleFonts.nunitoSans(
                                                    textStyle: const TextStyle(
                                                      color: Color.fromARGB(255, 108, 108, 108),
                                                      fontSize: 11,
                                                      // fontWeight:FontWeight.bold
                                                    ),
                                                  ))
                                            ],
                                          )
                                        ],
                                      ))
                                ],
                              ),
                              // SizedBox(width:10),
                              Row(
                                children: [
                                  Container(
                                      width: 145.0,
                                      height: 130.0,
                                      padding: EdgeInsets.all(16.0),
                                      margin: EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: Color.fromARGB(255, 245, 246, 250),
                                        borderRadius: BorderRadius.circular(10.0),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color.fromARGB(255, 213, 213, 213).withOpacity(0.5),
                                            spreadRadius: 3,
                                            blurRadius: 3,
                                            offset: Offset(0, 3), // changes position of shadow
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Row(children: [
                                            Icon(
                                              Icons.note_alt,
                                              color: Color.fromARGB(255, 101, 17, 174),
                                              size: 28,
                                            )
                                          ]),
                                          // SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('3',
                                                  style: GoogleFonts.nunitoSans(
                                                    textStyle: const TextStyle(color: Color.fromARGB(255, 66, 66, 66), fontSize: 30, fontWeight: FontWeight.bold),
                                                  )),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text('Watchlist',
                                                  style: GoogleFonts.nunitoSans(
                                                    textStyle: const TextStyle(
                                                      color: Color.fromARGB(255, 108, 108, 108),
                                                      fontSize: 11,
                                                      // fontWeight:FontWeight.bold
                                                    ),
                                                  ))
                                            ],
                                          ),
                                        ],
                                      ))
                                ],
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Padding(
                                  padding: EdgeInsets.only(
                                    left: 20,
                                  ),
                                  child: Text('Recent',
                                      style: GoogleFonts.nunitoSans(
                                        textStyle: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                                      )))
                            ],
                          ),
                          Row(
                            children: [
                              Container(
                                  width: 45.0,
                                  height: 45.0,
                                  padding: EdgeInsets.only(left: 10, right: 8, top: 11, bottom: 8),
                                  margin: EdgeInsets.all(16.0),
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 212, 230, 238),
                                    borderRadius: BorderRadius.circular(13.0),
                                  ),
                                  child: Text('SQ',
                                      style: GoogleFonts.nunitoSans(
                                        textStyle: const TextStyle(color: Color.fromARGB(255, 9, 90, 131), fontSize: 15, fontWeight: FontWeight.bold),
                                      ))),
                              Container(
                                  width: 45.0,
                                  height: 45.0,
                                  padding: EdgeInsets.only(left: 13, top: 11, bottom: 8, right: 8),
                                  margin: EdgeInsets.all(16.0),
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 224, 203, 232),
                                    borderRadius: BorderRadius.circular(13.0),
                                  ),
                                  child: Text('SI',
                                      style: GoogleFonts.nunitoSans(
                                        textStyle: const TextStyle(color: Color.fromARGB(255, 83, 16, 130), fontSize: 15, fontWeight: FontWeight.bold),
                                      ))),
                              Container(
                                  width: 45.0,
                                  height: 45.0,
                                  padding: EdgeInsets.only(top: 11, left: 10, bottom: 8, right: 8),
                                  margin: EdgeInsets.all(16.0),
                                  decoration: BoxDecoration(
                                    color: Color.fromARGB(255, 244, 209, 228),
                                    borderRadius: BorderRadius.circular(13.0),
                                  ),
                                  child: Text('CE',
                                      style: GoogleFonts.nunitoSans(
                                        textStyle: const TextStyle(color: Color.fromARGB(255, 140, 9, 81), fontSize: 15, fontWeight: FontWeight.bold),
                                      )))
                            ],
                          ),
                          Row(children: [
                            SizedBox(width: 9),
                            Column(
                              children: [
                                Text('Sales',
                                    style: GoogleFonts.nunitoSans(
                                      textStyle: const TextStyle(
                                        color: Color.fromARGB(255, 108, 108, 108),
                                        fontSize: 10,
                                        // fontWeight:FontWeight.bold
                                      ),
                                    )),
                                Text('Quotations',
                                    style: GoogleFonts.nunitoSans(
                                      textStyle: const TextStyle(
                                        color: Color.fromARGB(255, 108, 108, 108),
                                        fontSize: 10,
                                        // fontWeight:FontWeight.bold
                                      ),
                                    )),
                              ],
                            ),
                            SizedBox(width: 30),
                            Column(
                              children: [
                                Text('Sales',
                                    style: GoogleFonts.nunitoSans(
                                      textStyle: const TextStyle(
                                        color: Color.fromARGB(255, 108, 108, 108),
                                        fontSize: 10,
                                        // fontWeight:FontWeight.bold
                                      ),
                                    )),
                                Text('Invoice',
                                    style: GoogleFonts.nunitoSans(
                                      textStyle: const TextStyle(
                                        color: Color.fromARGB(255, 108, 108, 108),
                                        fontSize: 10,
                                        // fontWeight:FontWeight.bold
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(width: 35),
                            Column(
                              children: [
                                Text('Customer ',
                                    style: GoogleFonts.nunitoSans(
                                      textStyle: const TextStyle(
                                        color: Color.fromARGB(255, 108, 108, 108),
                                        fontSize: 10,
                                        // fontWeight:FontWeight.bold
                                      ),
                                    )),
                                Text('Enquiry',
                                    style: GoogleFonts.nunitoSans(
                                      textStyle: const TextStyle(
                                        color: Color.fromARGB(255, 108, 108, 108),
                                        fontSize: 10,
                                        // fontWeight:FontWeight.bold
                                      ),
                                    ))
                              ],
                            )
                          ])
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ));
  }

  final GlobalKey<ScaffoldState>
      _scaffoldKey =
      GlobalKey<ScaffoldState>();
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

class ValueArrow
    extends StatelessWidget {
  final double
      value;

  const ValueArrow(
      {Key? key,
      required this.value})
      : super(key: key);

  @override
  Widget
      build(BuildContext context) {
    IconData
        iconData;
    Color
        color;

    if (value >
        0) {
      iconData = Icons.keyboard_arrow_up;
      color = Colors.green;
    } else if (value <
        0) {
      iconData = Icons.keyboard_arrow_down;
      color = Colors.red;
    } else {
      iconData = Icons.horizontal_rule; // You can change this to a neutral icon if needed
      color = Colors.grey;
    }

    return Icon(
      iconData,
      color: color,
      size: 30,
    );
  }
}
