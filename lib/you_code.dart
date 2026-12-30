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

  Future<String> transferBalance({
    required String receiverPhone,
    required String amount,
  }) async {
    String senderPhone = userData['phone_number']?.toString() ?? '';

    var response = await post(
      Uri.parse("http://192.168.117.1:85/projectyou/transfer.php"),
      body: {
        "sender_phone": senderPhone,
        "receiver_phone": receiverPhone.trim(),
        "amount": amount.trim(),
      },
    );

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      if (data['status'] == 'success') {
        userData['main_balance'] = data['new_balance'];
        notifyListeners();
        return "success";
      } else {
        return data['message'] ?? "فشل التحويل";
      }
    }
    return "خطأ في الاتصال بالسيرفر";
  }
}