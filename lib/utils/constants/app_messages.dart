import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import 'app_colors.dart';

void appPrint(String message) {
  log("=====>  $message <=====", name: 'Logging');
}

void showSuccessToast(String message) {
  Get.snackbar('', message,
      icon: const Icon(Icons.done, color: Colors.white),
      backgroundColor: Colors.green,
      colorText: Colors.white);
}

void errorToast(String message){
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor:AppColors.blue,
      textColor: Colors.white,
      fontSize: 16.0 //message font size
  );
}