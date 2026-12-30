import 'package:appyou/you_code.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home.dart';
import 'maincontainer.dart';
class LoginScreen extends StatelessWidget {
  TextEditingController phonenum = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end, // محاذاة العناصر لليمين
            children: [
              SizedBox(height: 40),

              // 1. الشعار في الأعلى (وسط الشاشة)
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      'YOU',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 50),

              // 2. العنوان الرئيسي والفرعي
              Text(
                textDirection: TextDirection.rtl,
                'رقم هاتفك:',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),
              Text(
                textDirection: TextDirection.rtl,
                'الرجاء إدخال رقم هاتفك',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),

              SizedBox(height: 30),

              // 3. اسم حقل الإدخال
              Text(
                textDirection: TextDirection.rtl,
                'رقم هاتفك:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),

              // حقل إدخال رقم الهاتف (TextField)
              TextField(
                controller: phonenum  ,
                keyboardType: TextInputType.phone,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintTextDirection: TextDirection.rtl,
                  hintText: 'رقم هاتفك:',
                  hintStyle: TextStyle(color: Colors.grey[400]),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0), // حواف دائرية كاملة
                    borderSide: BorderSide(color: Colors.grey, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(color: Color(0xFF165B7A), width: 2),
                  ),
                ),
              ),

              SizedBox(height: 30),

              // 4. زر الدخول
              Align(

                alignment: Alignment.centerLeft,
                child: SizedBox(

                  width: 160, // عرض مخصص للزر
                  height: 50,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF165B7A),
                    ),
                    onPressed: ()async{
                    bool issccess=await context.read<YouCode>().sendData(phonenum: phonenum.text);
                    if(issccess == true) {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MainContainerScreen(),));
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("حدث خطى او رقم الهاتف غير صحيح"),
                        backgroundColor: Colors.red,
                        )
                      );
                    }
                  },

                      child:Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_forward, color: Colors.white),
                          SizedBox(width: 12),
                          Text('الدخول', style: TextStyle(fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          ),
                        ],
                      ),)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
