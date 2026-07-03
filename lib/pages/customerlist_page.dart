import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/model/customerlist.dart';
import 'package:lcolink/pages/customer_detail.dart';
import 'package:lcolink/pages/customerall_page.dart';
import 'package:lcolink/pages/home_screen.dart';
//import 'package:lcolink/pages/login_page.dart';
import 'package:lcolink/repository/other_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerList
    extends StatefulWidget {
  CustomerList(
      {Key? key,
      required this.title,
      this.cusId})
      : super(key: key);

  final String?
      title;
  final int?
      cusId;

  @override
  _CustomerListState createState() =>
      _CustomerListState();
}

class _CustomerListState
    extends State<CustomerList>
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
  final ScrollController
      scrollController =
      ScrollController();
  double
      topBarOpacity =
      0.0;
  String
      selectedRadioOption =
      '';
  String
      selectedActive =
      '';
  String
      selectedPaid =
      '';
  bool
      selectedPack =
      false;
  String
      selectedValue =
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
  List<bool>
      cardStates =
      [];
  bool
      isLoading =
      true;
  int sortBy =
      1;
  int?
      selectedLang;
  List<String>?
      books;
  bool
      isShow =
      true;
  bool
      isClick =
      false;
  int?
      clickId;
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
    super.initState();
    getListCustomer();
    //getHomedta();

    Future.delayed(const Duration(seconds: 1),
        () {
      setState(() {
        isLoading = false;
      });
    });
    /* Future.delayed(const Duration(seconds: 4),
        () {
      _scrollToSelectedCustomer(customerList, widget.cusId ?? 0);
    }); */
  }

  @override
  void
      dispose() {
    for (var controller
        in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  getListCustomer() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      cmpCode = prefs.getString('cable')!;
      selectedLang = prefs.getInt('language')!;
      selectedValue = widget.title!;
    });
    try {
      var response = await _otherRepository.getListCust(curl, widget.title, context);
      setState(() {
        booksList.add('Advance Search');
        for (int i = 0; i < response['filters']['Area'].length; i++) {
          booksList.add(response['filters']['Area'][i]);
          booksList.add('${response['filters']['Area'][i]}:All');
        }
        for (int i = 0; i < response['filters']['StrName'].length; i++) {
          streetList.add(response['filters']['StrName'][i]);
        }
        for (int i = 0; i < response['filters']['MsoDetail'].length; i++) {
          if (response['filters']['MsoDetail'][i] == "") {
            msoList.add('UNASSIGNED');
          } else {
            msoList.add(response['filters']['MsoDetail'][i]);
          }
        }
        _controllers = List.generate(
          response['data'].length,
          (index) => AnimationController(
            vsync: this,
            duration: Duration(milliseconds: 300),
          ),
        );
        selectedItems = List.generate(response['filters']['MsoDetail'].length, (index) => false);
        for (int i = 0; i < response['data'].length; i++) {
          customerList = List<Customer>.from(response["data"].map((item) => Customer.fromJson(item)));
        }
        //print(customerList);
        count = response['data'].length;
        countms = response['filters']['MsoDetail'].length;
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

  _scrollToSelectedCustomer(
      List<Customer> customers,
      int cusId) {
    final index =
        _findIndexOfSelectedCustomer(customers, cusId);
    if (index !=
        -1) {
      scrollController.animateTo(
        index * 120, // Assuming each item has the same height
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

// Define a method to find the index of the selected customer
  int _findIndexOfSelectedCustomer(
      List<Customer> customers,
      int cusId) {
    for (int i = 0;
        i < customers.length;
        i++) {
      if (customers[i].cusId == cusId) {
        return i;
      }
    }
    // If the selected customer is not found, return -1
    return -1;
  }

  payment(
      codeno,
      pay) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
    });
    try {
      var requestBody = {
        "id": codeno,
        "amount": pay
      };
      var response = await _otherRepository.quickpay(curl, requestBody);
      print(response);
      showToast(response['message']);
      if (response['message'] == 'Quick Payment Suessful') {
        setState(() {
          isShow = false;
          clickId = codeno;
        });
      }
      Navigator.pop(context);
      /* streetList = [];
      msoList = [];
      customerList = [];
      count = 0;
      countms = 0;
      _controllers = [];
      selectedItems = [];
      getListCustomer(); */
    } catch (_) {
      //showToast("Unauthorised!...");
    }
  }

  List
      booksList =
      [];
  Widget
      getAppBarUI() {
    //print(selectedLang);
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
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 12 - 8.0 * topBarOpacity,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DropdownButton<String>(
                      value: selectedValue,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedValue = newValue!;
                          if (selectedValue == "Advance Search") {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CustomerAllList(),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CustomerList(title: selectedValue),
                              ),
                            );
                          }
                        });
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
                    Text(
                      '${applyFilters().length} / $count',
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  final GlobalKey<ScaffoldState>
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
  String
      queryActive =
      '';
  List
      queryList =
      [];
  List
      queryedList =
      [];
  bool
      queryDue =
      false;
  bool
      queryDueZero =
      false;
  bool
      queryPack =
      false;
  bool
      isExpanded =
      false;
  final textController =
      TextEditingController();
  bool
      isApplied =
      false;
  List<Customer>
      applyFilters() {
    print(query);
    return customerList.where((customer) {
      return (queryRadio.isEmpty || queryRadio == customer.strName) && ((queryedList.isEmpty || queryedList.contains(customer.msoDetail)) || (queryedList.isEmpty && customer.msoDetail == '')) && (query.isEmpty || (customer.contact!.toLowerCase()).contains(query.toLowerCase()) || (customer.codeNo!.toLowerCase()).contains(query.toLowerCase()) || (customer.newsno!.toLowerCase()).contains(query.toLowerCase()) || (customer.name!.toLowerCase()).contains(query.toLowerCase()) || (customer.block!.toLowerCase()).contains(query.toLowerCase()) || (customer.smartCard!.toLowerCase()).contains(query.toLowerCase())) && (!queryDue || (customer.pay != 0 && double.parse(customer.pendingDue!) > 0)) && (!queryDueZero || (customer.pay == 0 || double.parse(customer.pendingDue!) <= 0)) && (queryActive.isEmpty || queryActive == customer.status) && (!queryPack || (customer.package!).isEmpty);
    }).toList();
  }

  void
      sortCustomers() {
    setState(() {
      if (sortBy == 0) {
        customerList.sort((a, b) => a.newsno!.compareTo(b.newsno!));
      } else if (sortBy == 1) {
        customerList.sort((a, b) => a.name!.compareTo(b.name!));
      } else {
        customerList.sort((a, b) => a.doorNo!.compareTo(b.doorNo!));
      }
    });
  }

  @override
  Widget
      build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          // Pop the current route and return true to allow back navigation
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const HomeScreen(),
            ),
          );
          return true;
        },
        child: /*FutureBuilder(
            future: _future,
            builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              } else {
                // Your UI code here
                return */
            Container(
                color: FitnessAppTheme.background,
                child: Scaffold(
                  key: _scaffoldKey,
                  backgroundColor: Color.fromARGB(5, 0, 0, 0),
                  body: isLoading ? _buildSkeletonLoader() : _buildContent(),
                  drawerEnableOpenDragGesture: false,
                  onDrawerChanged: (isClosed) {
                    setState(() {
                      isDrawerOpen = false;
                    });
                  },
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
                              InkWell(
                                child: const Text(
                                  'All',
                                  style: TextStyle(color: Colors.orangeAccent),
                                ),
                                onTap: () {
                                  // Implement logic to apply filters here
                                  Navigator.pop(context); // Close the drawer
                                  setState(() {
                                    selectedRadioOption = '';
                                    query = '';
                                    queryRadio = '';
                                    queryList = [];
                                    queryDueZero = false;
                                    queryDue = false;
                                    textController.text = '';
                                    selectedItems = List.generate(countms, (index) => false);
                                    selectedPaid = '';
                                    selectedActive = '';
                                    queryActive = '';
                                  });
                                },
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              InkWell(
                                child: const Text('Reset', style: TextStyle(color: Colors.orangeAccent)),
                                onTap: () {
                                  // Implement logic to apply filters here
                                  //Navigator.pop(context); // Close the drawer
                                  setState(() {
                                    selectedRadioOption = '';
                                    query = '';
                                    queryRadio = '';
                                    queryList = [];
                                    queryDueZero = false;
                                    queryDue = false;
                                    textController.text = '';
                                    selectedItems = List.generate(countms, (index) => false);
                                    selectedPaid = '';
                                    selectedActive = '';
                                    queryActive = '';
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
                                  queryRadio = selectedRadioOption;
                                  queryActive = selectedActive;
                                  queryedList.addAll(queryList);
                                  if (selectedPack == true) {
                                    queryPack = true;
                                  } else {
                                    queryPack = false;
                                  }
                                  applyFilters();
                                  isApplied = true;
                                  if (selectedPaid == 'A') {
                                    queryDueZero = true;
                                    queryDue = false;
                                  } else if (selectedPaid == 'I') {
                                    queryDueZero = false;
                                    queryDue = true;
                                  } else {
                                    queryDueZero = false;
                                    queryDue = false;
                                  }
                                });
                              },
                            ),
                          ]),
                        ),
                        Padding(
                            padding: const EdgeInsets.only(top: 70),
                            child: ListView(padding: const EdgeInsets.only(top: 4.0, bottom: 20.0), children: <Widget>[
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: TextField(
                                  controller: textController,
                                  /*  onChanged: (value) {
                      setState(() {
                        query = value;
                      });
                    }, */
                                  decoration: const InputDecoration(
                                    labelText: 'Code, Name, Phone, Door, Card, Flat',
                                    hintText: 'Enter....',
                                    prefixIcon: Icon(Icons.search),
                                  ),
                                ),
                              ),
                              Row(children: [
                                Radio(
                                  value: 0,
                                  groupValue: sortBy,
                                  onChanged: (value) {
                                    setState(() {
                                      sortBy = value as int;
                                    });
                                    sortCustomers();
                                  },
                                ),
                                Text('Sort by  Code'), /*------------------door code change -------------------*/
                              ]),
                              Row(children: [
                                Radio(
                                  value: 1,
                                  groupValue: sortBy,
                                  onChanged: (value) {
                                    setState(() {
                                      sortBy = value as int;
                                    });
                                    sortCustomers();
                                  },
                                ),
                                Text('Sort by Name'),
                              ]),
                              Row(children: [
                                Radio(
                                  value: 2,
                                  groupValue: sortBy,
                                  onChanged: (value) {
                                    setState(() {
                                      sortBy = value as int;
                                    });
                                    sortCustomers();
                                  },
                                ),
                                Text('Sort by Door No'),
                              ]),
                              const ListTile(
                                title: Text(
                                  'MSO Details',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                                ),
                              ),
                              for (int i = 0; i < msoList.length; i++)
                                CheckboxListTile(
                                  title: Text(msoList[i]),
                                  value: selectedItems[i],
                                  dense: true,
                                  visualDensity: const VisualDensity(vertical: -2.0),
                                  controlAffinity: ListTileControlAffinity.leading,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedItems[i] = value ?? false;
                                      if (selectedItems[i]) {
                                        if (msoList[i] == "UNASSIGNED") {
                                          queryList.add('');
                                        } else {
                                          queryList.add(msoList[i]);
                                        }
                                      } else {
                                        if (msoList[i] == "UNASSIGNED") {
                                          queryList.remove('');
                                        } else {
                                          queryList.remove(msoList[i]);
                                        }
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
                                      queryRadio = value;
                                    });
                                  },
                                ),
                              if (selectedValue.contains('All'))
                                const ListTile(
                                  title: Text(
                                    'Status',
                                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                                  ),
                                ),
                              if (selectedValue.contains('All'))
                                RadioListTile<String>(
                                  title: const Text('Active'),
                                  value: 'A',
                                  groupValue: selectedActive,
                                  dense: true,
                                  visualDensity: const VisualDensity(vertical: -2.0),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedActive = value!;
                                      // queryActive = value;
                                    });
                                  },
                                ),
                              if (selectedValue.contains('All'))
                                RadioListTile<String>(
                                  title: const Text('Inactive'),
                                  value: 'I',
                                  groupValue: selectedActive,
                                  dense: true,
                                  visualDensity: const VisualDensity(vertical: -2.0),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedActive = value!;
                                      //queryActive = value;
                                    });
                                  },
                                ),
                              const ListTile(
                                title: Text(
                                  'Payment Status',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                                ),
                              ),
                              RadioListTile<String>(
                                title: const Text('Paid'),
                                value: 'A',
                                groupValue: selectedPaid,
                                dense: true,
                                visualDensity: const VisualDensity(vertical: -2.0),
                                onChanged: (value) {
                                  setState(() {
                                    selectedPaid = value!;
                                  });
                                },
                              ),
                              RadioListTile<String>(
                                title: const Text('Not Paid'),
                                value: 'I',
                                groupValue: selectedPaid,
                                dense: true,
                                visualDensity: const VisualDensity(vertical: -2.0),
                                onChanged: (value) {
                                  setState(() {
                                    selectedPaid = value!;
                                  });
                                },
                              ),
                              const ListTile(
                                title: Text(
                                  'Package Details',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                                ),
                              ),
                              CheckboxListTile(
                                title: Text('NO PACKAGE'),
                                value: selectedPack,
                                dense: true,
                                visualDensity: const VisualDensity(vertical: -2.0),
                                controlAffinity: ListTileControlAffinity.leading,
                                onChanged: (value) {
                                  setState(() {
                                    selectedPack = value!;
                                  });
                                },
                              ),
                            ]))
                      ],
                    ),
                  ),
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
                          heroTag: 'Filter',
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
                                "assets/filter.gif",
                              )),
                        ),
                      ),
                      Visibility(
                        visible: isExpanded,
                        child: FloatingActionButton(
                          heroTag: 'All',
                          elevation: 5.0,
                          onPressed: () {
                            setState(() {
                              selectedRadioOption = '';
                              query = '';
                              queryRadio = '';
                              queryList = [];
                              queryDueZero = false;
                              queryDue = false;
                              textController.text = '';
                              selectedItems = List.generate(countms, (index) => false);
                              selectedPaid = '';
                              selectedActive = '';
                              queryActive = '';
                            });
                          },
                          mini: true,
                          backgroundColor: Colors.redAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                          child: const Text(
                            'ALL',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: isExpanded,
                        child: FloatingActionButton(
                          heroTag: 'Active',
                          elevation: 5.0,
                          onPressed: () {
                            setState(() {
                              selectedActive = 'A';
                              isApplied = true;
                              applyFilters();
                            });
                          },
                          mini: true,
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                          child: const Text(
                            'ACTIVE',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: isExpanded,
                        child: FloatingActionButton(
                          heroTag: 'Inactive',
                          elevation: 5.0,
                          onPressed: () {
                            setState(() {
                              selectedActive = 'I';
                              isApplied = true;
                              applyFilters();
                            });
                          },
                          mini: true,
                          backgroundColor: Colors.pinkAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                          child: const Text(
                            'INACTIVE',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                          ),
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
                    ],
                  ),
                  floatingActionButtonLocation: isDrawerOpen ? FloatingActionButtonLocation.miniEndFloat : FloatingActionButtonLocation.miniStartFloat,
                )));
  }

  Widget
      _buildSkeletonLoader() {
    return Stack(
      children: [
        _buildAppBarSkeleton(),
        ListView.builder(
          controller: scrollController,
          padding: EdgeInsets.only(
            top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 42,
            bottom: 62 + MediaQuery.of(context).padding.bottom,
          ),
          itemCount: isApplied ? applyFilters().length : customerList.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return _buildCardSkeleton();
          },
        ),
        SizedBox(height: MediaQuery.of(context).padding.bottom),
      ],
    );
  }

  Widget
      _buildAppBarSkeleton() {
    return Container(
      decoration: BoxDecoration(
        color: FitnessAppTheme.white.withOpacity(topBarOpacity),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32.0),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: FitnessAppTheme.grey.withOpacity(0.4 * topBarOpacity),
            offset: const Offset(1.1, 1.1),
            blurRadius: 10.0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(height: MediaQuery.of(context).padding.top),
          Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16 - 8.0 * topBarOpacity,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Container(
                    width: 100, // Placeholder width
                    height: 20, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                ),
                Container(
                  width: 100, // Placeholder width
                  height: 20, // Placeholder height
                  color: Colors.grey[300], // Placeholder color
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 12 - 8.0 * topBarOpacity,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 100, // Placeholder width
                  height: 20, // Placeholder height
                  color: Colors.grey[300], // Placeholder color
                ),
                Container(
                  width: 100, // Placeholder width
                  height: 20, // Placeholder height
                  color: Colors.grey[300], // Placeholder color
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget
      _buildCardSkeleton() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white70, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.only(
        bottom: 0,
        left: 12.0,
        right: 12.0,
        top: 8.0,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100, // Placeholder width
                    height: 20, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 150, // Placeholder width
                    height: 16, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 200, // Placeholder width
                    height: 16, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 100, // Placeholder width
                    height: 16, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100, // Placeholder width
                    height: 20, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 150, // Placeholder width
                    height: 16, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 200, // Placeholder width
                    height: 16, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 100, // Placeholder width
                    height: 16, // Placeholder height
                    color: Colors.grey[300], // Placeholder color
                  ),
                ],
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Container(
                  width: 100, // Placeholder width
                  height: 100, // Placeholder height
                  color: Colors.grey[300], // Placeholder color
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget
      _buildContent() {
    return Stack(
      children: <Widget>[
        Scrollbar(
            thumbVisibility: true,
            radius: Radius.circular(8),
            thickness: 16,
            controller: scrollController,
            child: ListView.builder(
              shrinkWrap: true,
              controller: scrollController,
              padding: EdgeInsets.only(
                top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 62,
                bottom: 62 + MediaQuery.of(context).padding.bottom,
              ),
              itemCount: isApplied ? applyFilters().length : customerList.length,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                final customer = isApplied ? applyFilters()[index] : customerList[index];
                return Column(
                  children: [
                    Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: (isClick && clickId == customer.cusId) ? Colors.amber : Colors.white70, width: (isClick && clickId == customer.cusId) ? 2 : 1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      margin: const EdgeInsets.only(
                        bottom: 0,
                        left: 12.0,
                        right: 12.0,
                        top: 8.0,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    isClick = true;
                                    clickId = customer.cusId;
                                  });
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CustomerDet(
                                        detailId: customer.cusId,
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                        height: 30,
                                        child: Text(
                                          selectedLang == 2 ? customer.nameTamil! : customer.name!.toUpperCase(),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                    const SizedBox(height: 5.0),
                                    GestureDetector(
                                        onLongPress: () {
                                          Clipboard.setData(ClipboardData(text: customer.smartCard!));
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Copied smart card number')),
                                          );
                                        },
                                        child: Text(
                                          customer.smartCard!,
                                          style: const TextStyle(
                                            fontSize: 15,
                                          ),
                                        )),
                                    const SizedBox(height: 5.0),
                                    Text(
                                      customer.strName!,
                                      style: const TextStyle(
                                        fontSize: 10,
                                      ),
                                    ),
                                    const SizedBox(height: 5.0),
                                    Text(
                                      '${customer.doorNo!}, ${customer.block}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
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
                                      child: Text(
                                        '${customer.codeNo!} - ${customer.newsno}',
                                        style: const TextStyle(
                                          fontSize: 15,
                                        ),
                                      )),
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
                                        maxLines: 1,
                                        softWrap: true,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 15,
                                        ),
                                      )),
                                  const SizedBox(height: 5.0),
                                  Text(
                                    customer.msoDetail!,
                                    style: const TextStyle(
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: clickId == customer.cusId && isShow == false
                                    ? const Text('', textAlign: TextAlign.center)
                                    : InkWell(
                                        onTap: () {
                                          setState(() {
                                            isClick = true;
                                          });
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
                                                    height: 220,
                                                    padding: EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
                                                    margin: EdgeInsets.only(top: 45),
                                                    decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [
                                                      BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                                    ]),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            const Text(
                                                              'Amount:',
                                                              style: TextStyle(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14,
                                                                color: Color.fromARGB(255, 214, 158, 3),
                                                              ),
                                                            ),
                                                            Text('${customer.amount!}${customer.concession! != '0.00' ? ' ( - ${customer.concession!})' : ''}'),
                                                          ],
                                                        ),
                                                        const SizedBox(height: 8),
                                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                          const Text(
                                                            'Dues:',
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 14,
                                                              color: Color.fromARGB(255, 214, 158, 3),
                                                            ),
                                                          ),
                                                          Text('* ${customer.pendingDue!}'),
                                                        ]),
                                                        const SizedBox(height: 8),
                                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                          const Text(
                                                            'Total:',
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 14,
                                                              color: Color.fromARGB(255, 214, 158, 3),
                                                            ),
                                                          ),
                                                          Text('${customer.pay!}${customer.balance! != 0 ? ' ( + ${customer.balance!})' : ''}'),
                                                        ]),
                                                        const SizedBox(height: 30),
                                                        Align(
                                                          alignment: Alignment.bottomRight,
                                                          child: OutlinedButton(
                                                            child: const Text(
                                                              "Quick Pay",
                                                              style: TextStyle(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14,
                                                                color: Color.fromARGB(255, 87, 87, 87),
                                                              ),
                                                            ),
                                                            onPressed: () {
                                                              payment(customer.cusId, customer.pay);
                                                            },
                                                          ),
                                                        )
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
                                                              "assets/quickpay.gif",
                                                              width: 72,
                                                              height: 72,
                                                            )),
                                                      )), // top part
                                                ]),
                                              );
                                            },
                                          );
                                        },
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
                                                      fontSize: 24,
                                                      color: FitnessAppTheme.nearlyDarkBlue,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Quick Pay',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      color: FitnessAppTheme.grey.withOpacity(0.5),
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
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            )),
        getAppBarUI(),
        SizedBox(
          height: MediaQuery.of(context).padding.bottom,
        ),
      ],
    );
  }
}
/* 
class CurvePainter
    extends CustomPainter {
  final double?
      angle;
  final List<Color>?
      colors;

  CurvePainter(
      {this.colors,
      this.angle = 140});

  @override
  void paint(
      Canvas canvas,
      Size size) {
    List<Color>
        colorsList =
        [];
    if (colors !=
        null) {
      colorsList = colors ?? [];
    } else {
      colorsList.addAll([
        Colors.white,
        Colors.white
      ]);
    }

    final shdowPaint = new Paint()
      ..color = Colors.black.withOpacity(0.4)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;
    final shdowPaintCenter =
        new Offset(size.width / 2, size.height / 2);
    final shdowPaintRadius =
        math.min(size.width / 2, size.height / 2) - (14 / 2);
    canvas.drawArc(
        new Rect.fromCircle(center: shdowPaintCenter, radius: shdowPaintRadius),
        degreeToRadians(278),
        degreeToRadians(360 - (365 - angle!)),
        false,
        shdowPaint);

    shdowPaint.color =
        Colors.grey.withOpacity(0.3);
    shdowPaint.strokeWidth =
        8;
    canvas.drawArc(
        new Rect.fromCircle(center: shdowPaintCenter, radius: shdowPaintRadius),
        degreeToRadians(278),
        degreeToRadians(360 - (365 - angle!)),
        false,
        shdowPaint);

    shdowPaint.color =
        Colors.grey.withOpacity(0.2);
    shdowPaint.strokeWidth =
        10;
    canvas.drawArc(
        new Rect.fromCircle(center: shdowPaintCenter, radius: shdowPaintRadius),
        degreeToRadians(278),
        degreeToRadians(360 - (365 - angle!)),
        false,
        shdowPaint);

    shdowPaint.color =
        Colors.grey.withOpacity(0.1);
    shdowPaint.strokeWidth =
        11;
    canvas.drawArc(
        new Rect.fromCircle(center: shdowPaintCenter, radius: shdowPaintRadius),
        degreeToRadians(278),
        degreeToRadians(360 - (365 - angle!)),
        false,
        shdowPaint);

    final rect = new Rect.fromLTWH(
        0.0,
        0.0,
        size.width,
        size.width);
    final gradient =
        new SweepGradient(
      startAngle: degreeToRadians(268),
      endAngle: degreeToRadians(270.0 + 360),
      tileMode: TileMode.repeated,
      colors: colorsList,
    );
    final paint = new Paint()
      ..shader = gradient.createShader(rect)
      ..strokeCap = StrokeCap.round // StrokeCap.round is not recommended.
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;
    final center =
        new Offset(size.width / 2, size.height / 2);
    final radius =
        math.min(size.width / 2, size.height / 2) - (14 / 2);

    canvas.drawArc(
        new Rect.fromCircle(center: center, radius: radius),
        degreeToRadians(278),
        degreeToRadians(360 - (365 - angle!)),
        false,
        paint);

    final gradient1 =
        new SweepGradient(
      tileMode: TileMode.repeated,
      colors: [
        Colors.white,
        Colors.white
      ],
    );

    var cPaint =
        new Paint();
    cPaint
      ..shader = gradient1.createShader(rect);
    cPaint
      ..color = Colors.white;
    cPaint
      ..strokeWidth = 14 / 2;
    canvas.save();

    final centerToCircle =
        size.width / 2;
    canvas.save();

    canvas.translate(centerToCircle,
        centerToCircle);
    canvas.rotate(degreeToRadians(angle! +
        2));

    canvas.save();
    canvas.translate(0.0,
        -centerToCircle + 14 / 2);
    canvas.drawCircle(
        new Offset(0, 0),
        14 / 5,
        cPaint);

    canvas.restore();
    canvas.restore();
    canvas.restore();
  }

  @override
  bool shouldRepaint(
      CustomPainter oldDelegate) {
    return true;
  }

  double
      degreeToRadians(double degree) {
    var redian =
        (math.pi / 180) * degree;
    return redian;
  }
}

Stack(children: <Widget>[
                      ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.only(
                          top: AppBar().preferredSize.height + MediaQuery.of(context).padding.top + 42,
                          bottom: 62 + MediaQuery.of(context).padding.bottom,
                        ),
                        itemCount: isApplied ? applyFilters().length : customerList.length,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          final customer = isApplied ? applyFilters()[index] : customerList[index];
                          return Column(children: [
                            Card(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(color: Colors.white70, width: 1), borderRadius: BorderRadius.circular(20), //!cardStates[index] ? BorderRadius.circular(20) :BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))
                              ),
                              margin: const EdgeInsets.only(bottom: 0, left: 12.0, right: 12.0, top: 8.0),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(children: <Widget>[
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
                                          /* setState(() {
                                  cardStates[index] = !cardStates[index];
                                  if (cardStates[index]) {
                                    _controllers[index].forward();
                                  } else {
                                    _controllers[index].reverse();
                                  }
                                }); */
                                        },
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(customer.name!.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                                            const SizedBox(height: 5.0),
                                            Text(customer.smartCard!, style: const TextStyle(fontSize: 12)),
                                            const SizedBox(height: 5.0),
                                            Text(customer.strName!, style: const TextStyle(fontSize: 12)),
                                            const SizedBox(height: 5.0),
                                            Text(customer.doorNo!, style: const TextStyle(fontSize: 12)),
                                          ],
                                        )),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(customer.codeNo!, style: const TextStyle(fontSize: 12)),
                                        const SizedBox(height: 5.0),
                                        Text(
                                          customer.contact!,
                                          style: const TextStyle(fontSize: 12),
                                          maxLines: 1,
                                          softWrap: true,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 5.0),
                                        Text(customer.msoDetail!, style: const TextStyle(fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: InkWell(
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
                                                    height: 220,
                                                    padding: EdgeInsets.only(left: 20, top: 45, right: 20, bottom: 20),
                                                    margin: EdgeInsets.only(top: 45),
                                                    decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [
                                                      BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                                    ]),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            const Text(
                                                              'Amount:',
                                                              style: TextStyle(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14,
                                                                color: Color.fromARGB(255, 214, 158, 3),
                                                              ),
                                                            ),
                                                            Text('${customer.amount!}${customer.concession! != '0.00' ? ' ( - ${customer.concession!})' : ''}'),
                                                          ],
                                                        ),
                                                        const SizedBox(height: 8),
                                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                          const Text(
                                                            'Dues:',
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 14,
                                                              color: Color.fromARGB(255, 214, 158, 3),
                                                            ),
                                                          ),
                                                          Text('* ${customer.pendingDue!}'),
                                                        ]),
                                                        const SizedBox(height: 8),
                                                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                                          const Text(
                                                            'Total:',
                                                            style: TextStyle(
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 14,
                                                              color: Color.fromARGB(255, 214, 158, 3),
                                                            ),
                                                          ),
                                                          Text('${customer.pay!}${customer.balance! != 0 ? ' ( + ${customer.balance!})' : ''}'),
                                                        ]),
                                                        const SizedBox(height: 30),
                                                        Align(
                                                          alignment: Alignment.bottomRight,
                                                          child: OutlinedButton(
                                                            child: const Text(
                                                              "Quick Pay",
                                                              style: TextStyle(
                                                                fontWeight: FontWeight.w600,
                                                                fontSize: 14,
                                                                color: Color.fromARGB(255, 87, 87, 87),
                                                              ),
                                                            ),
                                                            onPressed: () {
                                                              payment(customer.cusId, customer.pay);
                                                            },
                                                          ),
                                                        )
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
                                                              "assets/quickpay.gif",
                                                              width: 72,
                                                              height: 72,
                                                            )),
                                                      )), // top part
                                                ]),
                                              );
                                            },
                                          );
                                        },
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
                                                  Text(
                                                    'Quick Pay',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontFamily: FitnessAppTheme.fontName,
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 10,
                                                      letterSpacing: 0.0,
                                                      color: FitnessAppTheme.grey.withOpacity(0.5),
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
                                  ),
                                ]),
                              ),
                            ),*/
/* SizeTransition(
                    sizeFactor: CurvedAnimation(
                      parent: _controllers[index],
                      curve: Curves.fastOutSlowIn,
                    ),
                    axisAlignment: 0.0,
                    child: Container(
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20)),
                      ),
                      margin: const EdgeInsets.only(left: 12.0, right: 12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ComplaintPage(title: customer.name, cusid: customer.cusId),
                                ),
                              );
                            },
                            child: Text(
                              'for Complaint'.toUpperCase(),
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              print(customer.cusId);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CustomerDet(detailId: customer.cusId),
                                ),
                              );
                            },
                            child: Text(
                              'More Detail'.toUpperCase(),
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ) *
                          ]);
                        },
                      ),
                      getAppBarUI(),
                      SizedBox(
                        height: MediaQuery.of(context).padding.bottom,
                      ),
                    ]),
 */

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
