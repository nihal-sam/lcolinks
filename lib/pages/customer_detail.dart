import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/model/customer.dart';
//import 'package:lcolink/pages/customerlist_page.dart';
import 'package:lcolink/pages/edit_customer.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:lcolink/ui_view/bottom_bar_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';

class CustomerDet
    extends StatefulWidget {
  const CustomerDet(
      {Key? key,
      required this.detailId})
      : super(key: key);

  final int?
      detailId;
  @override
  _CustomerDetState createState() =>
      _CustomerDetState();
}

class _CustomerDetState
    extends State<CustomerDet>
    with
        TickerProviderStateMixin {
  /* final _foldingCellKeyAdd =
      GlobalKey<SimpleFoldingCellState>();
  final _foldingCellKeyAcc =
      GlobalKey<SimpleFoldingCellState>();
  final _foldingCellKeyPay =
      GlobalKey<SimpleFoldingCellState>();
  final _foldingCellKeyComp =
      GlobalKey<SimpleFoldingCellState>(); */
  AnimationController?
      _controllersAcc;
  AnimationController?
      _controllersComp;

  final OtherRepository
      _otherRepository =
      OtherRepository();
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  final ScrollController
      scrollController =
      ScrollController();
  double
      topBarOpacity =
      0.0;
  String
      cmpCode =
      '';
  String?
      curl;
  int?
      selectedLang;
  String
      cname =
      '';
  String
      contact =
      '';
  String
      msoDetail =
      '';
  String
      smartCard =
      '';
  String
      verifySmartCard =
      '';
  String
      status =
      '';
  String
      codeNo =
      '';
  String
      area =
      '';
  String
      houseNo =
      '';
  String
      strName =
      '';
  String
      doorNo =
      '';
  String
      newNO =
      '';
  String
      oldNO =
      '';
  String
      block =
      '';
  int floor =
      0;
  String
      cInfo =
      '';
  String
      laneInfo =
      '';
  String
      additionalLine =
      '';
  String
      side =
      '';
  String
      locality =
      '';
  String
      amount =
      '';
  String
      pendingDue =
      '';
  int balance =
      0;
  int subscription =
      0;
  String
      installation =
      '';
  String
      concession =
      '';
  String
      remark =
      '';
  String
      tmpStatus =
      '';
  String
      reason =
      '';
  String
      information =
      '';
  String
      addLine =
      '';
  String
      package =
      '';
  String
      msoname =
      '';
  String
      followOn =
      '';
  String
      followNote =
      '';
  String
      billNo =
      '';
  String
      date =
      '';
  String
      formatDate =
      '';
  String
      amt =
      '';
  String
      payType =
      '';
  List<Pending>
      pendingList =
      [];
  double
      grandTot =
      0;
  double
      subgrandTot =
      0;
  double
      heightFold =
      70;
  bool
      isLoading =
      false;
  bool
      isOpen =
      false;
  TextEditingController
      textController =
      TextEditingController();
  final discController =
      TextEditingController();
  final spclController =
      TextEditingController();
  final payController =
      TextEditingController();
  final conController =
      TextEditingController();
  List<String>
      requestList =
      [];
  List<String>
      connectList =
      [];
  String
      selectedOption =
      '';
  final _requestController =
      TextEditingController();
  final _connectionController =
      TextEditingController();
  bool
      isAccount =
      false;
  bool
      _buttonDisabled =
      false;
  bool
      isComplaint =
      false;
  bool
      isChecked =
      false;
  String
      advancepay =
      'Dues';
  String
      advancetot =
      '0';
  bool
      isSubmit =
      true;
  bool
      isDisable =
      false;
  bool
      isClicked =
      true;
  bool
      billShow =
      false;
  List<Comp>
      compList =
      [];
  List<dynamic>
      payArr =
      [];
  List<dynamic>
      advc =
      [];
  double
      con =
      0;
  int numberOfPackages =
      0;
  void
      updateTotal() {
    double
        newTot =
        0;
    int len =
        0;
    for (var i = 0;
        i < pendingList.length;
        i++) {
      if (pendingList[i].isSelected) {
        newTot += (pendingList[i].total!).toDouble();
        len += 1;
      }
    }
    setState(() {
      grandTot = newTot;
      double tTot;
      double sTot;
      double aTot;
      double? result;
      double? conresult;
      double? amtresult;
      double? discresult;
      double? spclresult;
      result = double.tryParse(payController.text);
      conresult = double.tryParse(conController.text);
      amtresult = double.tryParse(amount);
      discresult = double.tryParse(discController.text);
      spclresult = double.tryParse(spclController.text);
      if (result == 0.0 && (discresult == null || discresult == 0.0) && (spclresult == null || spclresult == 0.0)) {
        if (conresult != 0.0) {
          aTot = newTot;
          subgrandTot = aTot - con;
        } else {
          subgrandTot = newTot;
        }
        advancepay = '$len Dues';
        advancetot = '0';
      } else if (result == 0.0 && (discresult != null || discresult != 0.0) && (spclresult == null || spclresult == 0.0)) {
        if (conresult != 0.0) {
          aTot = newTot - discresult!;
          subgrandTot = aTot - con;
        } else {
          subgrandTot = newTot - discresult!;
        }
        advancepay = '$len Dues, Adj';
        advancetot = '0';
      } else if (result != 0.0 && (discresult == null || discresult == 0.0) && (spclresult == null || spclresult == 0.0)) {
        tTot = amtresult! * result!;
        if (conresult != 0.0) {
          aTot = newTot + tTot;
          subgrandTot = aTot - con;
        } else {
          subgrandTot = newTot + tTot;
        }
        advancepay = '$len Dues, Adv';
        advancetot = (tTot.toInt()).toString();
      } else if (result != 0.0 && (discresult != null || discresult != 0.0) && (spclresult == null || spclresult == 0.0)) {
        tTot = amtresult! * result!;
        sTot = newTot + tTot;
        if (conresult != 0.0) {
          aTot = sTot - discresult!;
          subgrandTot = aTot - con;
        } else {
          subgrandTot = sTot - discresult!;
        }
        advancepay = '$len Dues, Adv, Adj';
        advancetot = (tTot.toInt()).toString();
      } else if (result == 0.0 && (discresult == null || discresult == 0.0) && (spclresult != null || spclresult != 0.0)) {
        tTot = amtresult! * result!;
        sTot = newTot + tTot;
        if (conresult != 0.0) {
          aTot = sTot - spclresult!;
          subgrandTot = aTot - con;
        } else {
          subgrandTot = sTot - spclresult!;
        }
        advancepay = '$len Dues, Disc';
        advancetot = (tTot.toInt()).toString();
      } else if (result == 0.0 && (discresult != null || discresult != 0.0) && (spclresult != null || spclresult != 0.0)) {
        if (conresult != 0.0) {
          aTot = newTot - (discresult! + spclresult!);
          subgrandTot = aTot - con;
        } else {
          subgrandTot = newTot - (discresult! + spclresult!);
        }
        advancepay = '$len Dues, Disc, Adj';
        advancetot = '0';
      } else if (result != 0.0 && (discresult == null || discresult == 0.0) && (spclresult != null || spclresult != 0.0)) {
        tTot = amtresult! * result!;
        if (conresult != 0.0) {
          aTot = (newTot + tTot) - spclresult!;
          subgrandTot = aTot - con;
        } else {
          subgrandTot = (newTot + tTot) - spclresult!;
        }
        advancepay = '$len Dues, Adv, Disc';
        advancetot = (tTot.toInt()).toString();
      } else if (result != 0.0 && (discresult != null || discresult != 0.0) && (spclresult != null || spclresult != 0.0)) {
        tTot = amtresult! * result!;
        sTot = newTot + tTot;
        if (conresult != 0.0) {
          aTot = sTot - (discresult! + spclresult!);
          subgrandTot = aTot - con;
        } else {
          subgrandTot = sTot - (discresult! + spclresult!);
        }
        advancepay = '$len Dues, Adv, Disc, Adj';
        advancetot = (tTot.toInt()).toString();
      }
    });
  }

  @override
  void
      initState() {
    super.initState();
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
    _controllersAcc =
        AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _controllersAcc?.reverse();
    _controllersComp =
        AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _controllersComp?.reverse();

    getCustomerDet();
    getComp();
    getPendingDet();
    _getDevices();
  }

  BlueThermalPrinter
      printer =
      BlueThermalPrinter.instance;
  List<BluetoothDevice>
      _devices =
      [];
  BluetoothDevice?
      _selectedDevice;
  bool
      _isConnected =
      false;

  @override
  void
      dispose() {
    super.dispose();
  }

  String
      formattedDate(originalDate) {
    String
        _getMonthAbbreviation(int month) {
      const List<String> months = [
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
      return months[month - 1];
    }

    List<String>
        parts =
        originalDate.split(' '); // Split the date and time
    //print(parts);
    List<String>
        dateParts =
        parts[0].split('-'); // Split the date into year, month, and day
    //print(parts);
    return '${dateParts[2]}-${_getMonthAbbreviation(int.parse(dateParts[1]))}-${dateParts[0]}';
  }

  getCustomerDet() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      selectedLang = prefs.getInt('language')!;
      payController.text = '0';
    });
    //print(widget.detailId);
    try {
      var response = await _otherRepository.getCustDet(curl, widget.detailId, context);
      CustomerData customer = CustomerData.fromJson(response["data"]);
      Adr address = Adr.fromJson(response['data']["adr"]);
      Acc account = Acc.fromJson(response['data']["acc"]);
      //Bill bill = Bill.fromJson(response['data']["lastbill"]);

      setState(() {
        if (response['data']["lastbill"].length > 0) {
          billShow = true;
          billNo = response["data"]["lastbill"]['BillNo'];
          date = response["data"]["lastbill"]['Date'];
          amt = response["data"]["lastbill"]['Amount'];
          payType = response["data"]["lastbill"]['paytype'];
        }
        for (var i = 0; i < response['data']["comp"].length; i++) {
          compList = List<Comp>.from(response["data"]["comp"].map((item) => Comp.fromJson(item)));
        }
        cname = selectedLang == 2 ? customer.nameTamil! : customer.name!;
        contact = customer.contact!;
        msoDetail = customer.msoDetail!;
        smartCard = customer.smartCard!;
        // verifySmartCard = customer.verifySmartCard!;
        status = customer.status!;
        codeNo = customer.codeNo!;
        area = customer.area!;

        houseNo = address.houseNo ?? '';
        strName = address.strName!;
        doorNo = address.doorNo!;
        //newNO = address.newNO!;
        oldNO = address.oldNO!;
        block = address.block!;
        cInfo = address.cInfo!;
        //side = address.side!;

        amount = account.amount!;
        pendingDue = account.pendingDue!;
        balance = account.balance!;
        advancepay = '$pendingDue Dues';
        concession = account.concession!;
        subgrandTot = (double.tryParse(amount)! - double.tryParse(concession)!) * double.tryParse(pendingDue)!;
        //print(response);
        subscription = account.subscription!;
        installation = account.installation!;
        //remark = account.remark!;
        tmpStatus = account.tmpStatus!;
        //reason = account.reason!;
        information = account.information!;
        //addLine = account.additionalLine!;
        package = account.package!;
        //msoname = account.msoname!;
        //followOn = account.followOn!;
        //followNote = account.followNote!;
        conController.text = concession;

        List<String> packages = (account.package!).split(',');
        numberOfPackages = packages.length;
        print(response);
        print('pack $numberOfPackages');
        print(packages);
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

  getPendingDet() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      // print('pend ${widget.detailId}');
      var response = await _otherRepository.getPendDet(curl, widget.detailId, context);
      //print(response);
      setState(() {
        for (var i = 0; i < response['data'].length; i++) {
          pendingList = List<Pending>.from(response["data"].map((item) => Pending.fromJson(item)));
        }
        pendingList[pendingList.length - 1].slectColor = Colors.red;
        heightFold = pendingList.length > 6 ? MediaQuery.of(context).size.height - 500 : (pendingList.length) * 45;
        updateTotal();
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

  getComp() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      var response = await _otherRepository.getCompType(curl, context);
      setState(() {
        for (int i = 0; i < response['data']['Complaint'].length; i++) {
          requestList.add(response['data']['Complaint'][i]);
        }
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

  void
      _getDevices() async {
    SharedPreferences
        prefs =
        await _prefs;
    var ldevice =
        prefs.getString('btprinter');
    List<BluetoothDevice>
        devices =
        await printer.getBondedDevices();
    for (var device
        in devices) {
      if (device.name == ldevice) {
        print("${device.name} - ${device.address}");
        setState(() {
          _devices = devices;
        });
      }
    }
    // Check if the printer is in the list
    BluetoothDevice?
        foundPrinter;
    for (var device
        in devices) {
      if (device.name!.contains('$ldevice')) {
        // Adjust for your printer name
        foundPrinter = device;
        break;
      }
    }

    if (foundPrinter !=
        null) {
      print("Printer found: ${foundPrinter.name} - ${foundPrinter.address}");
      _selectedDevice = foundPrinter;
      //_connect();
    } else {
      print("Printer not found in paired devices!");
    }
  }

  /// Connect to selected printer
  void
      _connect() async {
    if (_selectedDevice ==
        null) {
      showToast("Please add device in printer setting page!...");
      return;
    }

    try {
      bool? isConnected = await printer.isConnected;

      if (isConnected == true) {
        print("⚠️ Printer already connected. Disconnecting first...");
        await printer.disconnect();
        await Future.delayed(Duration(seconds: 2)); // Small delay to ensure disconnection
      }

      print("🔗 Connecting to printer...");
      await printer.connect(_selectedDevice!);

      isConnected = await printer.isConnected;
      if (isConnected == true) {
        showToast("✅ Printer connected successfully!");
        setState(() {
          _isConnected = true;
        });
        getPrint();
      } else {
        showToast("⚠️ Connection failed after attempt!");
      }
    } catch (e) {
      print("❌ Error connecting: $e");
    }
  }

  /// Disconnect printer
  void
      _disconnect() async {
    await printer.disconnect();
    setState(() {
      _isConnected = false;
    });
  }

  /// Print formatted receipt
  void
      getPrint() async {
    if (!_isConnected) {
      print("Printer not connected!");
      showToast("Printer not connected!");
      return;
    }
    showToast("Wait for printing!...");
    String
        formattedPayArr =
        payArray.join("\n");
    printer.printNewLine();
    printer.printCustom(
        cmpCode,
        1,
        1);
    printer.printCustom(
        "==============================",
        0,
        1);
    printer.printCustom(
        '${cname.toUpperCase()}-$contact',
        1,
        1);
    printer.printCustom(
        strName,
        0,
        1);
    printer.printLeftRight(
        smartCard,
        codeNo,
        0);
    printer.printCustom(
        "------------------------------",
        0,
        1);

    printer.printCustom(
        formattedPayArr,
        0,
        1);
    printer.printCustom(
        "------------------------------",
        0,
        1);
    printer.printLeftRight(
        "Payment Type",
        "Cash",
        0);
    if (spclController.text !=
        "") {
      printer.printLeftRight("Discount", spclController.text, 0);
    }
    if (discController.text !=
        "") {
      printer.printLeftRight("Adjustment", discController.text, 0);
    }
    printer.printCustom(
        "------------------------------",
        0,
        1);
    printer.printLeftRight(
        "Total",
        '${subgrandTot}',
        0);
    printer.printCustom(
        "------------------------------",
        0,
        1);
    printer.printNewLine();
    printer.printCustom(
        "Thank You!",
        2,
        1);
    printer.printCustom(
        "LCO LINK",
        2,
        1);
    printer.printNewLine();
    printer.printNewLine();
  }

  Widget
      getrequest() {
    return ButtonTheme(
      alignedDropdown: true,
      child: DropdownButtonFormField<String>(
          decoration: const InputDecoration(border: UnderlineInputBorder(borderSide: BorderSide.none), fillColor: Color.fromARGB(255, 255, 220, 123), hintStyle: TextStyle(color: Colors.white), filled: true, labelText: 'Complaint', labelStyle: TextStyle(color: Colors.white)),
          dropdownColor: Colors.white,
          isExpanded: true,
          hint: const Text(
            'Complaint',
            style: TextStyle(
              fontFamily: "WorkSans",
              fontSize: 14,
              color: Colors.black,
              letterSpacing: 0.8,
            ),
          ),
          items: requestList.map((value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(
                  fontFamily: "WorkSans",
                  fontSize: 14,
                  letterSpacing: 0.8,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) {
            _requestController.text = value!;
          }),
    );
  }

  Future
      _printButton() {
    return showDialog(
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
                  const Text('Did you print the receipt?'),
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
                        _buttonDisabled ? null : _connect(); //getPrint();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, // Fixed for Material 3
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
                      borderRadius: const BorderRadius.all(Radius.circular(45)),
                      child: Image.asset(
                        "assets/receipt.gif",
                        width: 72,
                        height: 72,
                      )),
                )), // top part
          ]),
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
                'Register',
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
          setState(() {
            isLoading = true;
          });
          final type = '${_requestController.text}:${_connectionController.text}';
          final detail = textController.text;
          complaintSbmt(type, detail);
        },
      ),
    );
  }

  complaintSbmt(
      type,
      detail) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      var requestBody = {
        "type": type,
        "details": detail,
        "cusId": widget.detailId
      };
      var response = await _otherRepository.complaintAdd(curl, requestBody);
      showToast(response["message"]);
      Navigator.pop(context);
      setState(() {
        isLoading = false;
      });
    } catch (_) {
      //showToast("Try Again!");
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
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                  Text(
                    area.toUpperCase(),
                    style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EditCustomer(
                                  detailId: widget.detailId,
                                )),
                      );
                    },
                    icon: Icon(Icons.manage_accounts_rounded),
                    label: Text('Change'),
                    style: TextButton.styleFrom(),
                  )
                ]),
              )
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget
      build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          /* Navigator.pop(context);
          // Pop the current route and return true to allow back navigation
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CustomerList(title: area, cusId: widget.detailId),
            ),
          ); */
          return true;
        },
        child: Container(
          color: FitnessAppTheme.background,
          child: Scaffold(
              backgroundColor: Color.fromARGB(5, 0, 0, 0),
              body: Stack(children: <Widget>[
                SingleChildScrollView(
                  controller: scrollController,
                  child: Container(
                    color: FitnessAppTheme.background,
                    padding: EdgeInsets.only(
                      top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 64,
                      bottom: 100 + MediaQuery.of(context).padding.bottom,
                      left: 12,
                      right: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                          Text(
                            cname.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                          ),
                          InkWell(
                              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                Icon(Icons.phone),
                                Text(
                                  contact,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ]),
                              onTap: () {
                                _makePhoneCall(contact);
                              }),
                        ]),
                        const SizedBox(height: 10),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                codeNo,
                                style: TextStyle(fontSize: 18, color: status == 'A' ? Colors.green : Colors.pinkAccent),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                '$amount ($pendingDue)',
                                style: TextStyle(fontSize: 18, color: status == 'A' ? Colors.green : Colors.pinkAccent, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ]),
                          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                msoDetail,
                                style: const TextStyle(fontSize: 18),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                smartCard,
                                style: const TextStyle(fontSize: 18),
                              ),
                            )
                          ]),
                        ]),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 0),
                          child: Text(
                            concession != '0.00' ? '$amount - $concession' : '',
                            style: const TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Text(
                            '$doorNo, $oldNO, $block, $houseNo',
                            style: const TextStyle(fontSize: 14.0, color: Colors.black),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 0),
                          child: Text(
                            cInfo,
                            style: const TextStyle(fontSize: 14.0, color: Colors.black),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: Text(
                              'Package : $numberOfPackages',
                              style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: InkWell(
                              child: const Icon(
                                Icons.shopping_bag,
                                color: Colors.blueAccent,
                              ),
                              onTap: () {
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
                                          padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
                                          margin: const EdgeInsets.only(top: 45),
                                          decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                            BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                          ]),
                                          child: Column(
                                            children: [
                                              const Text(
                                                'Package',
                                                style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                                              ),
                                              Text(
                                                package,
                                                style: const TextStyle(fontSize: 14.0, color: Colors.grey),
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
                                                  )),
                                            )), // top part
                                      ]),
                                    );
                                  },
                                );
                              },
                            ),
                          )
                        ]),
                        const SizedBox(height: 20),
                        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(bottom: 4.0),
                            child: Text(
                              'Bills:',
                              style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                            ),
                          ),
                          /* Padding(
                        padding: EdgeInsets.only(bottom: 4.0),
                        child: InkWell(
                          child: Icon(
                            Icons.more,
                            color: Colors.blueAccent,
                          ),
                          onTap: () {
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
                                      height: 150,
                                      padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
                                      margin: const EdgeInsets.only(top: 45),
                                      decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                        BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                      ]),
                                      child: Column(
                                        children: [
                                          const Text('Bill'),
                                          const SizedBox(height: 15),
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
                                                "assets/receipt.gif",
                                                width: 72,
                                                height: 72,
                                              )),
                                        )), // top part
                                  ]),
                                );
                              },
                            );
                          },
                        ),
                      )*/
                        ]),
                        if (billShow)
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                            Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    formattedDate(date),
                                    style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600),
                                  )),
                            ),
                            Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    billNo,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  )),
                            ),
                            Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    payType,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  )),
                            ),
                            Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    amt,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  )),
                            ),
                          ]),
                        const SizedBox(height: 20),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                          const Padding(
                            padding: EdgeInsets.only(bottom: 4.0),
                            child: Text(
                              'Complaints:',
                              style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: InkWell(
                              child: const Icon(
                                Icons.add_box_rounded,
                                color: Colors.blueAccent,
                              ),
                              onTap: () {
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
                                          height: 350,
                                          padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
                                          margin: const EdgeInsets.only(top: 45),
                                          decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                            BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                          ]),
                                          child: Column(
                                            children: [
                                              const Text('Complaint'),
                                              const SizedBox(height: 15),
                                              getrequest(),
                                              const SizedBox(height: 15),
                                              TextField(
                                                keyboardType: TextInputType.multiline,
                                                maxLines: 4,
                                                controller: textController,
                                                cursorColor: Colors.grey,
                                                decoration: const InputDecoration(border: UnderlineInputBorder(borderSide: BorderSide.none), fillColor: Color.fromARGB(255, 255, 220, 123), hintStyle: TextStyle(color: Colors.white), filled: true, labelText: 'Write your complaint here....', labelStyle: TextStyle(color: Colors.white)),
                                              ),
                                              const SizedBox(height: 10),
                                              _submitButton(),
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
                                );
                              },
                            ),
                          )
                        ]),
                        for (int i = 0; i < compList.length; i++)
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: <Widget>[
                            const SizedBox(width: 12),
                            Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    compList[i].cNo!,
                                    style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600),
                                  )),
                            ),
                            Expanded(
                              flex: 2,
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Text(
                                    compList[i].details!,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  )),
                            ),
                            if (compList[i].stage == '1' || compList[i].stage == '')
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text(
                                  'PENDING',
                                  style: TextStyle(fontSize: 10, color: Color(0xFF448AFF)),
                                ),
                              ),
                            if (compList[i].stage == '2')
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text(
                                  'ASSIGN',
                                  style: TextStyle(fontSize: 10, color: Color(0xFFFF4081)),
                                ),
                              ),
                            if (compList[i].stage == '3')
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text(
                                  'COMPLETED',
                                  style: TextStyle(fontSize: 10, color: Color(0xFF69F0AE)),
                                ),
                              ),
                            if (compList[i].stage == '4')
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text(
                                  'FEEDBACK',
                                  style: TextStyle(fontSize: 10, color: Color(0xFFE28B07)),
                                ),
                              ),
                          ]),
                      ],
                    ),
                  ),
                ),
                getAppBarUI(),
                Column(
                  children: <Widget>[
                    const Expanded(
                      child: SizedBox(),
                    ),
                    Transform(
                      transform: Matrix4.translationValues(0.0, 0.0, 0.0),
                      child: PhysicalShape(
                          color: Colors.white,
                          elevation: 32.0,
                          clipper: BottomNavClipper(),
                          child: SizedBox(
                              height: isOpen ? (heightFold + 300) : 100,
                              width: MediaQuery.of(context).size.width,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 24, left: 0, right: 12, bottom: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Visibility(
                                        visible: isOpen,
                                        child: Padding(
                                          padding: EdgeInsets.only(left: 24, right: 12),
                                          child: SizedBox(
                                            height: heightFold + 190,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                const Center(
                                                  child: Text(
                                                    'PAYMENT DETAIL',
                                                    style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
                                                  ),
                                                ),
                                                Expanded(
                                                    flex: 1,
                                                    child: pendingList.isNotEmpty
                                                        ? ListView.builder(
                                                            padding: const EdgeInsets.only(top: 12),
                                                            physics: pendingList.length > 6 ? AlwaysScrollableScrollPhysics() : NeverScrollableScrollPhysics(),
                                                            itemCount: pendingList.length,
                                                            itemBuilder: (context, index) {
                                                              final pending = pendingList[index];
                                                              return InkWell(
                                                                  onTap: () {
                                                                    isClicked
                                                                        ? setState(() {
                                                                            if (index + 1 == pendingList.length) {
                                                                              if (pendingList[index - 1].isSelected == true) {
                                                                                pending.isSelected = pendingList[index].isSelected == false ? true : false;
                                                                                pendingList[index].slectColor = pendingList[index].isSelected == false ? Colors.green : Colors.red;
                                                                                pendingList[index - 1].slectColor = pendingList[index].isSelected == false ? Colors.red : Colors.grey;
                                                                                isDisable = pendingList[index].isSelected == false ? true : false;
                                                                                payController.text = '0';
                                                                                updateTotal();
                                                                              } else {
                                                                                isDisable = true;
                                                                              }
                                                                            } else if (index == 0) {
                                                                              if (pendingList[1].isSelected == false) {
                                                                                pending.isSelected = pendingList[index].isSelected == false ? true : false;
                                                                                updateTotal();
                                                                                pendingList[0].slectColor = pendingList[index].isSelected == false ? Colors.green : Colors.red;
                                                                              }
                                                                            } else if (pendingList[index + 1].isSelected == false && pendingList[index - 1].isSelected == true) {
                                                                              pending.isSelected = pendingList[index].isSelected == false ? true : false;
                                                                              updateTotal();
                                                                              pendingList[index].slectColor = pendingList[index].isSelected == false ? Colors.green : Colors.red;
                                                                              pendingList[index - 1].slectColor = pendingList[index].isSelected == false ? Colors.red : Colors.grey;
                                                                            }
                                                                          })
                                                                        : null;
                                                                  },
                                                                  child: Container(
                                                                      color: pending.isSelected ? const Color.fromARGB(255, 252, 233, 178) : const Color.fromARGB(255, 182, 182, 182),
                                                                      height: 45,
                                                                      padding: const EdgeInsets.only(left: 24, right: 24),
                                                                      margin: const EdgeInsets.only(bottom: 4),
                                                                      child: Row(
                                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                        children: [
                                                                          Expanded(
                                                                            child: Text(
                                                                              '@',
                                                                              style: TextStyle(color: pending.slectColor, fontSize: 20, fontWeight: FontWeight.bold),
                                                                            ),
                                                                          ),
                                                                          Expanded(flex: 2, child: Text(pending.desc.toString())),
                                                                          Expanded(
                                                                              child: Text(
                                                                            pending.total.toString(),
                                                                            textAlign: TextAlign.right,
                                                                          )),
                                                                        ],
                                                                      )));
                                                            },
                                                          )
                                                        : const Padding(
                                                            padding: EdgeInsets.only(top: 12),
                                                            child: Text(
                                                              'No Pending Due',
                                                              style: TextStyle(color: Colors.orangeAccent),
                                                            ))),
                                                if (isClicked == false)
                                                  Container(
                                                      color: const Color.fromARGB(255, 252, 233, 178),
                                                      height: 45,
                                                      padding: const EdgeInsets.only(left: 24, right: 24),
                                                      margin: const EdgeInsets.only(bottom: 4),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          const Expanded(
                                                            child: Text(
                                                              '@',
                                                              style: TextStyle(color: Colors.green, fontSize: 20, fontWeight: FontWeight.bold),
                                                            ),
                                                          ),
                                                          Expanded(flex: 2, child: Text(conController.text == '0' ? '${payController.text} M Advance' : '${payController.text} M Advance, Concession')),
                                                          Expanded(
                                                            child: RichText(
                                                              textAlign: TextAlign.right,
                                                              text: TextSpan(text: advancetot, style: const TextStyle(color: Colors.black), children: [
                                                                TextSpan(
                                                                  text: conController.text != '0' ? ' - ${conController.text}' : '',
                                                                  style: const TextStyle(color: Colors.redAccent),
                                                                ),
                                                              ]),
                                                            ),
                                                          ),
                                                        ],
                                                      )),
                                                if ((spclController.text.isNotEmpty || discController.text.isNotEmpty) && (spclController.text != '0' || discController.text != '0'))
                                                  Container(
                                                      color: const Color.fromARGB(255, 252, 233, 178),
                                                      height: 45,
                                                      padding: const EdgeInsets.only(left: 24, right: 24),
                                                      margin: const EdgeInsets.only(bottom: 4),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          const Expanded(
                                                            child: Text(
                                                              '@',
                                                              style: TextStyle(color: Colors.green, fontSize: 20, fontWeight: FontWeight.bold),
                                                            ),
                                                          ),
                                                          if ((spclController.text.isNotEmpty && spclController.text != '0') && (discController.text.isEmpty || discController.text == '0')) const Expanded(flex: 2, child: Text('Spl Disc')),
                                                          if ((discController.text.isNotEmpty && discController.text != '0') && (spclController.text.isEmpty || spclController.text == '0')) const Expanded(flex: 2, child: Text('Adj Bal')),
                                                          if ((spclController.text.isNotEmpty && discController.text.isNotEmpty) && (spclController.text != '0' && discController.text != '0')) const Expanded(flex: 2, child: Text('Spl Disc, Adj Bal')),
                                                          if ((spclController.text.isNotEmpty && spclController.text != '0') && (discController.text.isEmpty || discController.text == '0')) Expanded(child: Text(spclController.text, textAlign: TextAlign.right, style: const TextStyle(color: Colors.redAccent))),
                                                          if ((discController.text.isNotEmpty && discController.text != '0') && (spclController.text.isEmpty || spclController.text == '0')) Expanded(child: Text(discController.text, textAlign: TextAlign.right, style: const TextStyle(color: Colors.redAccent))),
                                                          if (spclController.text.isNotEmpty && discController.text.isNotEmpty && spclController.text != '0' && discController.text != '0') Expanded(child: Text('${spclController.text} + ${discController.text}', textAlign: TextAlign.right, style: const TextStyle(color: Colors.redAccent))),
                                                        ],
                                                      )),
                                                Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                                                  ElevatedButton(
                                                      onPressed: () {
                                                        !isDisable
                                                            ? showDialog(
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
                                                                      content: StatefulBuilder(builder: (BuildContext context, StateSetter setState) {
                                                                        return Stack(children: <Widget>[
                                                                          Container(
                                                                              width: MediaQuery.of(context).size.width,
                                                                              height: 260,
                                                                              padding: const EdgeInsets.only(left: 20, top: 20, right: 20, bottom: 20),
                                                                              margin: const EdgeInsets.only(top: 45),
                                                                              decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                                                                BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                                                              ]),
                                                                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                                                                const SizedBox(height: 20),
                                                                                const Text(
                                                                                  'Advance(in Month(s))',
                                                                                  style: TextStyle(color: Colors.black54, fontSize: 12),
                                                                                  textAlign: TextAlign.left,
                                                                                ),
                                                                                Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                                                                                  IconButton(
                                                                                    icon: const Icon(
                                                                                      Icons.add,
                                                                                      size: 12,
                                                                                      color: Colors.green,
                                                                                    ),
                                                                                    onPressed: () {
                                                                                      setState(() {
                                                                                        var count = int.tryParse(payController.text) ?? 0;
                                                                                        count++;
                                                                                        payController.text = count.toString();
                                                                                        var amountValue = double.tryParse(amount) ?? 0.0;
                                                                                        var payControllerValue = double.tryParse(payController.text) ?? 0.0;
                                                                                        var tot = amountValue * payControllerValue;
                                                                                        advancetot = tot.toString();
                                                                                      });
                                                                                    },
                                                                                  ),
                                                                                  SizedBox(
                                                                                    width: 50,
                                                                                    child: TextField(controller: payController, keyboardType: TextInputType.number, textAlign: TextAlign.center, readOnly: true, decoration: null),
                                                                                  ),
                                                                                  IconButton(
                                                                                    icon: const Icon(
                                                                                      Icons.clear,
                                                                                      size: 12,
                                                                                      color: Colors.redAccent,
                                                                                    ),
                                                                                    onPressed: () {
                                                                                      setState(() {
                                                                                        payController.text = countt.toString();
                                                                                        advancetot = '0';
                                                                                      });
                                                                                    },
                                                                                  ),
                                                                                  Expanded(
                                                                                    flex: 2,
                                                                                    child: Text(
                                                                                      advancetot,
                                                                                      textAlign: TextAlign.right,
                                                                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                                                                                    ),
                                                                                  ),
                                                                                ]),
                                                                                const SizedBox(height: 5),
                                                                                TextField(
                                                                                  controller: conController,
                                                                                  textAlign: TextAlign.right,
                                                                                  decoration: const InputDecoration(
                                                                                    labelText: 'Concession',
                                                                                    labelStyle: TextStyle(color: Colors.black54),
                                                                                    prefixIcon: Icon(Icons.currency_rupee_rounded),
                                                                                    prefixIconColor: Colors.black54,
                                                                                    contentPadding: EdgeInsets.only(left: 0),
                                                                                  ),
                                                                                  keyboardType: TextInputType.number,
                                                                                ),
                                                                                const SizedBox(height: 20),
                                                                                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                                                                  ElevatedButton(
                                                                                    child: const Text(
                                                                                      "Save",
                                                                                      style: TextStyle(
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontSize: 14,
                                                                                        color: Colors.white,
                                                                                      ),
                                                                                    ),
                                                                                    onPressed: () {
                                                                                      advc = [];
                                                                                      con = double.parse(conController.text) * double.parse(payController.text);
                                                                                      advc.add({
                                                                                        'advance': payController.text,
                                                                                        'concession': con
                                                                                      });
                                                                                      //print(advc);
                                                                                      updateTotal();
                                                                                      Navigator.pop(context);
                                                                                      if (payController.text != '0') {
                                                                                        isClicked = false;
                                                                                      } else {
                                                                                        isClicked = true;
                                                                                      }
                                                                                    },
                                                                                  ),
                                                                                ])
                                                                              ])),
                                                                          Positioned(
                                                                              left: 20,
                                                                              right: 20,
                                                                              child: CircleAvatar(
                                                                                backgroundColor: Colors.transparent,
                                                                                radius: 40,
                                                                                child: ClipRRect(
                                                                                    borderRadius: BorderRadius.all(Radius.circular(45)),
                                                                                    child: Image.asset(
                                                                                      "assets/cash.gif",
                                                                                      width: 72,
                                                                                      height: 72,
                                                                                    )),
                                                                              )),
                                                                        ]);
                                                                      }));
                                                                },
                                                              )
                                                            : null;
                                                      },
                                                      style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 252, 233, 178), padding: const EdgeInsets.all(8)),
                                                      child: const Row(
                                                        children: [
                                                          Column(
                                                            children: [
                                                              Text(
                                                                'ADVANCE',
                                                                style: TextStyle(color: Colors.grey, fontSize: 10),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(width: 5),
                                                          Icon(
                                                            Icons.playlist_add_check_circle,
                                                            color: Colors.white,
                                                            size: 14,
                                                          ),
                                                        ],
                                                      )),
                                                  SizedBox(width: 10),
                                                  ElevatedButton(
                                                      onPressed: () {
                                                        showDialog(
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
                                                                content: Stack(children: <Widget>[
                                                                  Container(
                                                                      width: MediaQuery.of(context).size.width / 1.8,
                                                                      height: 230,
                                                                      padding: const EdgeInsets.only(left: 35, top: 20, right: 35, bottom: 10),
                                                                      margin: const EdgeInsets.only(top: 45),
                                                                      decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [
                                                                        BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                                                      ]),
                                                                      child: Column(children: [
                                                                        const SizedBox(height: 20),
                                                                        TextField(
                                                                          controller: spclController,
                                                                          textAlign: TextAlign.right,
                                                                          decoration: const InputDecoration(
                                                                            labelText: 'Spl Discount',
                                                                            labelStyle: TextStyle(color: Colors.black54),
                                                                            prefixIcon: Icon(
                                                                              Icons.currency_rupee_rounded,
                                                                              size: 14,
                                                                            ),
                                                                            prefixIconColor: Colors.black54,
                                                                            contentPadding: EdgeInsets.only(left: 0, right: 15),
                                                                          ),
                                                                          keyboardType: TextInputType.number,
                                                                        ),
                                                                        const SizedBox(height: 20),
                                                                        TextField(
                                                                          controller: discController,
                                                                          textAlign: TextAlign.right,
                                                                          decoration: const InputDecoration(
                                                                            labelText: 'Adj Balance',
                                                                            labelStyle: TextStyle(color: Colors.black54),
                                                                            prefixIcon: Icon(
                                                                              Icons.currency_rupee_rounded,
                                                                              size: 14,
                                                                            ),
                                                                            prefixIconColor: Colors.black54,
                                                                            contentPadding: EdgeInsets.only(left: 0, right: 15),
                                                                          ),
                                                                          keyboardType: TextInputType.number,
                                                                        ),
                                                                        const SizedBox(height: 10),
                                                                        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                                                          ElevatedButton(
                                                                            child: const Text(
                                                                              "Submit",
                                                                              style: TextStyle(
                                                                                fontWeight: FontWeight.w600,
                                                                                fontSize: 14,
                                                                                color: Colors.white,
                                                                              ),
                                                                            ),
                                                                            onPressed: () {
                                                                              updateTotal();
                                                                              Navigator.pop(context);
                                                                            },
                                                                          ),
                                                                        ])
                                                                      ])),
                                                                  Positioned(
                                                                      left: 15,
                                                                      right: 15,
                                                                      child: CircleAvatar(
                                                                        backgroundColor: Colors.transparent,
                                                                        radius: 40,
                                                                        child: ClipRRect(
                                                                            borderRadius: BorderRadius.all(Radius.circular(45)),
                                                                            child: Image.asset(
                                                                              "assets/discount.gif",
                                                                              width: 72,
                                                                              height: 72,
                                                                            )),
                                                                      )),
                                                                ]));
                                                          },
                                                        );
                                                      },
                                                      style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 252, 233, 178), padding: const EdgeInsets.all(8)),
                                                      child: const Row(
                                                        children: [
                                                          Column(
                                                            children: [
                                                              Text(
                                                                'DISCOUNT',
                                                                style: TextStyle(color: Colors.grey, fontSize: 10),
                                                              ),
                                                            ],
                                                          ),
                                                          SizedBox(width: 5),
                                                          Icon(
                                                            Icons.card_membership,
                                                            color: Colors.white,
                                                            size: 14,
                                                          ),
                                                        ],
                                                      )),
                                                ]),
                                                /*Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  const Text('Advance'),
                                                  TextButton(
                                                    onPressed: isDisable == false ? increment : null,
                                                    style: const ButtonStyle(
                                                      alignment: Alignment.centerRight,
                                                    ),
                                                    child: const Text(
                                                      '+ Add',
                                                      style: TextStyle(color: Colors.greenAccent, fontSize: 12, fontWeight: FontWeight.w500),
                                                      textAlign: TextAlign.right,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 30,
                                                    child: TextField(
                                                      controller: payController,
                                                      keyboardType: TextInputType.number,
                                                      textAlign: TextAlign.center,
                                                      readOnly: true,
                                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                                      decoration: const InputDecoration(border: InputBorder.none),
                                                    ),
                                                  ),
                                                  const Text(
                                                    'Month(s)',
                                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                                  ),
                                                  TextButton(
                                                    onPressed: decrement,
                                                    style: const ButtonStyle(
                                                      alignment: Alignment.centerLeft,
                                                    ),
                                                    child: const Text(
                                                      'x Clear',
                                                      style: TextStyle(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.w500),
                                                      textAlign: TextAlign.left,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Padding(padding: EdgeInsets.only(right: 12), child: Text('${rupeeSymbol()} $advancetot')),
                                            ]),
                                            const SizedBox(height: 10),                                            
                                            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                                              Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                                                SizedBox(
                                                    height: 40,
                                                    child: TextField(
                                                      controller: spclController,
                                                      maxLength: 6,
                                                      textAlign: TextAlign.center,
                                                      decoration: const InputDecoration(
                                                        hintText: '0',
                                                        constraints: BoxConstraints(maxWidth: 100),
                                                        counter: Text(''),
                                                        prefixIcon: Padding(
                                                            padding: EdgeInsets.only(bottom: 30),
                                                            child: Icon(
                                                              Icons.currency_rupee_rounded,
                                                              color: Colors.blueAccent,
                                                              size: 15,
                                                            )),
                                                        prefixIconConstraints: BoxConstraints(maxHeight: 30),
                                                      ),
                                                      keyboardType: TextInputType.number,
                                                      onSubmitted: (result) {
                                                        setState(() {
                                                          isSubmit = true;
                                                          updateTotal();
                                                        });
                                                      },
                                                      onChanged: (result) {
                                                        setState(() {
                                                          isSubmit = false;
                                                        });
                                                      },
                                                    )),
                                                const Text(
                                                  'Spl. Discount',
                                                  style: TextStyle(height: 0.1),
                                                ),
                                              ]),
                                              Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                                                SizedBox(
                                                    height: 40,
                                                    child: TextField(
                                                      controller: discController,
                                                      maxLength: 6,
                                                      textAlign: TextAlign.center,
                                                      decoration: const InputDecoration(
                                                        hintText: '0',
                                                        constraints: BoxConstraints(maxWidth: 100),
                                                        counter: Text(''),
                                                        prefixIcon: Padding(
                                                            padding: EdgeInsets.only(bottom: 30),
                                                            child: Icon(
                                                              Icons.currency_rupee_rounded,
                                                              color: Colors.blueAccent,
                                                              size: 15,
                                                            )),
                                                        prefixIconConstraints: BoxConstraints(maxHeight: 30),
                                                      ),
                                                      keyboardType: TextInputType.number,
                                                      onSubmitted: (result) {
                                                        setState(() {
                                                          isSubmit = true;
                                                          updateTotal();
                                                        });
                                                      },
                                                      onChanged: (result) {
                                                        setState(() {
                                                          isSubmit = false;
                                                        });
                                                      },
                                                    )),
                                                const Text(
                                                  'Adj Balance',
                                                  style: TextStyle(height: 0.1),
                                                ),
                                              ]),
                                            ]),
                                            */
                                              ],
                                            ),
                                          ),
                                        )),
                                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                      Row(children: [
                                        TextButton(
                                            onPressed: () {
                                              setState(() {
                                                isOpen = !isOpen;
                                              });
                                            },
                                            child: Row(children: [
                                              Column(
                                                children: [
                                                  Text(
                                                    advancepay,
                                                    style: const TextStyle(color: Colors.grey, fontSize: 20, fontWeight: FontWeight.w700),
                                                  ),
                                                  const Text(
                                                    'Show Details',
                                                    style: TextStyle(color: Colors.orangeAccent, fontSize: 10, fontWeight: FontWeight.w700),
                                                  ),
                                                ],
                                              )
                                            ])),
                                      ]),
                                      ElevatedButton(
                                          onPressed: () {
                                            subgrandTot > 0.0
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
                                                                const Text('Did you receive due amount?'),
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
                                                                      _buttonDisabled ? null : payment();
                                                                    },
                                                                    style: ElevatedButton.styleFrom(
                                                                      backgroundColor: Colors.blue, // Use backgroundColor instead
                                                                      foregroundColor: Colors.white, // Use this for text color
                                                                    )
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
                                              Column(
                                                children: [
                                                  Text(
                                                    '${rupeeSymbol()} $subgrandTot',
                                                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                                                  ),
                                                  const Text(
                                                    'TOTAL',
                                                    style: TextStyle(color: Colors.grey, fontSize: 10),
                                                  ),
                                                ],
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
                              ))),
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).padding.bottom,
                ),
              ])),
          //)
        ));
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
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunch(_phoneLaunchUri.toString())) {
      await launch(_phoneLaunchUri.toString());
    } else {
      throw 'Could not launch phone dialer';
    }
  }

  int countt =
      0;
  void
      increment() {
    setState(() {
      countt++;
      payController.text = countt.toString();
      var tot = double.tryParse(amount)! * double.tryParse(payController.text)!;
      print(tot);
      //advancetot = tot.toString();
      //print(advancetot);
    });
  }

  void
      decrement() {
    if (countt >
        0) {
      setState(() {
        countt = 0;
        payController.text = countt.toString();
        conController.text = '0';
        advancetot = '0';
      });
    }
  }

  updateAdvTotal() {
    var tot =
        double.tryParse(amount)! * double.tryParse(payController.text)!;
    setState(() {
      advancetot = tot.toString();
    });
  }

  String
      rupeeSymbol() {
    return String.fromCharCode(0x20B9);
  }

  String
      chevronRightArrow() {
    return String.fromCharCode(0x261E);
  }

  List<String>
      payArray =
      [];
  payment() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      _buttonDisabled = true;
    });
    for (var i = 0;
        i < pendingList.length;
        i++) {
      if (pendingList[i].isSelected) {
        payArr.add(pendingList[i]);

        String desc = pendingList[i].desc.toString();
        String total = pendingList[i].total.toString();

        // Ensure proper spacing between left (desc) and right (total)
        String formattedLine = desc.padRight(20) + total.padLeft(10);

        payArray.add(formattedLine);
      }
    }
    try {
      var requestBody = {
        "paytype": "Cash",
        "discount": spclController.text,
        "adjustment": discController.text,
        "list": payArr,
        "advance": advc
      };
      var response = await _otherRepository.pay(curl, requestBody, widget.detailId);
      showToast(response['message']);
      Navigator.pop(context);
      _buttonDisabled = false;
      getCustomerDet();
      getPendingDet();
      getComp();
      _printButton();
      //getPrint();
      /* Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CustomerList(title: area),
        ),
      ); */
    } catch (_) {
      //showToast("Unauthorised!...");
    }
  }
}
