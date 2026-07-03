// ignore_for_file: library_private_types_in_public_api, use_build_context_synchronously

import 'dart:async';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lcolink/custom_drawer/common.dart';
import 'package:lcolink/model/complaint.dart';
import 'package:lcolink/model/tabIcon_data.dart';
import 'package:flutter/material.dart';
import 'package:lcolink/pages/admin_page.dart';
import 'package:lcolink/pages/change_pswd.dart';
import 'package:lcolink/pages/complaint_page.dart';
import 'package:lcolink/pages/login_page.dart';
import 'package:lcolink/pages/printer_conn.dart';
import 'package:lcolink/ui_view/bottom_bar_view.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/ui_view/my_diary_screen.dart';
import 'package:lcolink/pages/help_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lcolink/pages/new_customer.dart';

class HomeScreen
    extends StatefulWidget {
  const HomeScreen(
      {super.key});

  @override
  _HomeScreenState createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen>
    with
        TickerProviderStateMixin {
  List<TabIconData>
      tabIconsList =
      TabIconData.tabIconsList;

  Widget
      tabBody =
      Container(
    color:
        FitnessAppTheme.background,
  );
  int?
      selectedLang;
  String?
      curl;
  List<Assign>
      assignList =
      [];
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();
  String
      image =
      '';
  bool
      isImage =
      false;
  String
      names =
      '';
  String
      cmpCode =
      '';
  String
      email =
      '';
  GlobalKey<ScaffoldState>
      _scaffoldKey =
      GlobalKey<ScaffoldState>();
  bool
      isDrawerOpen =
      false;

  String
      utype =
      '';
  @override
  void
      initState() {
    getDetailsHome();
    tabIconsList.forEach((TabIconData
        tab) {
      tab.isSelected = false;
    });
    tabIconsList[0].isSelected =
        true;

    super.initState();
    tabBody =
        const MyDiaryScreen();
  }

  @override
  void
      dispose() {
    super.dispose();
  }

  getDetailsHome() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      if (prefs.getString('userImage') != "") {
        isImage = true;
        image = prefs.getString('userImage')!;
        if (image.startsWith('http://')) {
          image = image.replaceFirst('http://', 'https://');
        }
      }
      names = prefs.getString('userName')!;
      cmpCode = prefs.getString('code')!;
      email = prefs.getString('userEmail')!;
      utype = prefs.getString('userType')!;
      selectedLang = prefs.getInt('language')!;
      print(utype); // E,T,S,A,P
    });
  }

  @override
  Widget
      build(BuildContext context) {
    return Container(
      color: FitnessAppTheme.background,
      child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.transparent,
          body: Stack(
            children: <Widget>[
              tabBody,
              bottomBar(),
            ],
          ),
          drawerEnableOpenDragGesture: false,
          onDrawerChanged: (isClosed) {
            setState(() {
              isDrawerOpen = false;
              tabIconsList[3].isSelected = isClosed ? true : false;
            });
          },
          drawer: Drawer(
            child: ListView(padding: EdgeInsets.zero, children: <Widget>[
              UserAccountsDrawerHeader(
                  currentAccountPicture: isImage == true
                      ? CircleAvatar(
                          backgroundImage: NetworkImage(image, scale: 1.0),
                        )
                      : const CircleAvatar(
                          backgroundImage: AssetImage('assets/default.jpg'),
                        ),
                  accountEmail: Text(email, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                  accountName: Text(
                    names,
                    style: const TextStyle(fontSize: 24.0, color: Colors.white),
                  ),
                  decoration: const BoxDecoration(image: DecorationImage(image: AssetImage('assets/banner.png'), opacity: 0.9, scale: 5, fit: BoxFit.cover))),
              if (utype == 'A' || utype == 'S')
                ListTile(
                  leading: const FaIcon(FontAwesomeIcons.solidFileText, color: Color(0xFFab0d3e), size: 18),
                  minLeadingWidth: 24,
                  horizontalTitleGap: 0,
                  title: const Text(
                    'Summary',
                    style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Admin_page(),
                      ),
                    );
                  },
                ),
              if (utype == 'A' || utype == 'S')
                const Divider(
                  color: Color.fromARGB(255, 153, 58, 88),
                  indent: 24,
                  endIndent: 24,
                  height: 1,
                ),
              ListTile(
                leading: const FaIcon(FontAwesomeIcons.wallet, color: Color(0xFFab0d3e), size: 18),
                minLeadingWidth: 24,
                horizontalTitleGap: 0,
                title: const Text(
                  'Wallet',
                  style: TextStyle(fontSize: 16, color: Colors.blueGrey),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HelpScreen(),
                    ),
                  );
                },
              ),
              const Divider(
                color: Color.fromARGB(255, 153, 58, 88),
                indent: 24,
                endIndent: 24,
                height: 1,
              ),
              ListTile(
                leading: const FaIcon(FontAwesomeIcons.userPlus, color: Color(0xFFab0d3e), size: 18),
                minLeadingWidth: 24,
                horizontalTitleGap: 0,
                title: const Text(
                  'New Customer',
                  style: TextStyle(fontSize: 18, color: Colors.blueGrey),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NewCustomer(),
                    ),
                  );
                },
              ),
              const Divider(
                color: Color.fromARGB(255, 153, 58, 88),
                indent: 24,
                endIndent: 24,
                height: 1,
              ),
              ListTile(
                leading: const FaIcon(FontAwesomeIcons.solidFlag, color: Color(0xFFab0d3e), size: 18),
                minLeadingWidth: 24,
                horizontalTitleGap: 0,
                title: const Text(
                  'Complaint',
                  style: TextStyle(fontSize: 18, color: Colors.blueGrey),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ComplaintPage(),
                    ),
                  );
                },
              ),
              const Divider(
                color: Color.fromARGB(255, 153, 58, 88),
                indent: 24,
                endIndent: 24,
                height: 1,
              ),
              ListTile(
                leading: const FaIcon(FontAwesomeIcons.userLock, color: Color(0xFFab0d3e), size: 18),
                minLeadingWidth: 24,
                horizontalTitleGap: 0,
                title: const Text(
                  'Change Password',
                  style: TextStyle(fontSize: 18, color: Colors.blueGrey),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ChangePswd(),
                    ),
                  );
                },
              ),
              const Divider(
                color: Color.fromARGB(255, 153, 58, 88),
                indent: 24,
                endIndent: 24,
                height: 1,
              ),
              ListTile(
                leading: const FaIcon(FontAwesomeIcons.print, color: Color(0xFFab0d3e), size: 18),
                minLeadingWidth: 24,
                horizontalTitleGap: 0,
                title: const Text(
                  'Printer',
                  style: TextStyle(fontSize: 18, color: Colors.blueGrey),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PrinterCnct(),
                    ),
                  );
                },
              ),
              const Divider(
                color: Color.fromARGB(255, 153, 58, 88),
                indent: 24,
                endIndent: 24,
                height: 1,
              ),
              ListTile(
                leading: const FaIcon(FontAwesomeIcons.powerOff, color: Color(0xFFab0d3e), size: 18),
                minLeadingWidth: 24,
                horizontalTitleGap: 0,
                title: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 18, color: Colors.blueGrey),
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
                                const Text('Do you want to logout?'),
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
                                    onPressed: () async {
                                      Navigator.pop(context);

                                      final prefs = await SharedPreferences.getInstance();
                                      prefs.remove('authtoken');
                                      prefs.remove('userImage');
                                      prefs.remove('userName');
                                      showToast("Unauthorized... Please Login");
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => LoginPage(),
                                        ),
                                      );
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
              const Divider(
                color: Color.fromARGB(255, 153, 58, 88),
                indent: 24,
                endIndent: 24,
                height: 1,
              ),
              const SizedBox(
                height: 30,
              ),
              const Padding(
                  padding: EdgeInsets.only(left: 16, right: 20, bottom: 10),
                  child: Text(
                    'Language',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  )),
              Padding(
                  padding: const EdgeInsets.only(left: 20, right: 16, bottom: 10),
                  child: ListTile(
                      title: const Text('English', style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(width: selectedLang == 1 ? 0.5 : 0.1, color: Color.fromARGB(255, 153, 58, 88)),
                        borderRadius: BorderRadius.circular(20), //<-- SEE HERE
                      ),
                      leading: CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 153, 58, 88),
                        radius: selectedLang == 1 ? 18 : 14,
                        child: const Text(
                          'EN',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                      trailing: Radio(
                        value: 1,
                        groupValue: selectedLang,
                        onChanged: (value) async {
                          SharedPreferences prefs = await _prefs;
                          setState(() {
                            selectedLang = value as int;
                            prefs.setInt('language', selectedLang!);
                          });
                        },
                      ))),
              Padding(
                  padding: const EdgeInsets.only(left: 20, right: 16),
                  child: ListTile(
                      title: const Text('Tamil', style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(width: selectedLang == 2 ? 0.5 : 0.1, color: Color.fromARGB(255, 153, 58, 88)),
                        borderRadius: BorderRadius.circular(20), //<-- SEE HERE
                      ),
                      leading: CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 153, 58, 88),
                        radius: selectedLang == 2 ? 18 : 14,
                        child: const Text(
                          'TA',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                      trailing: Radio(
                        value: 2,
                        groupValue: selectedLang,
                        visualDensity: const VisualDensity(vertical: -2.0),
                        onChanged: (value) async {
                          SharedPreferences prefs = await _prefs;
                          setState(() {
                            selectedLang = value as int;
                            prefs.setInt('language', selectedLang!);
                          });
                        },
                      ))),
            ]),
          )),
    );
  }

  Future<bool>
      getData() async {
    await Future<dynamic>.delayed(const Duration(milliseconds: 2000));
    return true;
  }

  Widget
      bottomBar() {
    return Column(
      children: <Widget>[
        const Expanded(
          child: SizedBox(),
        ),
        BottomBarView(
          tabIconsList: tabIconsList,
          addClick: () {},
          changeIndex: (int index) {
            if (index == 0) {
              setState(() {
                tabBody = const MyDiaryScreen();
              });
            } else if (index == 1) {
              setState(() {
                tabBody = const HelpScreen();
              });
            } else if (index == 2) {
              setState(() {
                tabBody = const ComplaintPage();
              });
            } else if (index == 3) {
              _scaffoldKey.currentState!.openDrawer();
              setState(() {
                isDrawerOpen = true;
              });
            }
          },
        ),
      ],
    );
  }
}
