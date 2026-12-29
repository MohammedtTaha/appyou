import 'package:appyou/you_code.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'card_balance.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_controller.dart';

// ==========================================
// 1. واجهة القائمة الرئيسية (توضع في ملف home_screen.dart)
// ==========================================
class HomeScreen extends StatelessWidget {

  final List<String> images = [
    'assets/1.jpg', // هنا مسار الصورة
    'assets/2.jpg',
    'assets/3.jpg',
    'assets/4.jpg',
    'assets/5.jpg'
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        SizedBox(height: 10,),
        CarouselSlider(
          options: CarouselOptions(
            height: 250,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 5),
            enlargeCenterPage: true,
            viewportFraction: 0.9,
                  ),
          items:images.map((imagePath){
            return ClipRRect(
              borderRadius: BorderRadius.circular(12.0),

              child: Image.asset(imagePath, fit: BoxFit.cover,width: double.infinity,),
            );
        }).toList(),

        )
        ,
        SizedBox(height: 16,)
        ,
        Container(
          margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.only(left: 80, bottom: 16, top: 16, right: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            textDirection: TextDirection.rtl,
            children: [
              // السطر الأول: تعرفة الخط
              Row(
                textDirection: TextDirection.ltr,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['tariff_name']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(
                          value,
                          style: const TextStyle(color: Colors.teal, fontSize: 16),
                        );
                      },
                    ),
                  ),
                  const Text(
                    "تعرفة الخط :",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // السطر الثاني: تاريخ التفعيل
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Selector<YouCode, String>(
                    selector: (context, provider) =>
                    provider.userData['line_activation_date']?.toString() ?? '',
                    builder: (context, value, child) {
                      return Text(
                        value,
                        style: const TextStyle(color: Colors.teal, fontSize: 15),
                      );
                    },
                  ),
                  const Text(
                    'تاريخ التفعيل :',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // السطر الثالث: حالة الخط
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Selector<YouCode, String>(
                    selector: (context, provider) =>
                    provider.userData['line_status']?.toString() ?? '',
                    builder: (context, value, child) {
                      return Text(
                        value,
                        style: TextStyle(
                          color: value == 'مفعل' ? Colors.green : Colors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                  const Text(
                    'حالة الخط :',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // السطر الرابع: خدمة واصل
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Selector<YouCode, String>(
                    selector: (context, provider) =>
                    provider.userData['wasel_service']?.toString() ?? '0',
                    builder: (context, value, child) {
                      return Text(
                        '$value Rial',
                        style: const TextStyle(color: Colors.teal, fontSize: 16),
                      );
                    },
                  ),
                  const Text(
                    'خدمة واصل :',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 16,),
        // عنوان القسم
        Center(
          child: Text('الأرصدة', style: TextStyle(fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        SizedBox(height: 16),

        // بطاقات الأرصدة (مستدعاة بسلاسة من الويدجت الموحدة)

            // 1. الرصيد الأساسي
        Selector<YouCode, String>(
          selector: (context, provider) =>
          provider.userData['main_balance']?.toString() ?? '0',
          builder: (context, value, child) {
            return BalanceCard(
              title: 'الرصيد الأساسي',
              value: '$value ريال',
              icon: Icons.account_balance_wallet_outlined,
            );
          },
        ),

             // 2. رصيد الإنترنت
        Selector<YouCode, String>(
          selector: (context, provider) =>
          provider.userData['internet_mb']?.toString() ?? '0',
          builder: (context, value, child) {
            return BalanceCard(
              title: 'رصيد الانترنت',
              value: '$value ميجا',
              icon: Icons.language,
            );
          },
        ),

             // 3. رصيد الرسائل
        Selector<YouCode, String>(
          selector: (context, provider) =>
          provider.userData['sms_count']?.toString() ?? '0',
          builder: (context, value, child) {
            return BalanceCard(
              title: 'رصيد الرسائل',
              value: '$value رسالة',
              icon: Icons.sms_outlined,
            );
          },
        ),

             // 4. رصيد المكالمات
        Selector<YouCode, String>(
          selector: (context, provider) =>
          provider.userData['call_minutes']?.toString() ?? '0',
          builder: (context, value, child) {
            return BalanceCard(
              title: 'رصيد المكالمات',
              value: '$value دقيقة',
              icon: Icons.phone_in_talk_outlined,
            );
          },
        ),

             // 5. أرصدة أخرى
        Selector<YouCode, String>(
          selector: (context, provider) =>
          provider.userData['other_balance']?.toString() ?? '0',
          builder: (context, value, child) {
            return BalanceCard(
              title: 'أرصدة أخرى',
              value: '$value ريال',
              icon: Icons.payment_outlined,
            );
          },
        ),

              // بطاقات إضافية (ثابتة لا تحتاج Selector)
        BalanceCard(
          title: 'تفاصيل السداد',
          value: 'تفاصيل السداد',
          icon: Icons.receipt_long_outlined,
        ),
        BalanceCard(
          title: 'تفاصيل الاستخدام',
          value: 'تفاصيل الاستخدام',
          icon: Icons.bar_chart,
        ),
      ],
    );
  }
}

















// ==========================================
// 2. المكون الموحد لبطاقات الأرصدة
// ==========================================

