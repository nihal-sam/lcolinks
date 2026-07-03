// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'dart:io';
import 'package:lcolink/custom_drawer/app_theme.dart';
import 'package:lcolink/pages/code_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart'
    show
        kIsWeb;
import 'package:lcolink/pages/home_screen.dart';
import 'package:lcolink/pages/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void
    main() async {
  WidgetsFlutterBinding
      .ensureInitialized();
  await SystemChrome
      .setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]).then((_) =>
      runApp(MyApp()));
}

class MyApp
    extends StatelessWidget {
  @override
  Widget
      build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: !kIsWeb && Platform.isAndroid ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
    return MaterialApp(
      title: 'LCO LINK',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.amber,
        textTheme: AppTheme.textTheme,
        platform: TargetPlatform.iOS,
      ),
      home: MyHomePage(),
      //home: CustomerDet(detailId: 147),
    );
  }
}

class HexColor
    extends Color {
  HexColor(
      final String hexColor)
      : super(_getColorFromHex(hexColor));

  static int
      _getColorFromHex(String hexColor) {
    hexColor =
        hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length ==
        6) {
      hexColor = 'FF' + hexColor;
    }
    return int.parse(hexColor,
        radix: 16);
  }
}

class MyHomePage
    extends StatefulWidget {
  const MyHomePage(
      {super.key});

  @override
  _MyHomePageState createState() =>
      _MyHomePageState();
}

class _MyHomePageState
    extends State<MyHomePage> {
  @override
  void
      initState() {
    super.initState();
    _initializeData();
  }

  Future<void>
      _initializeData() async {
    final prefs =
        await SharedPreferences.getInstance();

    String?
        authtoken =
        prefs.getString('authtoken');
    String?
        curl =
        prefs.getString('curl');
    if (authtoken ==
        null) {
      if (curl == null || curl == "") {
        Timer(const Duration(seconds: 3), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => CodePage())));
      } else {
        Timer(const Duration(seconds: 3), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage())));
      }
    } else {
      Timer(const Duration(seconds: 1), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen())));
    }
  }

  @override
  Widget
      build(BuildContext context) {
    return Container(
        color: const Color.fromRGBO(255, 216, 0, 1),
        child: Image.asset("assets/logo.png", height: MediaQuery.of(context).size.height));
  }
}
