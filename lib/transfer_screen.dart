import 'package:flutter/material.dart';

class TransferScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),

          // النص التوضيحي (رقم الهاتف المرسل إليه)
          Align(
            alignment: Alignment.centerRight,
            child: Text('رقم الهاتف المرسل إليه:',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(height: 12),

          // حقل إدخال الرقم مع أيقونة جهات الاتصال
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.contacts_outlined, size: 28, color: Colors.black54),
                onPressed: () {
                  // فتح جهات الاتصال
                },
              ),
              SizedBox(width: 8),

              Expanded(
                child: TextField(
                  keyboardType: TextInputType.phone,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    hintText: '73x xxx xxx',
                    hintStyle: TextStyle(color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      borderSide: BorderSide(color: Color(0xFF165B7A), width: 2),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24),

          // زر التالي
          SizedBox(
            width: 150,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF165B7A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
                elevation: 0,
              ),
              onPressed: () {
                // إجراء زر التالي
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_forward, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    'التالي',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 40),

          // عنوان قسم التفاصيل السفلية
          Center(
            child: Text(
              'تفاصيل استخدام خدمة تحويل الرصيد\nلآخر 7 أيام',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),
          SizedBox(height: 30),

          // نص لا يوجد تاريخ
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.only(right: 14.0),
              child: Text('لا يوجد تاريخ',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}