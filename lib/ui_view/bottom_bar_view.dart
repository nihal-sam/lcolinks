import 'dart:convert';
import 'dart:math'
    as math;
//import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:lcolink/custom_drawer/fitness_app_theme.dart';
import 'package:lcolink/model/tabIcon_data.dart';
import 'package:flutter/material.dart';
//import 'package:lcolink/pages/customer_detail.dart';
import 'package:lcolink/pages/customerall_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../main.dart';
import 'package:http/http.dart'
    as http;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BottomBarView
    extends StatefulWidget {
  const BottomBarView(
      {Key? key,
      this.tabIconsList,
      this.changeIndex,
      this.addClick})
      : super(key: key);

  final Function(int index)?
      changeIndex;
  final Function()?
      addClick;
  final List<TabIconData>?
      tabIconsList;
  @override
  _BottomBarViewState createState() =>
      _BottomBarViewState();
}

class CustomSuggestion {
  final String
      name;
  final int
      cusid; // Assuming 'cusid' is an integer.

  CustomSuggestion(
      this.name,
      this.cusid);
}

class _BottomBarViewState
    extends State<BottomBarView>
    with
        TickerProviderStateMixin {
  AnimationController?
      animationController;
  /* final GlobalKey<FormState>
      _formKey =
      GlobalKey<FormState>();
  final TextEditingController
      _textFieldController =
      TextEditingController(); */
  String?
      curl;
  int?
      selectedLang;
  String?
      token;
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();

  @override
  void
      initState() {
    animationController =
        AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    animationController?.forward();
    super.initState();
  }

  Future<List<CustomSuggestion>>
      fetchData(String pattern) async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      curl = prefs.getString('curl');
      selectedLang = prefs.getInt('language')!;
      token = prefs.getString("authtoken");
    });
    final apiUrl =
        '$curl/api/customers/search/$pattern';
    final response =
        await http.get(Uri.parse(apiUrl), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Token': token!
    });

    if (response.statusCode ==
        200) {
      final Map<String, dynamic> jsonResponse = json.decode(response.body);

      if (jsonResponse.containsKey('data')) {
        final List<dynamic> data = jsonResponse['data'];
        //final List<String> suggestions = data.map((item) => item['seach'].toString()).toList();
        final List<CustomSuggestion> suggestions = data
            .map((item) => CustomSuggestion(
                  item['seach'].toString(),
                  item['cusid'] as int,
                ))
            .toList();
        return suggestions;
      } else {
        throw Exception('Data not found in API response');
      }
    } else {
      throw Exception('Failed to load data from the API');
    }
  }

  @override
  Widget
      build(BuildContext context) {
    /* String
        selectedValue =
        '';
    int selectedCusid =
        -1; */

    String
        rupeeSymbol() {
      return String.fromCharCode(0xE3C7);
    }

    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: <Widget>[
        AnimatedBuilder(
          animation: animationController!,
          builder: (BuildContext context, Widget? child) {
            return Transform(
              transform: Matrix4.translationValues(0.0, 0.0, 0.0),
              child: PhysicalShape(
                color: FitnessAppTheme.white,
                elevation: 16.0,
                clipper: TabClipper(radius: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: animationController!, curve: Curves.fastOutSlowIn)).value * 38.0),
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      height: 42,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8, top: 4),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: TabIcons(
                                  tabIconData: widget.tabIconsList?[0],
                                  removeAllSelect: () {
                                    setRemoveAllSelection(widget.tabIconsList?[0]);
                                    widget.changeIndex!(0);
                                  }),
                            ),
                            Expanded(
                              child: TabIcons(
                                  tabIconData: widget.tabIconsList?[1],
                                  removeAllSelect: () {
                                    setRemoveAllSelection(widget.tabIconsList?[1]);
                                    widget.changeIndex!(1);
                                  }),
                            ),
                            SizedBox(
                              width: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: animationController!, curve: Curves.fastOutSlowIn)).value * 64.0,
                            ),
                            Expanded(
                              child: TabIcons(
                                  tabIconData: widget.tabIconsList?[2],
                                  removeAllSelect: () {
                                    setRemoveAllSelection(widget.tabIconsList?[2]);
                                    widget.changeIndex!(2);
                                  }),
                            ),
                            Expanded(
                              child: TabIcons(
                                  tabIconData: widget.tabIconsList?[3],
                                  removeAllSelect: () {
                                    setRemoveAllSelection(widget.tabIconsList?[3]);
                                    widget.changeIndex!(3);
                                  }),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).padding.bottom,
                    )
                  ],
                ),
              ),
            );
          },
        ),
        if (widget.tabIconsList?[0].isSelected == true)
          Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
            child: SizedBox(
              width: 38 * 2.0,
              height: 38 + 32.0,
              child: Container(
                alignment: Alignment.topCenter,
                color: Colors.transparent,
                child: SizedBox(
                  width: 38 * 1.5,
                  height: 38 * 1.5,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ScaleTransition(
                      alignment: Alignment.center,
                      scale: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: animationController!, curve: Curves.fastOutSlowIn)),
                      child: Container(
                        decoration: BoxDecoration(
                          color: FitnessAppTheme.nearlyDarkBlue,
                          gradient: LinearGradient(colors: [
                            FitnessAppTheme.nearlyDarkBlue,
                            HexColor('#6A88E5'),
                          ], begin: Alignment.topLeft, end: Alignment.bottomRight),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.4), offset: const Offset(0, 0), blurRadius: 3)
                          ],
                          /* boxShadow: <BoxShadow>[
                            BoxShadow(color: FitnessAppTheme.nearlyDarkBlue.withOpacity(0.4), offset: const Offset(8.0, 16.0), blurRadius: 16.0),
                          ], */
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            splashColor: Colors.white.withOpacity(0.1),
                            highlightColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CustomerAllList(),
                              ),
                            ),
                            //onTap: widget.addClick,
                            /* onTap: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return Dialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      elevation: 0,
                                      backgroundColor: Colors.transparent,
                                      child: Stack(
                                        children: <Widget>[
                                          Container(
                                              padding: EdgeInsets.only(left: 20, top: 30, right: 20, bottom: 20),
                                              margin: EdgeInsets.only(top: 45),
                                              decoration: BoxDecoration(shape: BoxShape.rectangle, color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [
                                                BoxShadow(color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
                                              ]),
                                              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: <Widget>[
                                                InkWell(
                                                    onTap: () => Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) => CustomerAllList(),
                                                          ),
                                                        ),
                                                    child: RichText(
                                                      text: TextSpan(text: rupeeSymbol(), style: const TextStyle(fontFamily: 'MaterialIcons', fontSize: 20, color: Colors.amberAccent, fontWeight: FontWeight.bold), children: const [
                                                        TextSpan(
                                                          text: ' Advance Search',
                                                          style: TextStyle(fontFamily: 'Opensans', color: Colors.black54, fontSize: 14, fontWeight: FontWeight.w500),
                                                        ),
                                                      ]),
                                                    )),
                                                const SizedBox(height: 35),
                                                Form(
                                                  key: _formKey,
                                                  child: TypeAheadFormField<CustomSuggestion>(
                                                    textFieldConfiguration: TextFieldConfiguration(
                                                      autofocus: true,
                                                      controller: _textFieldController,
                                                      decoration: const InputDecoration(
                                                        labelText: 'Search',
                                                        labelStyle: TextStyle(color: Colors.black54),
                                                        suffixIcon: Icon(Icons.qr_code_scanner),
                                                        suffixIconColor: Colors.black54,
                                                        contentPadding: EdgeInsets.only(left: 0),
                                                      ),
                                                    ),
                                                    suggestionsCallback: (pattern) async {
                                                      if (pattern.length < 3) {
                                                        // Show no suggestions when less than 3 characters are typed.
                                                        return [];
                                                      }
                                                      return await fetchData(pattern);
                                                      //return data.where((item) => item.toLowerCase().contains(pattern.toLowerCase()));
                                                    },
                                                    itemBuilder: (context, suggestion) {
                                                      return Card(
                                                        color: Colors.white,
                                                        child: ListTile(
                                                            title: Text(suggestion.name),
                                                            textColor: Colors.grey,
                                                            shape: Border(
                                                              bottom: BorderSide(color: Colors.black12),
                                                            )),
                                                      );
                                                    },
                                                    onSuggestionSelected: (suggestion) {
                                                      setState(() {
                                                        selectedValue = suggestion.name; // Store the selected name.
                                                        selectedCusid = suggestion.cusid; // Store the selected cusid.
                                                        _textFieldController.text = selectedValue;
                                                      });
                                                      Navigator.of(context).pop();
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) => CustomerDet(detailId: selectedCusid),
                                                        ),
                                                      );
                                                      Future.delayed(Duration(seconds: 2), () {
                                                        // Clear the input field
                                                        _textFieldController.clear();
                                                      });
                                                    },
                                                    validator: (value) {
                                                      if (value == null || value.isEmpty) {
                                                        return 'Please select a value.';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                ),
                                              ])), // bottom part
                                          Positioned(
                                              left: 20,
                                              right: 20,
                                              child: CircleAvatar(
                                                backgroundColor: Colors.transparent,
                                                radius: 45,
                                                child: ClipRRect(
                                                    borderRadius: BorderRadius.all(Radius.circular(45)),
                                                    child: Image.asset(
                                                      "assets/search.gif",
                                                      width: 62,
                                                      height: 62,
                                                    )),
                                              )), // top part
                                        ],
                                      ));
                                },
                              );
                            }, */
                            child: const Icon(
                              Icons.search_sharp,
                              color: FitnessAppTheme.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  void setRemoveAllSelection(
      TabIconData? tabIconData) {
    if (!mounted)
      return;
    setState(() {
      widget.tabIconsList?.forEach((TabIconData tab) {
        tab.isSelected = false;
        if (tabIconData!.index == tab.index) {
          tab.isSelected = true;
        }
      });
    });
  }
}

class TabIcons
    extends StatefulWidget {
  const TabIcons(
      {Key? key,
      this.tabIconData,
      this.removeAllSelect})
      : super(key: key);

  final TabIconData?
      tabIconData;
  final Function()?
      removeAllSelect;
  @override
  _TabIconsState createState() =>
      _TabIconsState();
}

class _TabIconsState
    extends State<TabIcons>
    with
        TickerProviderStateMixin {
  /* int wallet =
      0; 
  final Future<SharedPreferences>
      _prefs =
      SharedPreferences.getInstance();*/
  @override
  void
      initState() {
    widget.tabIconData?.animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..addStatusListener((AnimationStatus status) {
        if (status == AnimationStatus.completed) {
          if (!mounted) return;
          widget.removeAllSelect!();
          widget.tabIconData?.animationController?.reverse();
        }
      });
    //getData();
    super.initState();
  }

  void
      setAnimation() {
    widget.tabIconData?.animationController?.forward();
  }

  /* getData() async {
    SharedPreferences
        prefs =
        await _prefs;
    setState(() {
      print(prefs.getString('authtoken'));
      if (prefs.getString("authtoken") == null) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
      }
    });
  }
 */
  @override
  Widget
      build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Center(
        child: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          onTap: () {
            if (!widget.tabIconData!.isSelected) {
              setAnimation();
            }
          },
          child: IgnorePointer(
            child: Stack(
              fit: StackFit.expand,
              alignment: AlignmentDirectional.center,
              children: <Widget>[
                ScaleTransition(
                  alignment: Alignment.center,
                  scale: Tween<double>(begin: 0.88, end: 1.0).animate(CurvedAnimation(parent: widget.tabIconData!.animationController!, curve: const Interval(0.1, 1.0, curve: Curves.fastOutSlowIn))),
                  //child: Image.asset(widget.tabIconData!.isSelected ? widget.tabIconData!.selectedImagePath : widget.tabIconData!.imagePath),
                  child: FaIcon(
                    (widget.tabIconData!.isSelected ? widget.tabIconData!.selectedImagePath : widget.tabIconData!.imagePath),
                    color: widget.tabIconData!.isSelected ? Colors.amber : Colors.indigoAccent,
                    size: 24,
                  ),
                ),
                Positioned(
                  top: 4,
                  left: 6,
                  right: 0,
                  child: ScaleTransition(
                    alignment: Alignment.center,
                    scale: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: widget.tabIconData!.animationController!, curve: const Interval(0.2, 1.0, curve: Curves.fastOutSlowIn))),
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: FitnessAppTheme.nearlyDarkBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 6,
                  bottom: 8,
                  child: ScaleTransition(
                    alignment: Alignment.center,
                    scale: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: widget.tabIconData!.animationController!, curve: Interval(0.5, 0.8, curve: Curves.fastOutSlowIn))),
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: FitnessAppTheme.nearlyDarkBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 6,
                  right: 8,
                  bottom: 0,
                  child: ScaleTransition(
                    alignment: Alignment.center,
                    scale: Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: widget.tabIconData!.animationController!, curve: Interval(0.5, 0.6, curve: Curves.fastOutSlowIn))),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: FitnessAppTheme.nearlyDarkBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ), /* 
                if (widget.tabIconData!.index == 1)
                  Positioned(
                    top: 0,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: FitnessAppTheme.nearlyDarkBlue, shape: BoxShape.rectangle, borderRadius: BorderRadius.only(topLeft: Radius.circular(10), bottomRight: Radius.circular(10))),
                      child: Text(
                        '${wallet.toInt()}',
                        style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ), */
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TabClipper
    extends CustomClipper<Path> {
  TabClipper(
      {this.radius = 38.0});

  final double
      radius;

  @override
  Path getClip(
      Size size) {
    final Path
        path =
        Path();

    final double
        v =
        radius * 2;
    path.lineTo(0,
        0);
    path.arcTo(
        Rect.fromLTWH(0, 0, radius, radius),
        degreeToRadians(180),
        degreeToRadians(90),
        false);
    path.arcTo(
        Rect.fromLTWH(((size.width / 2) - v / 2) - radius + v * 0.04, 0, radius, radius),
        degreeToRadians(270),
        degreeToRadians(70),
        false);

    path.arcTo(
        Rect.fromLTWH((size.width / 2) - v / 2, -v / 2, v, v),
        degreeToRadians(160),
        degreeToRadians(-140),
        false);

    path.arcTo(
        Rect.fromLTWH((size.width - ((size.width / 2) - v / 2)) - v * 0.04, 0, radius, radius),
        degreeToRadians(200),
        degreeToRadians(70),
        false);
    path.arcTo(
        Rect.fromLTWH(size.width - radius, 0, radius, radius),
        degreeToRadians(270),
        degreeToRadians(90),
        false);
    path.lineTo(size.width,
        0);
    path.lineTo(size.width,
        size.height);
    path.lineTo(0,
        size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(TabClipper oldClipper) =>
      true;

  double
      degreeToRadians(double degree) {
    final double
        redian =
        (math.pi / 180) * degree;
    return redian;
  }
}

class BottomNavClipper
    extends CustomClipper<Path> {
  @override
  Path getClip(
      Size size) {
    final path =
        Path();
    final cornerRadius =
        50.0; // Adjust this value for your desired curve radius.

    path.moveTo(0,
        cornerRadius);
    path.quadraticBezierTo(
        0,
        0,
        cornerRadius,
        0);

    path.lineTo(size.width - cornerRadius,
        0);
    path.quadraticBezierTo(
        size.width,
        0,
        size.width,
        cornerRadius);

    path.lineTo(size.width,
        size.height);
    path.quadraticBezierTo(
        size.width,
        size.height,
        size.width - cornerRadius,
        size.height);

    path.lineTo(0,
        size.height);
    path.quadraticBezierTo(
        0,
        size.height,
        0,
        size.height - cornerRadius);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(
      CustomClipper<Path> oldClipper) {
    return false;
  }
}
