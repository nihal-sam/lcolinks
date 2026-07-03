import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/pages/home_screen.dart';
import 'package:lcolink/pages/login_page.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewCustomer
    extends StatefulWidget {
  const NewCustomer(
      {Key? key})
      : super(key: key);

  @override
  _NewCustomerState createState() =>
      _NewCustomerState();
}

class _NewCustomerState
    extends State<NewCustomer>
    with
        TickerProviderStateMixin {
  final OtherRepository
      _otherRepository =
      OtherRepository();
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  String?
      curl;
  ScrollController
      _scrollController =
      ScrollController();
  double
      topBarOpacity =
      0.0;
  TextEditingController
      textController =
      TextEditingController();
  bool
      isAssign =
      true;

  late Color
      stagecolor;
  late double
      isbamount;

  TextEditingController
      codeno =
      TextEditingController();
  final TextEditingController
      area =
      TextEditingController();
  final TextEditingController
      strname =
      TextEditingController();
  final TextEditingController
      strslno =
      TextEditingController();
  final TextEditingController
      newsno =
      TextEditingController();
  /* final TextEditingController
      portion =
      TextEditingController(); */
  final TextEditingController
      name =
      TextEditingController();
  final TextEditingController
      nametamil =
      TextEditingController();
  final TextEditingController
      newno =
      TextEditingController();
  final TextEditingController
      oldno =
      TextEditingController();
  final TextEditingController
      doorno =
      TextEditingController();
  final TextEditingController
      side =
      TextEditingController();
  final TextEditingController
      flatname =
      TextEditingController();
  final TextEditingController
      houseno =
      TextEditingController();
  final TextEditingController
      floor =
      TextEditingController();
  final TextEditingController
      locality =
      TextEditingController();
  final TextEditingController
      state =
      TextEditingController();
  final TextEditingController
      pincode =
      TextEditingController();
  final TextEditingController
      cusnote =
      TextEditingController();
  final TextEditingController
      additionalline =
      TextEditingController();
  final TextEditingController
      contact =
      TextEditingController();
  final TextEditingController
      msoname =
      TextEditingController();
  final TextEditingController
      stbno =
      TextEditingController();
  final TextEditingController
      stbstatus =
      TextEditingController();
  final TextEditingController
      amount =
      TextEditingController();
  final TextEditingController
      concession =
      TextEditingController();
  final TextEditingController
      ccno =
      TextEditingController();
  final TextEditingController
      bamount =
      TextEditingController();
  final TextEditingController
      dateOfJoining =
      TextEditingController();
  final TextEditingController
      installation =
      TextEditingController();
  final TextEditingController
      pendingdue =
      TextEditingController();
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
    getStreetList();
    getCodeNo();
    getMSOList();
    setState(() {
      amount.text = "0";
      concession.text = "0";
      bamount.text = "0";
      pendingdue.text = "1";
      installation.text = "0";
    });
  }

  void
      dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool
      isLoading =
      false;
  String
      cmpCode =
      "";
  List<Map<String, dynamic>>
      streetList =
      [];
  List<String>
      msoList =
      [];
  String?
      selectedStreet;
  String?
      selectedArea;
  List<String>
      lineList =
      [
    "",
    "2nd Line",
    "3rd Line",
    "4th Line",
    "5th Line",
  ];
  getStreetList() async {
    SharedPreferences
        prefs =
        await _prefs;

    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    print(prefs.getString("authtoken"));
    if (prefs.getString("authtoken") ==
        null) {
      prefs.clear();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
    }
    try {
      var response = await _otherRepository.getStreet(curl, context);

      setState(() {
        response['data'].forEach((area, streets) {
          for (int i = 0; i < streets.length; i++) {
            streetList.add(streets[i]);
          }
        });
      });
    } catch (_) {
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  getMSOList() async {
    SharedPreferences
        prefs =
        await _prefs;

    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      var response = await _otherRepository.getMSO(curl, context);
      setState(() {
        for (int i = 0; i < response['data'].length; i++) {
          msoList.add(response['data'][i]);
        }
      });
      print(msoList);
    } catch (_) {
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  getCodeNo() async {
    SharedPreferences
        prefs =
        await _prefs;

    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });

    try {
      var response = await _otherRepository.getCode(curl, context);
      bool isAlphanumeric = isAlphaNumeric(response['data']);
      int numericValues = getNumericValue(response['data']);

      setState(() {
        codeno.text = isAlphanumeric ? (numericValues + 1).toString() : response['data'];
      });
    } catch (_) {
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  getDoorCode(
      no) async {
    SharedPreferences
        prefs =
        await _prefs;

    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });

    try {
      var response = await _otherRepository.getDoor(curl, no, context);

      setState(() {
        newsno.text = response['data'];
      });
    } catch (_) {
      /* showToast("Unauthorized... Please Login");
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
      ); */
    }
  }

  bool isAlphaNumeric(
      String input) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(input);
  }

  int getNumericValue(
      String input) {
    int numericValue =
        0;
    for (int i = 0;
        i < input.length;
        i++) {
      int value = input.codeUnitAt(i);
      if (value >= 48 && value <= 57) {
        // if digit
        numericValue = numericValue * 10 + (value - 48);
      } else if ((value >= 65 && value <= 90) || (value >= 97 && value <= 122)) {
        // if alphabet
        numericValue = numericValue * 10 + (value - 64);
      }
    }
    return numericValue;
  }

  List<String>
      getAreas() {
    return streetList.map<String>((street) => street['Area']).toSet().toList();
  }

  List<Map<String, dynamic>>
      getStreetsForArea(String area) {
    return streetList.where((street) => street['Area'] == area).toList();
  }

  String? getStreetCodeForName(
      String? area,
      String? streetName) {
    if (area != null &&
        streetName != null) {
      // Find the street code based on the selected area and street name
      final street = streetList.firstWhere(
        (street) => street['Area'] == area && street['StreetName'] == streetName,
        orElse: () => {},
      );
      return street['StreetCode'];
    }
    return null;
  }

  submitCus(
      installation,
      pendingdue,
      amount,
      balance,
      concession) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      var requestBody = {
        "CodeNo": codeno.text,
        "Name": name.text,
        "NameTamil": nametamil.text,
        "Area": selectedArea,
        "Contact": contact.text,
        "MsoDetail": msoname.text,
        "Ccno": ccno.text,
        "SmartCard": stbno.text,
        "VerifySmartCard": stbstatus.text,
        "StrSlNO": strslno.text,
        "NewSno": newsno.text,
        "HouseNo": houseno.text,
        "StrName": selectedStreet,
        "DoorNo": doorno.text,
        "OldNO": oldno.text,
        "NewNO": newno.text,
        "Block": flatname.text,
        //"Floor": int.tryParse(floor.text),
        "CInfo": cusnote.text,
        //"LaneInfo": portion.text,
        //"AdditionalLine": additionalline.text,
        //"Side": side.text,
        //"Locality": locality.text,
        "Amount": amount,
        "Balance": int.tryParse(balance),
        "Concession": concession,
        "PendingDue": int.tryParse(pendingdue),
        "Installation": installation,
        "Subscription": 0,
        "Remark": "",
        "TmpStatus": "Yes",
        "Reason": "",
        "Information": "",
        "package": "",
      };

      var response = await _otherRepository.customerAdd(curl, requestBody);
      showToast(response["message"]);
      setState(() {
        isLoading = false;
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      });
    } catch (_) {
      showToast("Try Again!");
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _submitForm(
      String installation,
      String pendingdue,
      String amount,
      String balance,
      String concession) async {
    setState(() {
      isLoading = true;
    });

    print('Popup Field 1: $installation');
    print('Popup Field 2: $pendingdue');

    await submitCus(
        installation,
        pendingdue,
        amount,
        balance,
        concession);
  }

  Future<void>
      _showPopupDialog() async {
    final formKey =
        GlobalKey<FormState>();

    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          content: Stack(
            children: <Widget>[
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.only(left: 12, top: 45, right: 12, bottom: 20),
                margin: const EdgeInsets.only(top: 45),
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(0, 10),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const Text(
                        'Payment Details',
                        style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Row(mainAxisSize: MainAxisSize.min, children: <Widget>[
                        Expanded(
                          child: TextFormField(
                            controller: amount,
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            scrollPadding: EdgeInsets.all(0),
                            decoration: const InputDecoration(
                                labelText: 'Amount',
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.amber),
                                ),
                                labelStyle: TextStyle(color: Colors.black),
                                contentPadding: EdgeInsets.only(bottom: 0, top: 0)),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: TextFormField(
                          controller: concession,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          scrollPadding: EdgeInsets.all(0),
                          decoration: const InputDecoration(
                              labelText: 'Concession Details',
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.amber),
                              ),
                              labelStyle: TextStyle(color: Colors.black),
                              contentPadding: EdgeInsets.only(bottom: 0, top: 0)),
                        ))
                      ]),
                      const SizedBox(height: 30),
                      const Text(
                        'Pending(s)',
                        style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Row(mainAxisSize: MainAxisSize.min, children: <Widget>[
                        Expanded(
                            child: TextFormField(
                          controller: bamount,
                          textAlign: TextAlign.center,
                          scrollPadding: EdgeInsets.all(0),
                          keyboardType: TextInputType.number,
                          // enabled: isEditingEnabled,
                          decoration: const InputDecoration(
                              labelText: 'Balance',
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.amber),
                              ),
                              labelStyle: TextStyle(color: Colors.black),
                              contentPadding: EdgeInsets.only(bottom: 0, top: 0)),
                          onChanged: (value) {
                            if (double.tryParse(value) != null) {
                              double enteredAmount = double.parse(value);
                              double currentAmount = isbamount;
                              if (enteredAmount <= isbamount) {
                                // Reset the field to the current balance amount
                                bamount.text = currentAmount.toString();
                              }
                            }
                          },
                        )),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: TextFormField(
                          controller: installation,
                          textAlign: TextAlign.center,
                          scrollPadding: EdgeInsets.all(0),
                          decoration: const InputDecoration(
                              labelText: 'Installation',
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.amber),
                              ),
                              labelStyle: TextStyle(color: Colors.black),
                              contentPadding: EdgeInsets.only(bottom: 0, top: 0)),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Installing fee';
                            }
                            return null;
                          },
                        )),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: TextFormField(
                          controller: pendingdue,
                          textAlign: TextAlign.center,
                          scrollPadding: EdgeInsets.all(0),
                          decoration: const InputDecoration(
                              labelText: 'Due(s)',
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.amber),
                              ),
                              labelStyle: TextStyle(color: Colors.black),
                              contentPadding: EdgeInsets.only(bottom: 0, top: 0)),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Dues';
                            }
                            return null;
                          },
                        )),
                      ]),
                      const SizedBox(height: 40),
                      Container(
                        width: MediaQuery.of(context).size.width / 3.5,
                        height: 38,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: const BorderRadius.all(Radius.circular(5)),
                            boxShadow: <BoxShadow>[
                              BoxShadow(color: Colors.grey.shade200, offset: Offset(2, 4), blurRadius: 5, spreadRadius: 2)
                            ],
                            gradient: const LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [
                              Colors.orangeAccent,
                              Colors.orangeAccent
                            ])),
                        child: MaterialButton(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Visibility(
                                visible: !isLoading,
                                child: const Text(
                                  'Confirm',
                                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w400),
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
                            if (formKey.currentState!.validate()) {
                              Navigator.of(context).pop();
                              _submitForm(installation.text, pendingdue.text, amount.text, bamount.text, concession.text);
                            }
                          },
                        ),
                      )
                    ],
                  ),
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
                      "assets/receipt.gif",
                      width: 72,
                      height: 72,
                    ),
                  ),
                ),
              ), // top part
            ],
          ),
        );
      },
    );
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
            BoxShadow(color: Colors.grey.shade200, offset: Offset(2, 4), blurRadius: 5, spreadRadius: 2)
          ],
          gradient: const LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight, colors: [
            Colors.orangeAccent,
            Colors.orangeAccent
          ])),
      child: MaterialButton(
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
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 1.0,
              ),
            ),
          ],
        ),
        onPressed: () async {
          await _showPopupDialog();
        },
      ),
    );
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
                child: Text(
                  "NEW CUSTOMER",
                  style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                ),
              )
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
          top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 42,
          bottom: 2 + MediaQuery.of(context).padding.bottom,
        ),
        child: SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 20,
                ),
                /* Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: codeno,
                    readOnly: true,
                    decoration: const InputDecoration(
                        labelText: 'Code No',
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.amber),
                        ),
                        labelStyle: TextStyle(color: Colors.black)),
                  ),
                ), */
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Book / Area Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                      value: selectedArea,
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedArea = newValue;
                          selectedStreet = null;
                        });
                      },
                      items: getAreas().map<DropdownMenuItem<String>>((String area) {
                        return DropdownMenuItem<String>(
                          value: area,
                          child: Text(area),
                        );
                      }).toList(),
                    )),
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Street Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                      value: selectedStreet,
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedStreet = newValue;
                          strslno.text = getStreetCodeForName(selectedArea, newValue)!;
                        });
                        getDoorCode(strslno.text);
                      },
                      items: selectedArea != null
                          ? getStreetsForArea(selectedArea!).map<DropdownMenuItem<String>>((Map<String, dynamic> street) {
                              return DropdownMenuItem<String>(
                                value: street['StreetName'],
                                child: Text(street['StreetName']),
                              );
                            }).toList()
                          : [],
                    )),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: strslno,
                    decoration: const InputDecoration(labelText: 'Street Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                /*Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: newsno,
                    readOnly: true,
                    decoration: const InputDecoration(labelText: 'New Door Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ), */
                /* Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: portion,
                    decoration: const InputDecoration(labelText: 'Portion Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ), */
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: name,
                    decoration: const InputDecoration(labelText: 'Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: nametamil,
                    decoration: const InputDecoration(labelText: 'Tamil Name(Optional)', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: contact,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Mobile Number', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: doorno,
                    decoration: const InputDecoration(labelText: 'Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: oldno,
                    decoration: const InputDecoration(labelText: 'Old Code/Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                /*Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: dateOfJoining,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Date of Joining', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),*/
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: newno,
                    decoration: const InputDecoration(labelText: 'New Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                /* Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: side,
                    decoration: const InputDecoration(labelText: 'Side', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ), */
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: flatname,
                    decoration: const InputDecoration(labelText: 'Flat Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                /*Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: houseno,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Flat No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: floor,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Floor No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: locality,
                    decoration: const InputDecoration(labelText: 'Locality', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ), 
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: state,
                    decoration: const InputDecoration(labelText: 'State', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: pincode,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Pincode', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),*/
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: cusnote,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Customer Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                /* SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Additional Line', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      onChanged: (String? newValue) {
                        setState(() {
                          additionalline.text = newValue!;
                        });
                      },
                      items: lineList.map((value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    )),
                 */
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'STB MSO Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      onChanged: (String? newValue) {
                        setState(() {
                          msoname.text = newValue!;
                        });
                      },
                      items: msoList.map((value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    )),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: stbno,
                    decoration: const InputDecoration(labelText: 'STB Number', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: stbstatus,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'STB Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: ccno,
                    // enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'STB CC-ID', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                    // style: TextStyle(color: Colors.amber)
                  ),
                ),
                const SizedBox(height: 20),
                _submitButton(),
                SizedBox(height: 20),
              ],
            )));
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
        ]),
      ),
    );
  }
}
