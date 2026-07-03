import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/pages/home_screen.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrinterCnct
    extends StatefulWidget {
  const PrinterCnct(
      {Key? key})
      : super(key: key);
  @override
  State<PrinterCnct> createState() =>
      _PrinterCnctState();
}

class _PrinterCnctState
    extends State<PrinterCnct>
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
  int?
      empid;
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
  String
      selectedDevice =
      '';

  List<dynamic>
      deviceList =
      [];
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
    _getDevices();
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
      selectedDevice = prefs.getString('btprinter')!;
    });
  }

  void
      _getDevices() async {
    List<BluetoothDevice>
        devices =
        await printer.getBondedDevices();
    if (devices.isEmpty) {
      print("No paired devices found!");
      showToast("No paired devices found!..Connect with bluetooth!...");
    } else {
      print("Paired devices:");
      for (var device in devices) {
        _devices.add(device);
      }
    }
    setState(() {
      //_devices = devices;
    });
    // Check if the printer is in the list
    /*  BluetoothDevice?
        foundPrinter;
    for (var device
        in devices) {
      if (device.name!.contains("MPT") || device.name!.contains("Printer")) {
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
    } */
  }

  /// Connect to selected printer
  void
      _connect() async {
    if (_selectedDevice ==
        null) {
      return;
    }

    try {
      bool? isConnected = await printer.isConnected;

      if (isConnected == true) {
        await printer.disconnect(); // Force disconnect
        await Future.delayed(Duration(seconds: 2)); // Small delay
      }

      await printer.connect(_selectedDevice!);

      isConnected = await printer.isConnected;
      if (isConnected == true) {
        print("✅ Printer connected successfully!");
        setState(() {
          _isConnected = true;
        });
      } else {
        print("⚠️ Connection failed after attempt!");
      }
    } catch (e) {
      print("❌ Error connecting: $e");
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
                      "PRINTER",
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
        child: Column(children: [
          for (int i = 0; i < _devices.length; i++)
            RadioListTile<String>(
              title: Text(
                _devices[i].name!,
                style: const TextStyle(fontSize: 20, color: Colors.blueGrey),
              ),
              value: _devices[i].name!,
              groupValue: selectedDevice,
              dense: true,
              visualDensity: const VisualDensity(vertical: -2.0),
              onChanged: (value) {
                setState(() {
                  selectedDevice = value!;
                });
              },
            ),
          SizedBox(height: 30),
          _submitButton()
        ]));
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
          SharedPreferences prefs = await _prefs;
          prefs.setString('btprinter', selectedDevice);
          print(prefs.getString('btprinter'));
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ),
          );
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
