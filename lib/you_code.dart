import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class YouCode extends ChangeNotifier {
  // متغير لتخزين جميع بيانات المشترك والأرصدة
  Map<String, dynamic> userData = {};

  Future<bool> sendData({required String phonenum}) async {
    var carddata = await post(
      Uri.parse("http://192.168.117.1:85/projectyou/login.php"),
      body: {"phonenum": phonenum},
    );

    if (carddata.statusCode == 200) {
      var responsdata = json.decode(carddata.body);
      if (responsdata['status'] == 'success') {
        userData = responsdata['data']; // حفظ البيانات القادمة من الجدولين
        notifyListeners();
        print(userData);
        return true;
      }
    }
    return false;
  }
}