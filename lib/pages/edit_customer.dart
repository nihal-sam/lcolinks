import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/model/customer.dart';
import 'package:lcolink/pages/login_page.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditCustomer
    extends StatefulWidget {
  const EditCustomer(
      {Key? key,
      required this.detailId})
      : super(key: key);
  final int?
      detailId;
  @override
  State<EditCustomer> createState() =>
      _EditCustomerState();
}

class _EditCustomerState
    extends State<EditCustomer>
    with
        TickerProviderStateMixin {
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
      cmpCode =
      '';
  String
      CINfo =
      '';
  final GlobalKey<ScaffoldState>
      _scaffoldKey =
      GlobalKey<ScaffoldState>();

  String?
      selectedOption;
  bool
      showFields =
      false;
  bool
      formSubmitted =
      false;
  bool
      fieldsEntered =
      false;

  final TextEditingController
      cusId =
      TextEditingController();
  final TextEditingController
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
      new_door_code =
      TextEditingController();
  final TextEditingController
      portion =
      TextEditingController();
  final TextEditingController
      name =
      TextEditingController();
  final TextEditingController
      cInfo =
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
      contact =
      TextEditingController();
  final TextEditingController
      msoname =
      TextEditingController();
  final TextEditingController
      pendingdue =
      TextEditingController();
  final TextEditingController
      laneinfo =
      TextEditingController();
  final TextEditingController
      subscription =
      TextEditingController();
  final TextEditingController
      installation =
      TextEditingController();
  final TextEditingController
      remark =
      TextEditingController();
  final TextEditingController
      tmpstatus =
      TextEditingController();
  final TextEditingController
      reason =
      TextEditingController();
  final TextEditingController
      package =
      TextEditingController();
  final TextEditingController
      followOn =
      TextEditingController();
  final TextEditingController
      followNote =
      TextEditingController();
  final TextEditingController
      stbno =
      TextEditingController();
  final TextEditingController
      stbstatus =
      TextEditingController();
  final TextEditingController
      notes =
      TextEditingController();
  final TextEditingController
      amount =
      TextEditingController();
  final TextEditingController
      bamount =
      TextEditingController();
  final TextEditingController
      concession =
      TextEditingController();
  final TextEditingController
      ccno =
      TextEditingController();
  final TextEditingController
      block =
      TextEditingController();
  final TextEditingController
      dateOfJoining =
      TextEditingController();
  List<String>
      options =
      [
    'Disconnection',
    'House Vacated',
    'T.V. Fault',
    'Free Line'
  ];

  final Map<String, String>
      optionsMap =
      {
    'Disconnection':
        'D.C',
    'House Vacated':
        'H.V',
    'T.V. Fault':
        'T.V',
    'Free Line':
        'F.L',
  };
  String
      billNo =
      '';
  /*  String
      strslno =
      ''; */
  String
      date =
      '';
  String
      amt =
      '';
  String
      payType =
      '';
  String
      pendingDue =
      '';
  int balance =
      0;
  String
      tmpStatus =
      '';
  String
      information =
      '';
  String
      msoDetail =
      '';
  String
      cname =
      "";
  String
      verifySmartCard =
      '';
  String
      status =
      '';
  bool
      _showSecondInputBox =
      false;
  late int
      isbamount;
  late int
      ispendingDue;
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  final payController =
      TextEditingController();
  final OtherRepository
      _otherRepository =
      OtherRepository();
  List<Pending>
      pendingList =
      [];
  double
      heightFold =
      70;
// AnimationController? _controllersComp;
// AnimationController? _controllersAcc;
  ScrollController
      _scrollController =
      ScrollController();
  bool
      isEditingEnabled =
      false;
  void
      _showOptionsDialog() {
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
          content: Stack(
            children: <Widget>[
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.only(left: 10, top: 45, right: 10, bottom: 20),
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Deactivate',
                      style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                    ),
                    StatefulBuilder(
                      builder: (BuildContext context, StateSetter setState) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: optionsMap.keys.map((option) {
                            return RadioListTile<String?>(
                              title: Text(option),
                              value: optionsMap[option],
                              groupValue: selectedOption,
                              onChanged: (String? value) {
                                setState(() {
                                  selectedOption = value;
                                });
                              },
                            );
                          }).toList(),
                        );
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          child: Text('Cancel'),
                          onPressed: () {
                            setState(() {
                              selectedOption = null; // Reset selected option on cancel
                            });
                            Navigator.of(context).pop();
                          },
                        ),
                        TextButton(
                          child: Text('Submit'),
                          onPressed: () {
                            if (selectedOption != null) {
                              setState(() {
                                formSubmitted = true;
                                showFields = false;
                              });

                              var requestBody = {
                                "CInfo": cInfo.text,
                                "Deactive": selectedOption!,
                                "PendingDue": 0
                              };
                              submitCus(requestBody, 'Deactivate');
                              setState(() {
                                selectedOption = null; // Reset selected option on submit
                              });
                              Navigator.of(context).pop();
                            } else {
                              // Optionally show an error if no option is selected
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Please select a reason')),
                              );
                            }
                          },
                        ),
                      ],
                    ),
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
                      "assets/choice.gif",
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

  void _showDetailsPopup(
      dbl,
      it) {
    final _formKey =
        GlobalKey<FormState>();
    installation.text =
        dbl;
    pendingdue.text =
        it;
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
          content: Stack(
            children: <Widget>[
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.only(left: 10, top: 45, right: 10, bottom: 20),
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
                  key: _formKey,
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
                          //  enabled: isEditingEnabled,
                          decoration: const InputDecoration(labelText: 'Amount', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                        )),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: TextFormField(
                          controller: concession,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          // enabled: isEditingEnabled,
                          decoration: const InputDecoration(labelText: 'Concession', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          // style: TextStyle(color: Colors.amber)
                        )),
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
                            keyboardType: TextInputType.number,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Balance', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            onFieldSubmitted: (value) {
                              if (int.tryParse(value) != null) {
                                int enteredAmount = int.parse(value);
                                int currentAmount = isbamount;
                                print(isbamount);
                                print(bamount.text);
                                print(enteredAmount <= currentAmount);
                                if (enteredAmount <= currentAmount) {
                                  // Reset the field to the current balance amount
                                  bamount.text = isbamount.toString();
                                }
                              }
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: installation,
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              labelText: 'Installation',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter Installing fee';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: TextFormField(
                          controller: pendingdue,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            labelText: 'Due(s)',
                          ),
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
                              if (_formKey.currentState!.validate()) {
                                // Original request body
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
                                  "NewSno": new_door_code.text,
                                  //"HouseNo": houseno.text,
                                  "StrName": selectedStreet,
                                  "DoorNo": doorno.text,
                                  "OldNO": oldno.text,
                                  "NewNO": newno.text,
                                  //"Block": flatname.text,
                                  //"Floor": int.tryParse(floor.text),
                                  "CInfo": cusnote.text,
                                  /* "LaneInfo": portion.text,
                              "AdditionalLine": additionalline,
                              "Side": side.text,
                              "Locality": locality.text, */
                                  "Amount": amount.text,
                                  "Balance": int.tryParse(bamount.text),
                                  "Concession": concession.text,
                                  //"AdditionalDetails": additionalDetails,
                                  "PendingDue": it, //pendingdue.text,
                                  "Installation": dbl //installation.text,
                                };

                                submitCus(requestBody, 'Rejoin');
                                Navigator.of(context).pop();
                              }
                            },
                          )),
                      /* 
                      TextButton(
                        child: Text('Submit'),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Collect the values from the popup fields
                            /* var additionalDetails = {
                              "Field1": installation.text,
                              "Field2": pendingdue.text,
                            }; */

                            // Original request body
                            var requestBody = {
                              "CodeNo": codeno.text,
                              "Name": name.text,
                              "NameTamil": nametamil.text,
                              "Area": selectedArea,
                              "Contact": contact.text,
                              "MsoDetail": msoname.text,
                              "Ccno": '-',
                              "SmartCard": stbno.text,
                              "VerifySmartCard": stbstatus.text,
                              "StrSlNO": strslno,
                              "NewSno": new_door_code.text,
                              //"HouseNo": houseno.text,
                              "StrName": selectedStreet,
                              "DoorNo": doorno.text,
                              "OldNO": oldno.text,
                              "NewNO": newno.text,
                              "Block": flatname.text,
                              //"Floor": int.tryParse(floor.text),
                              "CInfo": cusnote.text,
                              /* "LaneInfo": portion.text,
                              "AdditionalLine": additionalline,
                              "Side": side.text,
                              "Locality": locality.text, */
                              "Amount": amount.text,
                              "Balance": int.tryParse(bamount.text),
                              "Concession": concession.text,
                              //"AdditionalDetails": additionalDetails,
                              "PendingDue": pendingdue.text,
                              "Installation": installation.text, // Add the additional details here
                            };

                            submitCus(requestBody, 'Rejoin');
                            Navigator.of(context).pop();
                          }
                        },
                      ), */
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

  @override
  void
      initState() {
    getStreetList();
    getMSOList();
    getCustomerDet();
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
  }

  void
      dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool
      isLoading =
      false;
  List<Map<String, dynamic>>
      streetList =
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
  String?
      additionalline;
  List<String>
      msoList =
      [];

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

  getStreetList() async {
    SharedPreferences
        prefs =
        await _prefs;

    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      selectedLang = prefs.getInt('language')!;
    });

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

  getCustomerDet() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });

    print(prefs.getString('authtoken'));
    try {
      var response = await _otherRepository.getCustDet(curl, widget.detailId, context);

      setState(() {
        status = response["data"]["Status"]!;
      });
      CustomerData customer = CustomerData.fromJson(response["data"]);
      Adr address = Adr.fromJson(response['data']["adr"]);
      Acc account = Acc.fromJson(response['data']["acc"]);
      print(response);
      print(address.strName!);
      setState(() {
        //status = customer.status!;

        codeno.text = customer.codeNo!;
        name.text = customer.name!;
        cname = customer.name!;
        nametamil.text = customer.nameTamil!;
        selectedArea = customer.area!;
        contact.text = customer.contact!;
        msoname.text = customer.msoDetail!;
        stbno.text = customer.smartCard!;
        stbstatus.text = customer.verifySmartCard!;

        selectedStreet = address.strName!;
        strslno.text = address.strSlNO!;
        newno.text = address.newNO!;
        doorno.text = address.doorNo!;
        oldno.text = address.oldNO!;
        new_door_code.text = address.newSno!;
        side.text = address.side!;
        block.text = address.block!;
        houseno.text = address.houseNo!;
        locality.text = address.locality!;
        portion.text = address.laneInfo!;
        cInfo.text = address.cInfo!;
        CINfo = address.cInfo!;

        cusnote.text = account.information!;
        additionalline = account.additionalLine!;

        amount.text = account.amount!;
        concession.text = account.concession!;
        installation.text = account.installation!;
        pendingdue.text = account.pendingDue!;
        bamount.text = (account.balance!).toString();
        isbamount = account.balance!;
        ispendingDue = int.parse(account.pendingDue!);
        floor.text = (address.floor!).toString();
        _showSecondInputBox = (customer.msoDetail!).toLowerCase().contains('scv');
      });
    } catch (_) {}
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
                  cname,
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
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Padding(padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0), child: Text(CINfo)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: DropdownButtonFormField(
                  value: selectedOption,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedOption = newValue!;
                      formSubmitted = false;
                      showFields = newValue != 'Request';
                      cusId.clear();
                      //contact.clear();
                      print(selectedOption);
                    });
                  },
                  items: (status == 'A')
                      ? [
                          'Address Change',
                          'Account Change',
                          'Mobile no Change',
                          'STB Change',
                          'Deactivate',
                        ].map<DropdownMenuItem<String>>((String option) {
                          return DropdownMenuItem<String>(
                            value: option,
                            child: Text(option),
                          );
                        }).toList()
                      : [
                          'Rejoin',
                        ].map<DropdownMenuItem<String>>((String option) {
                          return DropdownMenuItem<String>(
                            value: option,
                            child: Text(option),
                          );
                        }).toList(),
                  decoration: const InputDecoration(
                    labelText: 'Request',
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.amber),
                    ),
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 16.0), child: _resetButton()),
              if (showFields)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (selectedOption == 'Address Change')
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _areadrop(),
                          _streetdrop(),
                          /* SizedBox(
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
                              },
                              items: selectedArea != null
                                  ? getStreetsForArea(selectedArea!).map<DropdownMenuItem<String>>((Map<String, dynamic> street) {
                                      return DropdownMenuItem<String>(
                                        value: street['StreetName'],
                                        child: Text(street['StreetName']),
                                      );
                                    }).toList()
                                  : [],
                            ),
                          ), */
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: strslno,
                              decoration: const InputDecoration(labelText: 'Street Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          /* Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: new_door_code,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'New Door Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ), */
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: doorno,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          /* Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: block,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Block', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ), */
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: oldno,
                              //enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Old Code/Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: newno,
                              decoration: const InputDecoration(labelText: 'New Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: flatname,
                              decoration: const InputDecoration(labelText: 'Flat Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          /*  SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: DropdownButtonFormField<String>(
                                decoration: const InputDecoration(labelText: 'Additional Line', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                                padding: const EdgeInsets.only(left: 16.0, right: 16),
                                value: additionalline,
                                onChanged: (String? newValue) {
                                  setState(() {
                                    additionalline = newValue!;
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
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: cInfo,
                              //enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          const SizedBox(height: 20),
                          _submitButton(() {
                            setState(() {
                              formSubmitted = true;
                              showFields = false;
                            });

                            var requestBody = {
                              "Area": selectedArea,
                              "StrName": selectedStreet,
                              "StrSlNO": strslno.text,
                              "NewSno": new_door_code.text,
                              //"Block": block.text,
                              "DoorNo": doorno.text,
                              "OldNO": oldno.text,
                              "NewNO": newno.text,
                              "Block": flatname.text,
                              //"AdditionalLine": additionalline,
                              "CInfo": cInfo.text
                            };
                            submitCus(requestBody, 'Address Change');
                          }),
                        ],
                      ),
                    if (selectedOption == 'Account Change')
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: name,
                              //  enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: nametamil,
                              //  enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'பெயர்', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: amount,
                              textAlign: TextAlign.end,
                              keyboardType: TextInputType.number,
                              //  enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Amount', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: bamount,
                              textAlign: TextAlign.end,
                              keyboardType: TextInputType.number,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Balance', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                              onFieldSubmitted: (value) {
                                if (int.tryParse(value) != null) {
                                  int enteredAmount = int.parse(value);
                                  int currentAmount = isbamount;
                                  if (enteredAmount <= currentAmount) {
                                    // Reset the field to the current balance amount
                                    bamount.text = isbamount.toString();
                                  }
                                }
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: concession,
                              textAlign: TextAlign.end,
                              keyboardType: TextInputType.number,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Concession', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                              // style: TextStyle(color: Colors.amber)
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: pendingdue,
                              textAlign: TextAlign.end,
                              keyboardType: TextInputType.number,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Pending Due', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                              onFieldSubmitted: (value) {
                                if (int.tryParse(value) != null) {
                                  int enteredAmount = int.parse(value);
                                  int currentAmount = ispendingDue;
                                  if (enteredAmount < ispendingDue) {
                                    // Reset the field to the current balance amount
                                    pendingdue.text = currentAmount.toString();
                                  }
                                }
                              },
                              // style: TextStyle(color: Colors.amber)
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: installation,
                              textAlign: TextAlign.end,
                              keyboardType: TextInputType.number,
                              // enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Installation', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                              // style: TextStyle(color: Colors.amber)
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16.0, right: 16),
                            child: TextFormField(
                              controller: cInfo,
                              //enabled: isEditingEnabled,
                              decoration: const InputDecoration(labelText: 'Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            ),
                          ),
                          const SizedBox(height: 20),
                          //if (isEditingEnabled)
                          _submitButton(() {
                            setState(() {
                              formSubmitted = true;
                              showFields = false;
                            });

                            var requestBody = {
                              "name": name.text,
                              "nametamil": nametamil.text,
                              "Amount": amount.text,
                              "Balance": bamount.text,
                              "Concession": concession.text,
                              "Installation": installation.text,
                              "PendingDue": int.parse(pendingdue.text),
                              "CInfo": cInfo.text,
                            };
                            submitCus(requestBody, 'Account Change');
                          }),
                        ],
                      ),
                    if (selectedOption == 'Mobile no Change')
                      Column(mainAxisSize: MainAxisSize.min, children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: contact,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Mobile no', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: cInfo,
                            //enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _submitButton(() {
                          setState(() {
                            formSubmitted = true;
                            showFields = false;
                          });

                          var requestBody = {
                            "contact": contact.text,
                            "CInfo": cInfo.text,
                          };
                          submitCus(requestBody, 'Mobile Change');
                        }),
                      ]),
                    if (selectedOption == 'STB Change')
                      Column(mainAxisSize: MainAxisSize.min, children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: stbno,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'STB', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            // style: TextStyle(color: Colors.amber)
                          ),
                        ),
                        _msodrop(),
                        /* 
                        SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: DropdownButtonFormField<String>(
                              value: msoname.text,
                              decoration: const InputDecoration(labelText: 'STB MSO Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                              padding: const EdgeInsets.only(left: 16.0, right: 16),
                              onChanged: (String? newValue) {
                                setState(() {
                                  msoname.text = newValue!;
                                  _showSecondInputBox = newValue.toLowerCase().contains('scv');
                                });
                              },
                              items: msoList.map((value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            )), */
                        /*  Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: msoname,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'MSO Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            // style: TextStyle(color: Colors.amber)
                            onChanged: (value) {
                              setState(() {
                                _showSecondInputBox = value.toLowerCase().contains('scv');
                              });
                            },
                          ),
                        ), */
                        Visibility(
                            visible: _showSecondInputBox,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 16.0, right: 16),
                              child: TextFormField(
                                controller: ccno,
                                // enabled: isEditingEnabled,
                                decoration: const InputDecoration(labelText: 'CC No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                                // style: TextStyle(color: Colors.amber)
                              ),
                            )),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: cInfo,
                            //enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _submitButton(() {
                          setState(() {
                            formSubmitted = true;
                            showFields = false;
                          });

                          var requestBody = {
                            "SmartCard": stbno.text,
                            "MsoDetail": msoname.text,
                            "Ccno": ccno.text,
                            "CInfo": cInfo.text,
                          };
                          submitCus(requestBody, 'STB Change');
                        }),
                      ]),
                    if (selectedOption == 'Deactivate')
                      Column(mainAxisSize: MainAxisSize.min, children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: cInfo,
                            //enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _submitButton(() {
                          _showOptionsDialog();
                          /*setState(() {
                            formSubmitted = true;
                            showFields = false;
                          });

                           var requestBody = {
                            "CInfo": cInfo.text,
                          };
                          submitCus(requestBody, 'Deactivate'); */
                        }),
                      ]),
                    if (selectedOption == 'Rejoin')
                      Column(mainAxisSize: MainAxisSize.min, children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: codeno,
                            readOnly: true,
                            decoration: const InputDecoration(labelText: 'Customer Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        _areadrop(),
                        _streetdrop(),
                        /* SizedBox(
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
                            )), */
                        /* SizedBox(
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
                            },
                            items: selectedArea != null
                                ? getStreetsForArea(selectedArea!).map<DropdownMenuItem<String>>((Map<String, dynamic> street) {
                                    return DropdownMenuItem<String>(
                                      value: street['StreetName'],
                                      child: Text(street['StreetName']),
                                    );
                                  }).toList()
                                : [],
                          ),
                        ), */
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: strslno,
                            decoration: const InputDecoration(labelText: 'Street Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: name,
                            //  enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Customer Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: nametamil,
                            //  enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Customer Tamil Name(Optional)', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: contact,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Mobile no', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: doorno,
                            // enabled: isEditingEnabled,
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
                        /* Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: new_door_code,
                            // enabled: isEditingEnabled,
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
                            controller: newno,
                            decoration: const InputDecoration(labelText: 'New Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        /*  Padding(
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
                        /* Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: houseno,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Flat No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ), */
                        /*  Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: floor,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Floor No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ), */
                        /* Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: locality,
                            decoration: const InputDecoration(labelText: 'Locality', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ), */
                        /*Padding(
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
                        /* SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: DropdownButtonFormField<String>(
                              decoration: const InputDecoration(labelText: 'Additional Line', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                              padding: const EdgeInsets.only(left: 16.0, right: 16),
                              value: additionalline,
                              onChanged: (String? newValue) {
                                setState(() {
                                  additionalline = newValue!;
                                });
                              },
                              items: lineList.map((value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            )), */
                        /* Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: dateOfJoining,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Date of Joining', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ), */
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: cInfo,
                            maxLines: 2,
                            //enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'Customer Notes', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                          ),
                        ),
                        _msodrop(),
                        /* SizedBox(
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
                            )), */
                        /* Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: msoname,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'STB MSO Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            // style: TextStyle(color: Colors.amber)
                            onChanged: (value) {
                              setState(() {
                                _showSecondInputBox = value.toLowerCase().contains('scv');
                              });
                            },
                          ),
                        ), */
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, right: 16),
                          child: TextFormField(
                            controller: stbno,
                            // enabled: isEditingEnabled,
                            decoration: const InputDecoration(labelText: 'STB Number', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                            // style: TextStyle(color: Colors.amber)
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
                        Visibility(
                            visible: _showSecondInputBox,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 16.0, right: 16),
                              child: TextFormField(
                                controller: ccno,
                                // enabled: isEditingEnabled,
                                decoration: const InputDecoration(labelText: 'STB CC-ID', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                                // style: TextStyle(color: Colors.amber)
                              ),
                            )),
                        const SizedBox(height: 20),
                        _submitButton(() {
                          _showDetailsPopup('0.00', '1');
                          /*setState(() {
                            formSubmitted = true;
                            showFields = false;
                          });
 
                          var requestBody = {
                            "CodeNo": codeno.text,
                            "Name": name.text,
                            "NameTamil": nametamil.text,
                            "Area": selectedArea,
                            "Contact": contact.text,
                            "MsoDetail": msoname.text,
                            "Ccno": '-',
                            "SmartCard": stbno.text,
                            "VerifySmartCard": stbstatus.text,
                            "StrSlNO": strslno,
                            "NewSno": new_door_code.text,
                            "HouseNo": houseno.text,
                            "StrName": selectedStreet,
                            "DoorNo": doorno.text,
                            "OldNO": oldno.text,
                            "NewNO": newno.text,
                            "Block": flatname.text,
                            "Floor": int.tryParse(floor.text),
                            "CInfo": cusnote.text,
                            "LaneInfo": portion.text,
                            "AdditionalLine": additionalline,
                            "Side": side.text,
                            "Locality": locality.text,
                            "Amount": amount.text,
                            "Balance": int.tryParse(bamount.text),
                            "Concession": concession.text,
                          };
                          submitCus(requestBody, 'Rejoin'); */
                        }),
                      ]),
                    const SizedBox(height: 20),
                  ],
                )
            ])));

    /*SizedBox(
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
                  ),
                ),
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
                    },
                    items: selectedArea != null
                        ? getStreetsForArea(selectedArea!).map<DropdownMenuItem<String>>((Map<String, dynamic> street) {
                            return DropdownMenuItem<String>(
                              value: street['StreetName'],
                              child: Text(street['StreetName']),
                            );
                          }).toList()
                        : [],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: strslno,
                    readOnly: true,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Street Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: newsno,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'New Door Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: portion,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Portion Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: codeno,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Customer Code', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: name,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Customer Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: nametamil,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Customer Tamil Name(Optional)', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: doorno,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: oldno,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Old Code/Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: newno,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'New Door No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: side,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Side', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: flatname,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Flat Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: houseno,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Flat No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: floor,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Floor No', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: locality,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Locality', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: state,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'State', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: pincode,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Pincode', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: cusnote,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Customer Note', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Additional Line', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      value: additionalline,
                      onChanged: (String? newValue) {
                        setState(() {
                          additionalline = newValue!;
                        });
                      },
                      items: lineList.map((value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    )),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: contact,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Mobile Number', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: msoname,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'STB MSO Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: stbno,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'STB Number', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: stbstatus,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'STB Status', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: amount,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Amount', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: bamount,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Balance Amount', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                    onChanged: (value) {
                      print(value);
                      print(isbamount);
                      if (double.tryParse(value) != null) {
                        double enteredAmount = double.parse(value);
                        double currentAmount = isbamount;
                        if (enteredAmount <= isbamount) {
                          // Reset the field to the current balance amount
                          bamount.text = currentAmount.toString();
                        }
                      }
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: TextFormField(
                    controller: concession,
                    keyboardType: TextInputType.number,
                    enabled: isEditingEnabled,
                    decoration: const InputDecoration(labelText: 'Concession Details', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
                    // style: TextStyle(color: Colors.amber)
                  ),
                ),
                const SizedBox(height: 20),
                if (isEditingEnabled) _submitButton(),
                SizedBox(height: 20),
              ],
            )));*/
  }

  /*var requestBody = {
        "CusId": widget.detailId,
        "CodeNo": codeno.text,
        "Area": selectedArea,
        "StrName": selectedStreet,
        "StrSlNO": strslno.text,
        "NewSno": newsno.text,
        "address": portion.text,
        "name": name.text,
        "nametamil": nametamil.text,
        "DoorNo": doorno.text,
        "OldNO": oldno.text,
        "NewNO": newno.text,
        "Side": side.text,
        "Block": flatname.text,
        "HouseNo": houseno.text,
        "Floor": int.tryParse(floor.text),
        "Locality": locality.text,
        "state": state.text,
        "pincode": pincode.text,
        "CInfo": cusnote.text,
        "AdditionalLine": additionalline,
        "contact": contact.text,
        "msodetail": msoname,
        "smartcard": stbno.text,
        "verifysmartcard": stbstatus.text,
        "Amount": amount.text,
        "Concession": concession.text,
        "Subscription": subscription.text,
        "Installation": installation.text,
        "Remark": remark.text,
        "TmpStatus": tmpstatus.text,
        "Reason": reason.text,
        "package": package.text,
        "cusnote": cusnote.text,
        "msodetail": msodetail.text,
        "smartcard": smartcard.text,
        "Ccno": ccno.text,
        "verifysmartcard": verifysmartcard.text,
        "HouseNo": houseno.text,
        "Block": block.text,
        "LaneInfo": laneinfo.text,
        "PendingDue": pendingdue.text,
        "Balance": balance.text,
        "Subscription": subscription.text,
        "Installation": installation.text,
        "Remark": remark.text,
        "TmpStatus": tmpstatus.text,
        "Reason": reason.text,
        "Information": information.text,
        "package": package.text,
        "custn":custn.text,
      };*/

  submitCus(
      request,
      type) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      var requestBody = {
        "cusId": widget.detailId,
        "type": type,
        "details": request
      };

      var response = await _otherRepository.customerRequest(curl, requestBody);
      showToast(response["message"]);
      setState(() {
        isLoading = false;
      });
      if (response['error'] == false) {
        Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => EditCustomer(detailId: widget.detailId),
          ),
        );
      }
    } catch (_) {
      //showToast("Try Again!");
    }
  }

  Widget
      _submitButton(VoidCallback onPressed) {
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
        onPressed: onPressed,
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

  Widget
      _resetButton() {
    return InkWell(
      onTap: () {
        setState(() {
          formSubmitted = false;
          showFields = false;
        });
      },
      child: const Text(
        'Reset',
        style: TextStyle(fontSize: 16, color: Colors.amber, fontWeight: FontWeight.w400),
      ),
    );
  }

  Widget
      _areadrop() {
    return SizedBox(
        width: MediaQuery.of(context).size.width,
        child: DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Book / Area Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
          value: getAreas().contains(selectedArea) ? selectedArea : null,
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
        ));
  }

  Widget
      _streetdrop() {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: DropdownButtonFormField<String>(
        decoration: const InputDecoration(labelText: 'Street Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
        value: getStreetsForArea(selectedArea!).contains(selectedStreet) ? selectedStreet : null,
        padding: const EdgeInsets.only(left: 16.0, right: 16),
        onChanged: (String? newValue) {
          setState(() {
            selectedStreet = newValue;
            strslno.text = getStreetCodeForName(selectedArea, newValue)!;
          });
        },
        items: selectedArea != null
            ? getStreetsForArea(selectedArea!).map<DropdownMenuItem<String>>((Map<String, dynamic> street) {
                return DropdownMenuItem<String>(
                  value: street['StreetName'],
                  child: Text(street['StreetName']),
                );
              }).toList()
            : [],
      ),
    );
  }

  Widget
      _msodrop() {
    return SizedBox(
        width: MediaQuery.of(context).size.width,
        child: DropdownButtonFormField<String>(
          value: msoList.contains(msoname.text) ? msoname.text : null,
          decoration: const InputDecoration(labelText: 'STB MSO Name', focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.amber)), labelStyle: TextStyle(color: Colors.black)),
          padding: const EdgeInsets.only(left: 16.0, right: 16),
          onChanged: (String? newValue) {
            setState(() {
              msoname.text = newValue!;
              _showSecondInputBox = newValue.toLowerCase().contains('scv');
            });
          },
          items: msoList.map((value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ));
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
