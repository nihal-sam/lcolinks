import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lcolink/pages/home_screen.dart';
import 'package:google_fonts/google_fonts.dart';

/* 
Widget appbar(
    title,
    context,
    {backgroundColor}) {
  return AppBar(
    centerTitle:
        true,
    backgroundColor:
        backgroundColor ?? AppColor.colorbackground,
    elevation:
        0.0,
    leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new,
          color: AppColor.secondaryColor,
        ),
        onPressed: () {
          Navigator.pop(context);
        }),
    leadingWidth:
        54,
    title:
        Text(
      title,
      style: TextStyle(color: AppColor.black, fontFamily: "WorkSans", fontWeight: FontWeight.w700, fontSize: 16),
    ),
    /* actions: [
        Builder(
          builder: (context) => InkWell(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Image.asset(
                "assets/icons/drawer_icon.png",
                width: 34,
              ),
            ),
            onTap: () => Scaffold.of(context).openEndDrawer(),
          ),
        ),
      ]
   */
  );
}

Widget appbarwithmenu(
    title,
    context,
    {backgroundColor}) {
  return AppBar(
      centerTitle: true,
      backgroundColor: backgroundColor ?? AppColor.colorbackground,
      elevation: 0.0,
      leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.secondaryColor,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          }),
      title: Text(
        title,
        style: TextStyle(color: AppColor.black, fontFamily: "WorkSans", fontWeight: FontWeight.w700, fontSize: 16),
      ),
      actions: [
        Builder(
          builder: (context) => InkWell(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Image.asset(
                "assets/icons/drawer_icon.png",
                width: 34,
              ),
            ),
            onTap: () => Scaffold.of(context).openEndDrawer(),
          ),
        ),
      ]);
}
*/
Widget buildTextField(
    String
        labelText,
    TextInputType
        ipType,
    TextEditingController
        ipController,
    {maxL}) {
  return Padding(
    padding:
        const EdgeInsets.only(bottom: 20.0),
    child:
        TextFormField(
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: ipType,
      autofocus: false,
      style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: Colors.grey),
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        focusColor: const Color.fromARGB(255, 87, 87, 87),
        labelText: labelText,
        labelStyle: TextStyle(
          fontFamily: "WorkSans",
          fontWeight: FontWeight.w400,
          fontSize: 14,
          color: Colors.grey,
        ),
        hintText: labelText,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(15),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(15.0)),
          borderSide: BorderSide(color: Colors.yellow, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(15.0)),
          borderSide: BorderSide(color: Colors.yellowAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(12.0)),
          borderSide: BorderSide(color: Colors.red),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(12.0)),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
      controller: ipController,
      maxLength: maxL,
      readOnly: (ipType == TextInputType.streetAddress || labelText == "Pincode") ? true : false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $labelText';
        } else {
          if (ipType == TextInputType.phone) {
            if (value.length < 10) {
              return 'Please enter valid phone number';
            } else if (value.length > 10) {
              return 'Please enter valid phone number';
            }
          } else if (ipType == TextInputType.emailAddress) {
            bool emailValid = RegExp(r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$').hasMatch(value);
            if (emailValid != true) {
              return 'Please enter valid email';
            }
          } else if (labelText == "Pincode") {
            if (value.length < 6) {
              return 'Please enter valid pin number';
            } else if (value.length > 6) {
              return 'Please enter valid pin number';
            }
          }
        }
        return null;
        //return null;
      },
    ),
  );
}

Widget
    titleText() {
  return RichText(
    textAlign:
        TextAlign.center,
    text:
        TextSpan(text: 'LCO', style: GoogleFonts.cairo(textStyle: const TextStyle(fontSize: 40, fontWeight: FontWeight.w300, color: Color.fromRGBO(70, 70, 70, 1))), children: [
      TextSpan(
        text: 'LINK',
        style: GoogleFonts.cairo(textStyle: const TextStyle(color: Color.fromRGBO(130, 146, 169, 1), fontSize: 40, fontWeight: FontWeight.w300)),
      ),
    ]),
  );
}

/*
Widget banner(
    img) {
  return ClipRRect(
    borderRadius:
        BorderRadius.circular(20),
    child:
        (Image.asset(
      img,
      fit: BoxFit.cover,
    )),
  );
}

Widget buttonText(
    String
        labelText) {
  return Align(
    alignment:
        Alignment.bottomCenter,
    child:
        MaterialButton(
      height: 48,
      minWidth: 200,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onPressed: () {},
      color: AppColor.buttonBackground,
      child: Text(
        labelText,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color.fromARGB(255, 87, 87, 87),
        ),
      ),
    ),
  );
}

Widget buttonFunction(
    String
        labelText,
    VoidCallback
        onPressed) {
  return Align(
    alignment:
        Alignment.bottomCenter,
    child:
        MaterialButton(
      height: 48,
      minWidth: 200,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onPressed: () {
        onPressed();
      },
      color: AppColor.buttonBackground,
      child: Text(
        labelText,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color.fromARGB(255, 87, 87, 87),
        ),
      ),
    ),
  );
}
 */
void showToast(
    String?
        msg,
    {Toast toastLength =
        Toast.LENGTH_SHORT}) {
  Fluttertoast.showToast(
      msg: msg!,
      toastLength: toastLength,
      backgroundColor: Colors.orange);
}

void showLoadingDialog(
    BuildContext
        context) {
  showDialog(
    barrierDismissible:
        false,
    context:
        context,
    builder:
        (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: const Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        ),
      );
    },
  );
}

/* 
getFilePath(
    source) async {
  try {
    final XFile?
        uploadedImage =
        await ImagePicker().pickImage(source: source ?? ImageSource.gallery);
    return uploadedImage!.path;
  } catch (e) {
    return null;
  }
}

Future<CroppedFile?>
    cropImage(File image) async {
  return await ImageCropper()
      .cropImage(
    maxHeight:
        400,
    maxWidth:
        400,
    sourcePath:
        image.path,
    aspectRatioPresets: [
      CropAspectRatioPreset.square,
    ],
    compressQuality:
        100,
    uiSettings: [
      AndroidUiSettings(
        toolbarTitle: 'Cropper',
        toolbarColor: Colors.blue,
        toolbarWidgetColor: Colors.white,
        initAspectRatio: CropAspectRatioPreset.square,
      ),
      IOSUiSettings(
        title: 'Cropper',
        minimumAspectRatio: 1.0,
      ),
    ],
  );
}

Future<void> openMap(
    double
        latitude,
    double
        longitude) async {
  String
      googleUrl =
      "google.navigation:q=$latitude,$longitude&mode=d";
  if (await canLaunch(
      googleUrl)) {
    await launch(googleUrl);
  } else {
    throw 'Could not open the map.';
  }
}
 */
Future<void> showMyDialog(
    BuildContext
        context,
    String?
        msg) async {
  return showDialog<
      void>(
    context:
        context,
    barrierDismissible:
        false, // user must tap button!
    builder:
        (BuildContext context) {
      return AlertDialog(
          title: Text(msg!),
          titleTextStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            fontFamily: "WorkSans",
            color: Color.fromARGB(255, 0, 0, 0),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          actionsPadding: const EdgeInsets.all(20),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            MaterialButton(
              height: 48,
              minWidth: 80,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomeScreen(),
                  ),
                );
              },
              color: Colors.yellowAccent,
              child: const Text(
                "Close",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color.fromARGB(255, 87, 87, 87),
                ),
              ),
            ),
          ]);
    },
  );
}
