import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/pages/login_page.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lcolink/model/complaint.dart';
import 'package:url_launcher/url_launcher.dart';

class ComplaintPage
    extends StatefulWidget {
  const ComplaintPage(
      {Key? key})
      : super(key: key);

  @override
  _ComplaintPageState createState() =>
      _ComplaintPageState();
}

class _ComplaintPageState
    extends State<ComplaintPage>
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
  int?
      selectedLang;
  final ScrollController
      scrollController =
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

  @override
  void
      initState() {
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
    getCompList('');
    getTech();
  }

  bool
      isLoading =
      false;
  String
      cmpCode =
      "";
  List<Complaint>
      complaintList =
      [];
  late DropdownItem
      selectedValue;
  List<DropdownItem>
      dropdownItems =
      [
    DropdownItem(3,
        'Fixed'),
    DropdownItem(2,
        'Assign'),
  ];
  List<Technician>
      requestList =
      [];
  Technician?
      _requestController;
  List<String>
      streetList =
      [];
  /* List<String>
      chkstreetList =
      []; */
  List<String>
      areaList =
      [];
  List<String>
      techList =
      [];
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
      queryActive =
      '';
  bool
      isExpanded =
      false;
  bool
      isApplied =
      false;
  String
      selectedActive =
      '';
  List
      queryTech =
      [];
  List
      queryedList =
      [];
  List
      queryStage =
      [];
  /* List
      queryedStage =
      []; */
  String
      queryArea =
      '';
  String
      queryStreet =
      '';
  String
      selectedRadioOption =
      '';
  String
      selectedRadioTech =
      '';
  String
      selectedRadioArea =
      '';
  List<bool>
      selectedItems =
      [];
  List<bool>
      selectedCItems =
      List.generate(4, (index) => false);
  List<Complaint>
      applyFilters() {
    return complaintList.where((customer) {
      return (query.isEmpty || (customer.codeNo!.toLowerCase()).contains(query.toLowerCase()) || (customer.mobile.toString()).contains(query) || (customer.name!.toLowerCase()).contains(query.toLowerCase())) && ((queryedList.isEmpty || queryedList.contains(customer.assigned)) || (queryedList.isEmpty && customer.assigned == '')) && (queryStreet.isEmpty || queryStreet == customer.street); // && ((queryedStage.isEmpty || queryedStage.contains(customer.stage)) || (queryedStage.isEmpty && customer.stage == ''))
    }).toList();
  }

  DateTime
      selectedDate =
      DateTime.now();
  Future<void>
      _selectDate(BuildContext context) async {
    final DateTime?
        picked =
        await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (picked != null &&
        picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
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
    List<String>
        dateParts =
        parts[0].split('-'); // Split the date into year, month, and day
    return '${dateParts[2]}-${_getMonthAbbreviation(int.parse(dateParts[1]))}-${dateParts[0]}';
  }

  List
      booksList =
      [
    'Pending',
    'Completed',
    'Feedback'
  ];

  String
      selectedBook =
      'Pending';
  getTech() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
    });
    try {
      var response = await _otherRepository.getTechnician(curl, context);
      setState(() {
        for (var i = 0; i < response['data'].length; i++) {
          requestList = List<Technician>.from(response["data"].map((item) => Technician.fromJson(item)));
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

  getCompList(
      all) async {
    SharedPreferences
        prefs =
        await _prefs;
    //print(prefs.getString("authtoken"));
    var allv;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      selectedLang = prefs.getInt('language')!;
      //print(curl);
      if (all == 'Completed') {
        allv = '3';
      } else if (all == 'Feedback') {
        allv = '4';
      } else {
        allv = '';
      }
    });

    if (prefs.getString("authtoken") ==
        null) {
      prefs.clear();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));
    }
    try {
      var response = await _otherRepository.getComp(curl, context, allv);
      setState(() {
        print(response);
        for (int i = 0; i < response['data'].length; i++) {
          complaintList = List<Complaint>.from(response["data"].map((item) => Complaint.fromJson(item)));
        }
        for (int i = 0; i < response['filters']['street'].length; i++) {
          streetList.add(response['filters']['street'][i]);
        }
        for (int i = 0; i < response['filters']['area'].length; i++) {
          areaList.add(response['filters']['area'][i]);
        }
        for (int i = 0; i < response['filters']['assigned'].length; i++) {
          techList.add(response['filters']['assigned'][i]);
        }
        count = response['data'].length;
        countms = response['filters']['assigned'].length;
        /* selectedCItems = [
          true,
          true,
          false,
          false
        ];
        queryedStage.addAll([
          '1',
          '2'
        ]);

        for (int i = 0; i < complaintList.length; i++) {
          String? streetName;
          if (queryedStage.contains(complaintList[i].stage)) {
            streetName = complaintList[i].street;
            if (!streetList.contains(streetName)) {
              streetList.add(streetName!);
            }
          }
        }
        for (int i = 0; i < complaintList.length; i++) {
          String? techName;
          if (queryedStage.contains(complaintList[i].stage)) {
            techName = complaintList[i].assigned;
            if (!techList.contains(techName)) {
              techList.add(techName!);
            }
          }
        }
        applyFilters();
        isApplied = true; */
        selectedItems = List.generate(techList.length, (index) => false);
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

  Widget
      getAssignto() {
    return ButtonTheme(
      alignedDropdown: true,
      child: DropdownButtonFormField<Technician>(
          decoration: const InputDecoration(border: UnderlineInputBorder(borderSide: BorderSide.none), fillColor: Color.fromARGB(255, 255, 220, 123), hintStyle: TextStyle(color: Colors.white), filled: true, labelText: 'Assign To', labelStyle: TextStyle(color: Colors.white)),
          dropdownColor: Colors.white,
          isExpanded: true,
          hint: const Text(
            '',
            style: TextStyle(
              fontFamily: "WorkSans",
              fontSize: 14,
              color: Colors.black,
              letterSpacing: 0.8,
            ),
          ),
          items: requestList
              .map<DropdownMenuItem<Technician>>(
                (Technician item) => DropdownMenuItem<Technician>(
                  value: item,
                  child: Text(
                    item.name!,
                    style: const TextStyle(
                      fontFamily: "WorkSans",
                      fontSize: 14,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            setState(() {
              _requestController = value;
              //print(_requestController!.empid);
            });
          }),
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
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(
                      "COMPLAINTS",
                      style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(70, 70, 70, 1), fontSize: 20, fontWeight: FontWeight.w400)),
                    ),
                    Row(
                      children: [
                        Text(count.toString()),
                        const SizedBox(width: 10),
                        DropdownButton<String>(
                          value: selectedBook,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedBook = newValue!;
                              streetList = [];
                              techList = [];
                            });
                            getCompList(selectedBook);
                          },
                          items: booksList.map((book) {
                            return DropdownMenuItem<String>(
                              value: book ?? '',
                              child: Text(book ?? ''),
                            );
                          }).toList(),
                          style: GoogleFonts.cairo(
                            textStyle: const TextStyle(
                              color: Color.fromRGBO(70, 70, 70, 1),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    )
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
      padding: EdgeInsets.only(top: 10),
      child: ListView.builder(
        controller: scrollController,
        padding: EdgeInsets.only(
          top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 42,
          bottom: 62 + MediaQuery.of(context).padding.bottom,
        ),
        itemCount: isApplied ? applyFilters().length : complaintList.length,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          final customer = isApplied ? applyFilters()[index] : complaintList[index];
          late String labelname;
          late String stt;
          Color stagecolor;

          switch (customer.stage) {
            case '1':
              labelname = 'PENDING';
              stagecolor = Color(0xFF448AFF);
              stt = '';
              break;
            case '2':
              labelname = 'ASSIGN';
              stagecolor = Color(0xFFFF4081);
              stt = customer.assigned!;
              break;
            case '3':
              labelname = 'COMPLETED';
              stagecolor = Color(0xFF69F0AE);
              stt = customer.closed == null ? '${formattedDate(customer.modified!)}\n${customer.assigned!}' : '${formattedDate(customer.closed!)}\n${customer.assigned!}';
              break;
            case '4':
              labelname = 'FEEDBACK';
              stagecolor = Color(0xFFE28B07);
              stt = customer.feedback!;
              break;
            default:
              labelname = 'PENDING';
              stagecolor = Colors.black;
              stt = '';
          }
          //print(customer.staffnote);
          return Column(children: [
            Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(color: Colors.white70, width: 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                margin: const EdgeInsets.only(bottom: 0, left: 12.0, right: 12.0, top: 8.0),
                child: InkWell(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return StatefulBuilder(
                            builder: (BuildContext context, StateSetter setState) {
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
                                    height: 500,
                                    padding: const EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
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
                                                customer.name!.length > 15 ? '${customer.name!.toUpperCase().substring(0, 15)} ...' : customer.name!.toUpperCase(),
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black),
                                              ),
                                              Text(
                                                'Created : ${customer.created == null ? '-' : customer.created!}',
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey),
                                              ),
                                              Text(
                                                'Assigned : ${customer.assigned == null ? '-' : customer.assigned!}',
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              TextButton(
                                                onPressed: () {
                                                  setState(() {
                                                    _makePhoneCall('tel:${customer.mobile!.toString()}');
                                                  });
                                                },
                                                child: Text(
                                                  customer.mobile!.toString(),
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Color.fromARGB(255, 87, 87, 87),
                                                  ),
                                                ),
                                              ),
                                              /*Text(
                                                customer.type!,
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey),
                                              ),
                                              Text(customer.street!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),*/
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
                                        const SizedBox(height: 10),
                                        Text(customer.details!,
                                            style: const TextStyle(
                                              fontSize: 10,
                                            )),
                                        const SizedBox(height: 5),
                                        ButtonTheme(
                                          alignedDropdown: true,
                                          child: DropdownButtonFormField<DropdownItem>(
                                            decoration: const InputDecoration(border: UnderlineInputBorder(borderSide: BorderSide.none), fillColor: Color.fromARGB(255, 255, 220, 123), hintStyle: TextStyle(color: Colors.white), filled: true, labelText: 'Stage', labelStyle: TextStyle(color: Colors.white)),
                                            dropdownColor: Colors.white,
                                            isExpanded: true,
                                            items: dropdownItems
                                                .map<DropdownMenuItem<DropdownItem>>(
                                                  (DropdownItem item) => DropdownMenuItem<DropdownItem>(
                                                    value: item,
                                                    child: Text(item.value),
                                                  ),
                                                )
                                                .toList(),
                                            onChanged: (newValue) {
                                              setState(() {
                                                selectedValue = newValue!;
                                                //print(selectedValue.id);
                                                if (newValue.id == 2) {
                                                  isAssign = true;
                                                } else {
                                                  isAssign = false;
                                                }
                                              });
                                            },
                                          ),
                                        ),
                                        const SizedBox(height: 15),
                                        if (isAssign == true) getAssignto(),
                                        /*const SizedBox(height: 15),
                                        TextField(
                                          controller: _dateController,
                                          readOnly: true,
                                          onTap: () => _selectDate(context),
                                          decoration: InputDecoration(
                                            labelText: 'Select Date',
                                            suffixIcon: Icon(Icons.calendar_today),
                                          ),
                                        ),*/
                                        const SizedBox(height: 15),
                                        TextField(
                                          keyboardType: TextInputType.multiline,
                                          maxLines: 4,
                                          controller: textController,
                                          cursorColor: Colors.grey,
                                          decoration: const InputDecoration(border: UnderlineInputBorder(borderSide: BorderSide.none), fillColor: Color.fromARGB(255, 255, 220, 123), hintStyle: TextStyle(color: Colors.white), filled: true, labelText: 'Notes here....', labelStyle: TextStyle(color: Colors.white)),
                                        ),
                                        const SizedBox(height: 10),
                                        if (customer.stage != '4') submitButton(customer.cid),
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
                        });
                  },
                  child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(children: <Widget>[
                        Row(children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${customer.name!.toUpperCase()}-${customer.codeNo == null ? '' : customer.codeNo!.toUpperCase()}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 5.0),
                                Text(customer.cNo!),
                                const SizedBox(height: 5.0),
                                Text('No.${customer.door}, ${customer.street}', style: const TextStyle(fontWeight: FontWeight.w700)),
                                Text('${customer.flatno}, ${customer.flatname}'),
                                const SizedBox(height: 5.0),
                                Text(customer.mobile.toString()),
                                const SizedBox(height: 5.0),
                                Text(customer.staffnote ?? ''),
                                const SizedBox(height: 5.0),
                              ],
                            ),
                          ),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: <Widget>[
                                  Text(
                                    labelname,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: stagecolor,
                                    ),
                                  ),
                                  const SizedBox(height: 15.0),
                                  Text(
                                    stt,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ]),
                        const Divider(),
                        Row(mainAxisAlignment: MainAxisAlignment.start, children: <Widget>[
                          Text(
                            '${customer.type!}  - ',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(customer.details!, style: const TextStyle(fontSize: 14)),
                          const SizedBox(height: 5.0),
                        ])
                      ])),
                )),
          ]);
        },
      ),
    );
  }

  Widget
      submitButton(cid) {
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
          setState(() {
            isLoading = true;
          });
          final status = selectedValue.id;
          final detail = textController.text;
          final empid = _requestController?.empid;
          complaintSbmt(status, detail, empid, cid);
        },
      ),
    );
  }

  complaintSbmt(
      type,
      detail,
      empid,
      cid) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      if (type == 2 && empid != '') {
        var requestBody = {
          "stage": type,
          "empid": empid,
          "details": detail
        };
        //print(requestBody);
        var response = await _otherRepository.complaintSts(curl, requestBody, cid);
        showToast(response["message"]);
        Navigator.pop(context);
        getCompList('');
      } else {
        var requestBody = {
          "stage": type,
          "details": detail
        };
        //print(requestBody);
        var response = await _otherRepository.complaintSts(curl, requestBody, cid);
        showToast(response["message"]);
        Navigator.pop(context);
        getCompList('');
      }
      setState(() {
        isLoading = false;
      });
    } catch (_) {
      //showToast("Try Again!");
    }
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
          drawerEnableOpenDragGesture: false,
          drawer: Drawer(
            child: Stack(
              children: [
                SizedBox(
                  height: 100,
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    const Text(
                      'Filter',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      width: 40,
                    ),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      /* InkWell(
                        child: const Text(
                          'All',
                          style: TextStyle(color: Colors.orangeAccent),
                        ),
                        onTap: () {
                          // Implement logic to apply filters here
                          Navigator.pop(context); // Close the drawer
                          setState(() {
                            query = '';
                            textController.text = '';
                            selectedActive = '';
                            queryActive = '';
                            queryTech = '';
                            queryArea = '';
                            queryStreet = '';
                            selectedRadioOption = '';
                            selectedRadioTech = '';
                            selectedRadioArea = '';
                          });
                        },
                      ),
                      const SizedBox(
                        width: 10,
                      ), */
                      InkWell(
                        child: const Text('Reset', style: TextStyle(color: Colors.orangeAccent)),
                        onTap: () {
                          // Implement logic to apply filters here
                          //Navigator.pop(context); // Close the drawer
                          setState(() {
                            query = '';
                            textController.text = '';
                            selectedActive = '';
                            queryActive = '';
                            queryTech = [];
                            queryStage = [];
                            queryArea = '';
                            queryStreet = '';
                            selectedRadioOption = '';
                            selectedItems = List.generate(countms, (index) => false);
                            selectedCItems = List.generate(4, (index) => false);
                            selectedRadioArea = '';
                          });
                        },
                      ),
                    ]),
                    ElevatedButton(
                      child: const Text('Apply'),
                      onPressed: () {
                        // Implement logic to apply filters here
                        Navigator.pop(context); // Close the drawer
                        setState(() {
                          query = textController.text;
                          queryActive = selectedActive;
                          //queryedStage.addAll(queryStage);
                          queryedList.addAll(queryTech);
                          streetList = [];
                          techList = [];
                          /* for (int i = 0; i < complaintList.length; i++) {
                            String? streetName;
                            if (queryedStage.contains(complaintList[i].stage)) {
                              streetName = complaintList[i].street;
                              if (!streetList.contains(streetName)) {
                                streetList.add(streetName!);
                              }
                            }
                          }
                          for (int i = 0; i < complaintList.length; i++) {
                            String? techName;
                            if (queryedStage.contains(complaintList[i].stage)) {
                              techName = complaintList[i].assigned;
                              if (!techList.contains(techName)) {
                                techList.add(techName!);
                              }
                            }
                          } */
                          if (queryedList.isNotEmpty) {
                            for (int i = 0; i < queryedList.length; i++) {
                              int newIndex = techList.indexOf(queryedList[i]);
                              selectedItems = List.generate(techList.length, (index) => false);
                              if (newIndex != -1) {
                                selectedItems[newIndex] = true;
                              }
                            }
                          } else {
                            selectedItems = List.generate(techList.length, (index) => false);
                          }
                          //print(queryedList);
                          applyFilters();
                          isApplied = true;
                        });
                      },
                    ),
                  ]),
                ),
                Padding(
                    padding: EdgeInsets.only(top: 70),
                    child: ListView(padding: const EdgeInsets.only(top: 4.0, bottom: 20.0), children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: TextField(
                          controller: textController,
                          decoration: InputDecoration(
                            labelText: 'Code, Name, Phone',
                            hintText: 'Enter....',
                            prefixIcon: Icon(Icons.search),
                          ),
                        ),
                      ),
                      /*  const ListTile(
                        title: Text(
                          'Status',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                        ),
                      ),
                      CheckboxListTile(
                        title: Text('UNASSIGN(PENDING)'),
                        value: selectedCItems[0],
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -2.0),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            selectedCItems[0] = value ?? false;
                            if (selectedCItems[0]) {
                              queryStage.add('1');
                            } else {
                              queryStage.remove('1');
                            }
                            queryedStage = [];
                          });
                        },
                      ),
                      CheckboxListTile(
                        title: Text('ASSIGN(PENDING)'),
                        value: selectedCItems[1],
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -2.0),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            selectedCItems[1] = value ?? false;
                            if (selectedCItems[1]) {
                              queryStage.add('2');
                            } else {
                              queryStage.remove('2');
                            }
                            queryedStage = [];
                          });
                        },
                      ),
                      CheckboxListTile(
                        title: Text('COMPLETED'),
                        value: selectedCItems[2],
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -2.0),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            selectedCItems[2] = value ?? false;
                            if (selectedCItems[2]) {
                              queryStage.add('3');
                            } else {
                              queryStage.remove('3');
                            }
                            queryedStage = [];
                          });
                        },
                      ),
                      CheckboxListTile(
                        title: Text('FEEDBACK'),
                        value: selectedCItems[3],
                        dense: true,
                        visualDensity: const VisualDensity(vertical: -2.0),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          setState(() {
                            selectedCItems[3] = value ?? false;
                            if (selectedCItems[3]) {
                              queryStage.add('4');
                            } else {
                              queryStage.remove('4');
                            }
                            queryedStage = [];
                          });
                        },
                      ), */
                      const ListTile(
                        title: Text(
                          'Technicians',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                        ),
                      ),
                      for (int i = 0; i < techList.length; i++)
                        CheckboxListTile(
                          title: Text(techList[i].toUpperCase()),
                          value: selectedItems[i],
                          dense: true,
                          visualDensity: const VisualDensity(vertical: -2.0),
                          controlAffinity: ListTileControlAffinity.leading,
                          onChanged: (value) {
                            setState(() {
                              selectedItems[i] = value ?? false;
                              if (selectedItems[i]) {
                                queryTech.add(techList[i]);
                              } else {
                                queryTech.remove(techList[i]);
                              }
                              queryedList = [];
                            });
                          },
                        ),
                      const ListTile(
                        title: Text(
                          'Streets',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                        ),
                      ),
                      for (int i = 0; i < streetList.length; i++)
                        RadioListTile<String>(
                          title: Text(streetList[i]),
                          value: streetList[i],
                          groupValue: selectedRadioOption,
                          dense: true,
                          visualDensity: const VisualDensity(vertical: -2.0),
                          onChanged: (value) {
                            setState(() {
                              selectedRadioOption = value!;
                              queryStreet = value;
                            });
                          },
                        ),
                      /* const ListTile(
                        title: Text(
                          'Area',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                        ),
                      ),
                      for (int i = 0; i < areaList.length; i++)
                        RadioListTile<String>(
                          title: Text(areaList[i]),
                          value: areaList[i],
                          groupValue: selectedRadioArea,
                          dense: true,
                          visualDensity: const VisualDensity(vertical: -2.0),
                          onChanged: (value) {
                            setState(() {
                              selectedRadioArea = value!;
                              queryArea = value;
                            });
                          },
                        ),
                      */
                    ]))
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            heroTag: 'Filter',
            onPressed: () {
              _scaffoldKey.currentState?.openDrawer();
              setState(() {
                isDrawerOpen = true;
              });
            },
            mini: true,
            child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(30)),
                child: Image.asset(
                  "assets/filter.gif",
                )),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat //MyFloatingActionButtonLocation(),
          ),
    );
  }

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
}

class DropdownItem {
  final int
      id;
  final String
      value;

  DropdownItem(
      this.id,
      this.value);

  @override
  String
      toString() {
    return value;
  }
}

class MyFloatingActionButtonLocation
    extends FloatingActionButtonLocation {
  @override
  Offset
      getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    // You can customize the position by returning the desired Offset.
    // For example, to position the button at the top right corner:
    return Offset(scaffoldGeometry.scaffoldSize.width / 2.5,
        scaffoldGeometry.scaffoldSize.height / 1.2);
  }

  @override
  String toString() =>
      'MyFloatingActionButtonLocation';
}
