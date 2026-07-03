import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/main.dart';
import 'package:lcolink/model/complaint.dart';
import 'package:lcolink/model/wallet.dart';
import 'package:lcolink/repository/other_repository.dart';
//import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HelpScreen
    extends StatefulWidget {
  const HelpScreen(
      {Key? key})
      : super(key: key);

  @override
  _HelpScreenState createState() =>
      _HelpScreenState();
}

class _HelpScreenState
    extends State<HelpScreen>
    with
        TickerProviderStateMixin {
  final ScrollController
      scrollController =
      ScrollController();
  final OtherRepository
      _otherRepository =
      OtherRepository();
  double
      topBarOpacity =
      0.0;
  String
      cmpCode =
      '';
  String
      utype =
      '';
  String
      techNm =
      '';
  late int
      empid;
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  String?
      curl;
  int?
      selectedLang;
  List<Transaction>
      walletList =
      [];
  List<Technician>
      userList =
      [];
  List<Detail>
      billInfo =
      [];
  double
      total =
      0;
  double
      dues =
      0;
  double
      advance =
      0;
  double
      balance =
      0;
  double
      disc =
      0;
  String
      cldate =
      '';
  int?
      wid;
  int?
      upwid;
  String
      clamount =
      '';
  bool
      isEmp =
      true;
  bool
      userWall =
      false;
  bool
      userWalNm =
      true;
  bool
      isReverse =
      false;
  bool
      isClose =
      false;
  bool
      _buttonDisabled =
      false;
  bool
      _rbuttonDisabled =
      false;
  String
      query =
      '';
  final textController =
      TextEditingController();
  bool
      isApplied =
      false;
  List<Transaction>
      applyFilters() {
    print(query);
    return walletList.where((customer) {
      return (query.isEmpty || (customer.reference!.toLowerCase()).contains(query.toLowerCase()) || (customer.description!.toLowerCase()).contains(query.toLowerCase()));
    }).toList();
  }

  @override
  void
      initState() {
    getWallet('');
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
    getDetails();
    //getUserList();
  }

  void
      getDetails() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      cmpCode = prefs.getString('cable')!;
      utype = prefs.getString('userType')!;
      techNm = prefs.getString('userName')!;
      userWalNm = (utype == 'A' || utype == 'S') ? true : false;
    });
  }

  getWallet(
      id) async {
    SharedPreferences
        prefs =
        await _prefs;

    showLoadingDialog(context);
    setState(() {
      curl = prefs.getString('curl');
      selectedLang = prefs.getInt('language')!;
      empid = prefs.getInt('empid')!;
      if (empid == id || id == '') {
        isEmp = true;
      } else {
        isEmp = false;
      }
    });
    print(prefs.getString('authtoken'));
    try {
      var response = await _otherRepository.getWall(curl, id, context);
      setState(() {
        print(response["data"]);
        if (response["data"]["transaction"].length > 0) {
          total = response["data"]["total"].toDouble();
          advance = response["data"]["advance"].toDouble();
          balance = response["data"]["balance"].toDouble();
          disc = response["data"]["discount"].toDouble();
          dues = total - (advance + balance);
          for (var i = 0; i < response['data'].length; i++) {
            walletList = List<Transaction>.from(response["data"]["transaction"].map((item) => Transaction.fromJson(item)));
          }
        } else {
          walletList = [];
        }
        if (response["data"]["closed"]["date"] == "" || response["data"]["closed"]["date"] == null) {
          cldate = "";
          wid = response["data"]["closed"]["wid"];
        } else {
          cldate = formattedDate(response["data"]["closed"]["date"]);
          wid = response["data"]["closed"]["wid"];
        }
        upwid = response["data"]["upto"]["wid"];
        clamount = response["data"]["closed"]["amount"].toString();
        if (id == '' && upwid == 0) {
          isClose = true;
        } else {
          isClose = false;
        }
        Navigator.pop(context);
      });
    } catch (_) {
      /* showToast("Unauthorized... Please Login");*/
    }
  }

  getUserList() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      utype = prefs.getString('userType')!;
      userWall = (utype == 'A' || utype == 'S') ? true : false;
    });

    try {
      var response = await _otherRepository.getUser(curl, context);
      setState(() {
        if (response["data"].length > 0) {
          for (var i = 0; i < response['data'].length; i++) {
            userList = List<Technician>.from(response["data"].map((item) => Technician.fromJson(item)));
          }
        }
      });
    } catch (_) {
      /* showToast("Unauthorized... Please Login");*/
    }
  }

  getBillinfo(
      id) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      var response = await _otherRepository.billInfo(curl, id, context);
      setState(() {
        if (response["data"]["reverse"] == "yes") {
          isReverse = true;
        } else {
          isReverse = false;
        }
        //print(response["data"]["reverse"]);
        for (var i = 0; i < response['data'].length; i++) {
          billInfo = List<Detail>.from(response["data"]["detail"].map((item) => Detail.fromJson(item)));
        }
      });
    } catch (_) {
      /* showToast("Unauthorized... Please Login");*/
    }
  }

  String
      formatDate(String originalDate) {
    if (originalDate ==
        "0000-00-00") {
      originalDate = "2023-10-26";
    }
    List<String>
        dateParts =
        originalDate.split('-'); // Split the date into year, month, and day
    return '${dateParts[2]}-${getMonthAbbreviation(int.parse(dateParts[1]))}-${dateParts[0].substring(2)}';
  }

  String
      formattedDate(String originalDate) {
    if (originalDate ==
        "0000-00-00 00:00:00") {
      originalDate = "2023-10-26 21:32:18";
    }
    List<String>
        parts =
        originalDate.split(' '); // Split the date and time
    List<String>
        dateParts =
        parts[0].split('-'); // Split the date into year, month, and day
    return '${dateParts[2]}-${getMonthAbbreviation(int.parse(dateParts[1]))}-${dateParts[0].substring(2)}';
  }

  String
      getMonthAbbreviation(int month) {
    const List<String>
        months =
        [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month -
        1];
  }

  String
      rupeeSymbol() {
    return String.fromCharCode(0x20B9);
  }

  Future<bool>
      getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 500));
    return true;
  }

  payment(
      paybal) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      utype = prefs.getString('userType')!;
      _buttonDisabled = true;
    });
    try {
      var requestBody = {
        "payment": paybal,
      };
      var response = await _otherRepository.wallPay(curl, requestBody);
      showToast(response['message']);
      Navigator.pop(context);
      _buttonDisabled = false;
      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          walletList = [];
          total = 0;
          dues = 0;
          advance = 0;
          balance = 0;
          disc = 0;
          getWallet('');
        });
      });
    } catch (_) {
      //showToast("Unauthorised!...");
    }
  }

  reversepay(
      billno) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      utype = prefs.getString('userType')!;
      _rbuttonDisabled = true;
    });
    try {
      var requestBody = {
        "billno": billno,
      };
      var response = await _otherRepository.billReverse(curl, requestBody);
      showToast(response['message']);
      Navigator.pop(context);
      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          _rbuttonDisabled = false;
          walletList = [];
          total = 0;
          dues = 0;
          advance = 0;
          balance = 0;
          disc = 0;
          getWallet('');
        });
      });
    } catch (_) {
      //showToast("Unauthorised!...");
    }
  }

  @override
  Widget
      build(BuildContext context) {
    return Container(
        color: const Color.fromRGBO(242, 243, 248, 1),
        width: MediaQuery.of(context).size.width,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(children: <Widget>[
            Visibility(
              visible: userWall,
              child: getUserUI(),
            ),
            Visibility(
              visible: (!userWall),
              child: getWalletUI(),
            ),
            getAppBarUI(),
            SizedBox(
              height: MediaQuery.of(context).padding.bottom,
            ),
            Visibility(
              visible: (!userWall),
              child: getCloseUI(),
            ),
            Visibility(
              visible: (!userWall),
              child: getListUI(),
            )
          ]),
        ));
  }

  Widget
      getCloseUI() {
    return Padding(
        padding: const EdgeInsets.only(top: 350, left: 12, right: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            wid != 0
                ? SizedBox(
                    width: 100,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // backgroundColor: wid == 0 ? Colors.grey : Colors.blueAccent,
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.all(4),
                      ),
                      onPressed: () {
                        print('old-$wid');
                        (wid != 0) ? getWallet('?closed=$wid') : null;
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text(
                                '${rupeeSymbol()} $clamount',
                                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                              ),
                              Text(
                                cldate,
                                style: const TextStyle(color: Colors.white, fontSize: 10),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_circle_left_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ))
                : SizedBox(
                    width: 10,
                  ),
            SizedBox(
                width: wid == 0 ? 250 : 180,
                child: TextField(
                  controller: textController,
                  onChanged: (value) {
                    setState(() {
                      query = value;
                      isApplied = true;
                    });
                    applyFilters();
                  },
                  decoration: const InputDecoration(
                    hintText: 'Enter....',
                    prefixIcon: Icon(Icons.search),
                  ),
                )),
            SizedBox(
                width: isClose ? 85 : 36,
                height: isClose ? 40 : 36,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isClose ? Colors.orangeAccent : Colors.blueAccent,
                    //backgroundColor: Color.fromARGB(255, 236, 236, 236),
                    padding: const EdgeInsets.all(4),
                  ),
                  child: isClose
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  '${rupeeSymbol()} $total',
                                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                                ),
                                const Text(
                                  'CLOSE',
                                  style: TextStyle(color: Colors.grey, fontSize: 10),
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Icon(
                              Icons.arrow_circle_right_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ],
                        ),
                  onPressed: () {
                    print('up-$upwid');
                    isEmp
                        ? showDialog(
                            context: context,
                            builder: (BuildContext context) {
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
                                    height: 150,
                                    padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
                                    margin: const EdgeInsets.only(top: 45),
                                    decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                      BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                    ]),
                                    child: Column(
                                      children: [
                                        const Text('Pay due amount?'),
                                        const SizedBox(height: 15),
                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                          ElevatedButton(
                                            child: const Text(
                                              "No",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                          ),
                                          ElevatedButton(
                                            child: const Text(
                                              "Yes",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: Colors.white,
                                              ),
                                            ),
                                            onPressed: () {
                                              _buttonDisabled ? null : payment(total);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: FitnessAppTheme.nearlyDarkBlue, // Fixed: Use backgroundColor
                                              foregroundColor: Colors.white, // Optional: Set text color
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(8.0),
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
                                              "assets/receive.gif",
                                              width: 72,
                                              height: 72,
                                            )),
                                      )), // top part
                                ]),
                              );
                            },
                          )
                        : upwid == 0
                            ? getWallet('')
                            : getWallet('?closed=$upwid');
                  },
                )),
          ],
        ));
  }

  Widget
      getUserUI() {
    return Padding(
        padding: EdgeInsets.only(
          top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 32,
          bottom: 62 + MediaQuery.of(context).padding.bottom,
        ),
        child: ListView.separated(
          itemCount: userList.length,
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              color: Color.fromARGB(255, 135, 207, 255),
              thickness: 0.5, // Adjust the thickness as needed
              height: 1.0, // Adjust the height as needed
            ); // Add a Divider between items
          },
          itemBuilder: (context, index) {
            final item = userList[index];
            return ListTile(
              onTap: () {
                setState(() {
                  userWall = false;
                  userWalNm = true;
                  techNm = item.name!;
                  walletList = [];
                  total = 0;
                  dues = 0;
                  advance = 0;
                  balance = 0;
                  disc = 0;
                  getWallet('/${item.empid}');
                });
              },
              title: Text(
                item.name!,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                item.mobile.toString(),
                style: const TextStyle(fontSize: 12),
              ),
            );
          },
        ));
  }

  Widget
      getListUI() {
    if (walletList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.only(top: 400),
        child: Center(
            child: Text(
          'No data found',
          style: TextStyle(
            fontSize: 16,
            color: Colors.blueGrey,
            fontWeight: FontWeight.bold,
          ),
        )),
      );
    } else {
      return Padding(
          padding: EdgeInsets.only(top: 400),
          child: ListView.separated(
            itemCount: isApplied ? applyFilters().length : walletList.length,
            separatorBuilder: (BuildContext context, int index) {
              return const Divider(
                color: Color.fromARGB(255, 135, 207, 255),
                thickness: 0.5, // Adjust the thickness as needed
                height: 10.0, // Adjust the height as needed
              ); // Add a Divider between items
            },
            itemBuilder: (context, index) {
              final item = isApplied ? applyFilters()[index] : walletList[index];
              final vdate = item.voucherdate == null ? '' : formattedDate(item.voucherdate!);
              final adate = item.approvedate == null ? '' : formattedDate(item.approvedate!);
              return ListTile(
                onTap: () {
                  getBillinfo(item.reference);
                  //final info = billInfo[0];
                  Future.delayed(Duration(seconds: 1), () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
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
                              height: 280,
                              padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 10),
                              margin: const EdgeInsets.only(top: 45),
                              decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                              ]),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Padding(
                                          padding: const EdgeInsets.only(top: 0.0),
                                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                            Text(
                                              'Voucher: $vdate',
                                              style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black),
                                            ),
                                            Text(
                                              'Appprove: $adate',
                                              style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black),
                                            ),
                                          ])),
                                      Padding(
                                          padding: const EdgeInsets.only(top: 8.0),
                                          child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                            Text(
                                              '${item.voucherNo}',
                                              style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black),
                                            ),
                                            Text(
                                              '${item.area}',
                                              style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black),
                                            ),
                                          ])),
                                    ],
                                  ),
                                  const Divider(),
                                  Text(
                                    'Ref : ${item.reference}',
                                    style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black, fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    '${item.description}',
                                    style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black),
                                  ),
                                  Text(
                                    '${item.note}',
                                    style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black),
                                  ),
                                  const Divider(),
                                  Row(mainAxisAlignment: MainAxisAlignment.end, children: <Widget>[
                                    Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.end, children: [
                                      Text(
                                        '${item.credit}',
                                        textAlign: TextAlign.end,
                                        style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black, fontWeight: FontWeight.w700),
                                      ),
                                      Text(
                                        '${item.debit}',
                                        textAlign: TextAlign.end,
                                        style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black, fontWeight: FontWeight.w700),
                                      ),
                                      Text(
                                        '${item.balance}',
                                        textAlign: TextAlign.end,
                                        style: const TextStyle(fontFamily: 'Roboto', fontSize: 12.0, color: Colors.black, fontWeight: FontWeight.w700),
                                      ),
                                    ]),
                                  ]),
                                  const SizedBox(height: 10),
                                  Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                                    Visibility(
                                        visible: isReverse && isEmp,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            _rbuttonDisabled ? null : reversepay(item.reference);
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: FitnessAppTheme.nearlyDarkBlue, // Fixed: Use backgroundColor
                                            foregroundColor: Colors.white, // Optional: Set text color
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(8.0),
                                            ),
                                          ),
                                          child: const Text(
                                            "Reverse",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              color: Colors.white,
                                            ),
                                          ),
                                        )),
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
                                        "assets/exchange.gif",
                                        width: 72,
                                        height: 72,
                                      )),
                                )), // top part
                          ]),
                        );
                      },
                    );
                  });
                },
                title: Text(
                  item.reference!,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blueGrey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${item.description}\n${item.area}',
                  style: const TextStyle(fontSize: 12),
                ),
                leading: Text(
                  '$vdate\n-\n$adate',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: Text(
                  item.credit != '0.00' ? item.credit! : item.debit!,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w700, color: item.credit != '0.00' ? Colors.black : Colors.red),
                ),
                minVerticalPadding: 10,
              );
            },
          ));
    }
  }

  Widget
      getWalletUI() {
    return FutureBuilder<bool>(
        future: getData(),
        builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox();
          } else {
            return SingleChildScrollView(
                controller: scrollController,
                child: Container(
                  color: FitnessAppTheme.background,
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsets.only(
                    top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 56,
                    bottom: 62 + MediaQuery.of(context).padding.bottom,
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: <Widget>[
                    Stack(children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: 0, right: 16.0, left: 16),
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          padding: const EdgeInsets.only(top: 16, bottom: 10, right: 8, left: 16),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text('${rupeeSymbol()} $total',
                                        style: GoogleFonts.workSans(
                                          textStyle: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                                        )),
                                  ),
                                  Expanded(
                                      child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Start: $cldate',
                                        style: GoogleFonts.workSans(
                                          textStyle: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        'End: -',
                                        style: GoogleFonts.workSans(
                                          textStyle: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )),
                                ],
                              ),
                              const SizedBox(height: 30),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Dues: $dues',
                                            style: GoogleFonts.workSans(
                                              textStyle: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                          Text(
                                            'Instal: -',
                                            style: GoogleFonts.workSans(
                                              textStyle: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                          Text(
                                            'Bal: $balance',
                                            style: GoogleFonts.workSans(
                                              textStyle: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      )),
                                  Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Def Con: $disc',
                                            style: GoogleFonts.workSans(
                                              textStyle: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                          Text(
                                            'Spcl Con:  $disc',
                                            style: GoogleFonts.workSans(
                                              textStyle: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ],
                                      )),
                                  Expanded(
                                    child: Text(
                                      'OMF:-',
                                      style: GoogleFonts.workSans(
                                        textStyle: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                      ),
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
                    ]),
                    /* SfCircularChart(
                        palette: const [
                          Color.fromRGBO(252, 106, 3, 1),
                          Color.fromRGBO(0, 168, 181, 1),
                          Color.fromRGBO(0, 100, 0, 1),
                          Color.fromRGBO(210, 20, 4, 1),
                          Color.fromRGBO(75, 83, 32, 1),
                          Color.fromRGBO(73, 76, 162, 1),
                          Color.fromRGBO(255, 205, 96, 1),
                        ],
                        legend: const Legend(
                          isVisible: true,
                          position: LegendPosition.top,
                        ),
                        series: <CircularSeries>[
                          DoughnutSeries<ChartData, String>(
                            dataSource: <ChartData>[
                              ChartData('Advance', advance),
                              ChartData('Balance', balance),
                              ChartData('Dues', dues),
                              ChartData('Discount', disc),
                            ],
                            xValueMapper: (ChartData data, _) => data.label,
                            yValueMapper: (ChartData data, _) => data.value,
                            innerRadius: '60%',
                            startAngle: 270,
                            endAngle: 90,
                            dataLabelMapper: (ChartData data, _) => (data.value).toString(),
                            dataLabelSettings: const DataLabelSettings(
                              color: Colors.amber,
                              isVisible: true, // Show data labels
                              labelPosition: ChartDataLabelPosition.inside, // Display labels inside the chart
                              labelAlignment: ChartDataLabelAlignment.middle, // Center-align the labels
                              labelIntersectAction: LabelIntersectAction.none, // Handle label intersections
                            ),
                            enableTooltip: true,
                            explode: true,
                            explodeIndex: 1,
                            selectionBehavior: SelectionBehavior(enable: true),
                          ),
                        ]), */
                  ]),
                ));
          }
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
                      'WALLET',
                      style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                    ),
                    Visibility(
                      visible: (userWalNm),
                      child: TextButton(
                          onPressed: () {
                            setState(() {
                              userWall = true;
                              userWalNm = false;
                              getUserList();
                            });
                          },
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                            const Icon(
                              Icons.arrow_back,
                              size: 20,
                            ),
                            Text(
                              techNm,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ])),
                    ),
                  ]))
            ],
          ),
        ),
      ],
    );
  }
}

class ChartData {
  ChartData(
      this.label,
      this.value);
  final String
      label;
  final double
      value;
}
