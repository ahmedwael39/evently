import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UiToat {

  static showsuccess(String massage)=>Fluttertoast.showToast(
        msg: massage,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: Colors.green,
        textColor: Colors.white,
    );
  static showerorr([String? massage])=>Fluttertoast.showToast(
        msg:massage ?? 'something erorr',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: Colors.red,
        textColor: Colors.white,
    );
}

