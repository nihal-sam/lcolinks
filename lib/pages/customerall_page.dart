// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/model/customerlist.dart';
import 'package:lcolink/pages/customer_detail.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:lcolink/ui_view/bottom_bar_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
//import 'package:qr_code_scanner/qr_code_scanner.dart';

class CustomerAllList
    extends StatefulWidget {
  CustomerAllList({
    Key?
        key,
  }) : super(key: key);

  @override
  _CustomerAllListState createState() =>
      _CustomerAllListState();
}

class _CustomerAllListState
    extends State<CustomerAllList>
    with
        TickerProviderStateMixin {
  List<AnimationController>
      _controllers =
      [];

  List<bool>
      selectedItems =
      [];
  final OtherRepository
      _otherRepository =
      OtherRepository();
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  List<Customer>
      customerList =
      [];
  String?
      curl;
  int?
      selectedLang;
  final ScrollController
      scrollController =
      ScrollController();
  double
      topBarOpacity =
      0.0;
  String
      selectedRadioOption =
      '';
  bool
      selectedActive =
      false;
  bool
      selectedIActive =
      false;
  String
      selectedPaid =
      '';
  List<String>
      streetList =
      [];
  List<String>
      msoList =
      [];
  String
      cmpCode =
      '';
  List
      queryList =
      [];
  List<bool>
      cardStates =
      [];
  late AnimationController
      _controller;

/*   final GlobalKey
      qrKey =
      GlobalKey(debugLabel: 'QR');
  late QRViewController
      _qrcontroller;
  String
      qrText =
      ""; */
/*   void
      reassemble() {
    super.reassemble();

    _qrcontroller.pauseCamera();
    _qrcontroller.resumeCamera();
  } */

  /* void _onQRViewCreated(
      QRViewController _qrcontroller) {
    this._qrcontroller =
        _qrcontroller;
    _qrcontroller.scannedDataStream.listen((scanData) {
      setState(() {
        qrText = scanData.code!;
      });
    });
  }

  void
      _startScan() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Scan QR Code'),
          content: Container(
            width: 300,
            height: 300,
            child: QRView(
              key: qrKey,
              onQRViewCreated: _onQRViewCreated,
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (_qrcontroller != null) {
                  _qrcontroller.pauseCamera();
                }
                Navigator.of(context).pop();
              },
              child: Text('Stop Scan'),
            ),
          ],
        );
      },
    ).then((_) {
      if (_qrcontroller != null) {
        _qrcontroller.dispose();
      }
    });
  } */

  @override
  void
      initState() {
    scrollController.addListener(() {
      if (scrollController.offset >= 32) {
        if (topBarOpacity != 1.0) {
          setState(() {
            topBarOpacity = 1.0;
          });
        }
      } else if (scrollController.offset <= 32 && scrollController.offset >= 0) {
        if (topBarOpacity != scrollController.offset / 32) {
          setState(() {
            topBarOpacity = scrollController.offset / 32;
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
    _controller =
        AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1), // Set the duration of rotation
    );
    _controller.repeat();
    Future.delayed(const Duration(milliseconds: 0),
        () {
      _scaffoldKey.currentState!.openDrawer();
      setState(() {
        isDrawerOpen = true;
      });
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

    /* if (_qrcontroller !=
        null) {
      _qrcontroller.dispose();
    } */
    super.dispose();
  }

  getListCustomer(
      status,
      payment,
      query) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      selectedLang = prefs.getInt('language')!;
    });
    try {
      var response = await _otherRepository.getAllCust(curl, context, status, payment, query);
      //print(response.statusCode);
      setState(() {
        selectedItems = List.generate(response['data'].length, (index) => false);
        for (int i = 0; i < response['data'].length; i++) {
          customerList = List<Customer>.from(response["data"].map((item) => Customer.fromJson(item)));
        }
        print(response['data'].length);
        count = response['data'].length;
        Navigator.pop(context); // Close the drawer
        isSync = false;
      });
    } catch (_) {
      print('length');
      setState(() {
        //Navigator.pop(context);
        showToast("No data found");
        isSync = false;
      });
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
              /*Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, bottom: 12 - 8.0 * topBarOpacity),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(
                      cmpCode,
                      style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                    ),
                    Text('${applyFilters().length} / $count'),
                  ]))*/
            ],
          ),
        ),
      ],
    );
  }

  GlobalKey<ScaffoldState>
      _scaffoldKey =
      GlobalKey<ScaffoldState>();
  bool
      isDrawerOpen =
      false;
  int count =
      0;
  int countms =
      0;
  String
      query =
      '';
  String
      queryRadio =
      '';
  bool
      queryActive =
      true;
  bool
      queryIActive =
      true;
  bool
      queryPaid =
      true;
  bool
      queryNPaid =
      true;
  bool
      queryDue =
      false;
  bool
      queryDueZero =
      false;
  bool
      isExpanded =
      false;
  final textController =
      TextEditingController();

  final searchController =
      TextEditingController();
  bool
      isApplied =
      false;
  bool
      isSync =
      false;
  List<Customer>
      applyFilters() {
    return customerList.where((customer) {
      return (queryRadio.isEmpty || (customer.contact!.toLowerCase()).contains(queryRadio.toLowerCase()) || (customer.codeNo!.toLowerCase()).contains(queryRadio.toLowerCase()) || (customer.doorNo!.toLowerCase()).contains(queryRadio.toLowerCase()) || (customer.name!.toLowerCase()).contains(queryRadio.toLowerCase()) || (customer.block!.toLowerCase()).contains(queryRadio.toLowerCase()) || (customer.smartCard!.toLowerCase()).contains(queryRadio.toLowerCase()) && (!queryDue || customer.pay != 0) && (!queryDueZero || customer.pay == 0));
    }).toList();
  }

  bool
      isChecked =
      false;
  bool
      isVisible =
      false;
  bool
      isSubmit =
      true;
  @override
  Widget
      build(BuildContext context) {
    double
        ptop =
        AppBar().preferredSize.height + MediaQuery.of(context).padding.top;
    return Container(
        color: FitnessAppTheme.background,
        child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: Color.fromARGB(5, 0, 0, 0),
          body: RefreshIndicator(
              onRefresh: () {
                return Future.delayed(
                  Duration(seconds: 1),
                  () {
                    setState(() {
                      isVisible = true;
                    });
                  },
                );
              },
              child: Stack(children: <Widget>[
                Column(
                  children: [
                    Visibility(
                      visible: isVisible,
                      child: Padding(
                          padding: EdgeInsets.only(top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top, bottom: MediaQuery.of(context).padding.bottom, right: 24, left: 24),
                          child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                            TextField(
                              controller: searchController,
                              readOnly: isChecked == true ? true : false,
                              decoration: InputDecoration(
                                labelText: 'Code, Name, Phone, Door, Card, Flat',
                                hintText: 'Enter....',
                                prefixIcon: Icon(Icons.filter_alt_outlined),
                                suffixIcon: Checkbox(
                                  value: isChecked,
                                  onChanged: (value) {
                                    setState(() {
                                      isChecked = value!;
                                      print(isChecked);
                                      if (!isChecked) {
                                        queryList = [];
                                        selectedItems = List.generate(count, (index) => false);
                                        countms = 0;
                                      } else {
                                        selectedItems = List.generate(count, (index) => true);
                                        final customerL = isApplied ? applyFilters().length : customerList.length;
                                        for (int index = 0; index < customerL; index++) {
                                          final customer = isApplied ? applyFilters()[index] : customerList[index];
                                          if (customer.pay!.toInt() > 0) {
                                            queryList.add(customer.cusId);
                                            countms = countms + (customer.pay)!.toInt();
                                          }
                                        }
                                      }
                                    });
                                  },
                                ),
                              ),
                              onSubmitted: (value) {
                                setState(() {
                                  queryRadio = searchController.text;
                                  isApplied = true;
                                  queryList = [];
                                  selectedItems = List.generate(count, (index) => false);
                                  countms = 0;
                                  applyFilters();
                                });
                              },
                            ),
                          ])),
                    ),
                    Expanded(
                        child: ListView.builder(
                      shrinkWrap: true,
                      controller: scrollController,
                      itemCount: isApplied ? applyFilters().length : customerList.length,
                      scrollDirection: Axis.vertical,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.only(top: isVisible == true ? ptop - 20 : ptop, bottom: 70),
                      itemBuilder: (context, index) {
                        final customer = isApplied ? applyFilters()[index] : customerList[index];
                        return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Card(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(color: Colors.white70, width: 1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            margin: const EdgeInsets.only(bottom: 0, left: 12.0, right: 12.0, top: 8.0),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                                Expanded(
                                    child: InkWell(
                                  onTap: () {
                                    //print(customer.cusId);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => CustomerDet(detailId: customer.cusId),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(selectedLang == 2 ? customer.nameTamil! : customer.name!.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 5.0),
                                      GestureDetector(
                                          onLongPress: () {
                                            Clipboard.setData(ClipboardData(text: customer.smartCard!));
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Copied smart card number')),
                                            );
                                          },
                                          child: Text(customer.smartCard!, style: const TextStyle(fontSize: 12))),
                                      const SizedBox(height: 5.0),
                                      Text(customer.strName!, style: const TextStyle(fontSize: 12)),
                                      const SizedBox(height: 5.0),
                                      Text('${customer.doorNo!}, ${customer.block}', style: const TextStyle(fontSize: 12)),
                                    ],
                                  ),
                                )),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      GestureDetector(
                                          onLongPress: () {
                                            Clipboard.setData(ClipboardData(text: customer.codeNo!));
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Copied code number')),
                                            );
                                          },
                                          child: Text(customer.codeNo!, style: const TextStyle(fontSize: 12))),
                                      const SizedBox(height: 5.0),
                                      GestureDetector(
                                          onTap: () {
                                            _makePhoneCall(customer.contact);
                                          },
                                          onLongPress: () {
                                            Clipboard.setData(ClipboardData(text: customer.contact!));
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text('Copied contact number')),
                                            );
                                          },
                                          child: Text(
                                            customer.contact!,
                                            style: const TextStyle(fontSize: 12),
                                            maxLines: 1,
                                            softWrap: true,
                                            overflow: TextOverflow.ellipsis,
                                          )),
                                      const SizedBox(height: 5.0),
                                      Text(customer.msoDetail!, style: const TextStyle(fontSize: 12)),
                                    ],
                                  ),
                                ),
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: customer.pay!.toInt() > 0
                                        ? Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: <Widget>[
                                              Text(
                                                customer.status == 'A' ? '' : 'INACTIVE',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.pinkAccent,
                                                ),
                                              ),
                                              Text(
                                                '${customer.pay!.toInt()}',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  fontFamily: FitnessAppTheme.fontName,
                                                  fontWeight: FontWeight.normal,
                                                  fontSize: 24,
                                                  letterSpacing: 0.0,
                                                  color: FitnessAppTheme.nearlyDarkBlue,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: <Widget>[
                                              Text(
                                                customer.status == 'A' ? '' : 'INACTIVE',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.pinkAccent,
                                                ),
                                              ),
                                            ],
                                          ),
                                  ),
                                ),
                                Checkbox(
                                  value: customer.pay!.toInt() > 0 ? selectedItems[index] : false,
                                  visualDensity: VisualDensity.compact,
                                  side: !isChecked ? BorderSide.none : BorderSide(width: 2, color: customer.pay!.toInt() > 0 ? Colors.amber : Colors.grey),
                                  onChanged: (customer.pay!.toInt() > 0 && isChecked)
                                      ? (value) {
                                          setState(() {
                                            selectedItems[index] = value ?? false;
                                            if (selectedItems[index]) {
                                              queryList.add(customer.cusId);
                                              countms = countms + (customer.pay)!.toInt();
                                            } else {
                                              queryList.remove(customer.cusId);
                                              countms = countms - customer.pay!;
                                            }
                                          });
                                        }
                                      : null,
                                )
                              ]),
                            ),
                          ),
                        ]);
                      },
                    ))
                  ],
                ),
                getAppBarUI(),
                Column(
                  children: <Widget>[
                    const Expanded(
                      child: SizedBox(),
                    ),
                    Transform(
                      transform: Matrix4.translationValues(0.0, 0.0, 0.0),
                      child: (queryList.isNotEmpty)
                          ? PhysicalShape(
                              color: Colors.white,
                              elevation: 32.0,
                              clipper: BottomNavClipper(),
                              child: SizedBox(
                                  height: 70,
                                  width: MediaQuery.of(context).size.width,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 8, left: 0, right: 24, bottom: 12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                                          const Text(
                                            'TOTAL :',
                                            style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.bold),
                                          ),
                                          SizedBox(width: 20),
                                          ElevatedButton(
                                              onPressed: () {
                                                isSubmit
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
                                                                    const Text('Did you pay group amount?'),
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
                                                                          payment(countms);
                                                                        },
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
                                                    : null;
                                              },
                                              style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, padding: const EdgeInsets.all(12)),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    '${rupeeSymbol()} $countms',
                                                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                                                  ),
                                                  SizedBox(width: 30),
                                                  Icon(
                                                    Icons.arrow_circle_right_rounded,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                ],
                                              )),
                                        ]),
                                      ],
                                    ),
                                  )))
                          : null,
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).padding.bottom,
                ),
              ])),
          drawerEnableOpenDragGesture: false,
          onDrawerChanged: (isClosed) {
            setState(() {
              isDrawerOpen = false;
            });
          },
          drawer: Drawer(
              child: Stack(children: [
            SizedBox(
              height: 120,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                const Text(
                  'Advance Search',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  width: 40,
                ),
                ElevatedButton(
                  child: isSync == true
                      ? RotationTransition(
                          turns: _controller,
                          child: Icon(
                            Icons.sync,
                            size: 20.0,
                          ),
                        )
                      : const Text('Submit'),
                  onPressed: () {
                    // Implement logic to apply filters here
                    setState(() {
                      isSync = true;
                      query = textController.text;
                      if ((queryActive == true && queryIActive == true) && (queryPaid == true && queryNPaid == true)) {
                        getListCustomer('3', '3', query);
                      } else if ((queryActive == false && queryIActive == true) && (queryPaid == true && queryNPaid == true)) {
                        getListCustomer('2', '3', query);
                      } else if (((queryActive == true && queryIActive == false)) && (queryPaid == true && queryNPaid == true)) {
                        getListCustomer('1', '3', query);
                      } else if ((queryActive == true && queryIActive == true) && (queryPaid == false && queryNPaid == true)) {
                        getListCustomer('3', '2', query);
                      } else if ((queryActive == true && queryIActive == true) && (queryPaid == true && queryNPaid == false)) {
                        getListCustomer('3', '1', query);
                      } else {
                        getListCustomer('0', '0', query);
                      }
                    });
                  },
                ),
              ]),
            ),
            Padding(
              padding: EdgeInsets.only(top: 80),
              child: ListView(padding: const EdgeInsets.only(top: 4.0, bottom: 20.0), children: <Widget>[
                TextField(
                  autofocus: true,
                  controller: textController,
                  decoration: const InputDecoration(
                    labelText: 'Name, Phone',
                    hintText: 'Enter....',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const ListTile(
                  title: Text(
                    'Status',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
                CheckboxListTile(
                  title: const Text('Active'),
                  value: queryActive,
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -2.0),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (value) {
                    setState(() {
                      queryActive = !queryActive;
                    });
                  },
                ),
                CheckboxListTile(
                  title: const Text('Inactive'),
                  value: queryIActive,
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -2.0),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (value) {
                    setState(() {
                      queryIActive = !queryIActive;
                    });
                  },
                ),
                const ListTile(
                  title: Text(
                    'Payment Status',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                ),
                CheckboxListTile(
                  title: const Text('Paid'),
                  value: queryPaid,
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -2.0),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (value) {
                    setState(() {
                      queryPaid = !queryPaid;
                    });
                  },
                ),
                CheckboxListTile(
                  title: const Text('Not Paid'),
                  value: queryNPaid,
                  dense: true,
                  visualDensity: const VisualDensity(vertical: -2.0),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (value) {
                    setState(() {
                      queryNPaid = !queryNPaid;
                    });
                  },
                ),
              ]),
            ),
          ])),
          floatingActionButton: Wrap(
            direction: !isDrawerOpen ? Axis.horizontal : Axis.vertical,
            children: <Widget>[
              GestureDetector(
                onLongPress: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: FloatingActionButton(
                  heroTag: 'Advance Search',
                  onPressed: () {
                    _scaffoldKey.currentState!.openDrawer();
                    setState(() {
                      isDrawerOpen = true;
                    });
                  },
                  mini: true,
                  child: ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(30)),
                      child: Image.asset(
                        "assets/search-book.gif",
                      )),
                ),
              ),
              Visibility(
                visible: isExpanded,
                child: FloatingActionButton(
                  heroTag: 'No due',
                  elevation: 5.0,
                  onPressed: () {
                    setState(() {
                      queryDueZero = true;
                      queryDue = false;
                      isApplied = true;
                      applyFilters();
                    });
                  },
                  mini: true,
                  backgroundColor: Colors.greenAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: const Text(
                    'NO DUE',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
              Visibility(
                visible: isExpanded,
                child: FloatingActionButton(
                  heroTag: 'Due',
                  elevation: 5.0,
                  onPressed: () {
                    setState(() {
                      queryDue = true;
                      queryDueZero = false;
                      isApplied = true;
                      applyFilters();
                    });
                  },
                  mini: true,
                  backgroundColor: Colors.orangeAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: const Text(
                    'DUE',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
              /* FloatingActionButton(
                heroTag: 'Active',
                elevation: 5.0,
                onPressed: () {
                  _startScan();
                },
                mini: true,
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: const Text(
                  'SCAN',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ) */
            ],
          ),
          floatingActionButtonLocation: isDrawerOpen ? FloatingActionButtonLocation.miniEndFloat : FloatingActionButtonLocation.miniStartFloat,
        ));
  }

  payment(
      pay) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      Navigator.pop(context);
      var requestBody = {
        "id": queryList,
        "amount": pay
      };
      var response = await _otherRepository.grouppay(curl, requestBody);
      showToast(response['message']);
      setState(() {
        queryList = [];
        selectedItems = List.generate(count, (index) => false);
        countms = 0;
        customerList = [];
        isChecked = false;
        isVisible = false;
      });
    } catch (_) {
      //showToast("Unauthorised!...");
    }
  }
}

String
    rupeeSymbol() {
  return String.fromCharCode(
      0x20B9);
}

// Function to make the phone call
_makePhoneCall(
    contact) async {
  final String
      phoneNumber =
      contact; // Replace with the desired phone number

  final Uri
      _phoneLaunchUri =
      Uri(
    scheme:
        'tel',
    path:
        phoneNumber,
  );

  if (await canLaunch(
      _phoneLaunchUri.toString())) {
    await launch(_phoneLaunchUri.toString());
  } else {
    throw 'Could not launch phone dialer';
  }
}
