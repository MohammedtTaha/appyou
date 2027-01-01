
import 'package:appyou/familyAndFriendsScreen.dart';
import 'package:appyou/services_screen%20_and_network.dart';

import 'package:flutter/material.dart';
import 'formlanguge.dart';
import 'home.dart';
import 'services_sceen.dart';
import 'transfer_screen.dart';
import 'help_screen.dart';
import 'profile_screen.dart';
class MainContainerScreen extends StatefulWidget {
  @override
  _MainContainerScreenState createState() => _MainContainerScreenState();
}

class _MainContainerScreenState extends State<MainContainerScreen> {
  int currentIndex = 3;

  // هنا نقوم بوضع الصفحات المستقلة جاهزة ومربوطة بالأزرار مرة واحدة فقط!
  final List<Widget> pages = [
    HelpScreen(),          // صفحة المساعدة (ملف منفصل)
    TransferScreen(),      // صفحة تحويل الرصيد (ملف منفصل)
    ServicesScreen(),      // صفحة الباقات والخدمات (ملف منفصل)
    HomeScreen(),          // الصفحة الرئيسية (ملف منفصل)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child:  Column(
            children: [
        // --- الشريط العلوي (الرأس) ---
              SizedBox(height: 30,),
        Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // زر العودة X (يرجع للشاشة الرئيسية)
            IconButton(
              icon: Icon(Icons.close, size: 28, color: Colors.black),
              onPressed: () {
                Navigator.pop(context); // إغلاق الشاشة والرجوع
              },
            ),

            // عنوان الصفحة
             Text('القائمة', style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            // شعار YOU العلوي
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'YOU',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),

        // خط فاصل أسفل الهيدر
         Divider(height: 1, thickness: 1, color: Colors.black),



        // --- قائمة العناصر (داخل Column واحد) ---
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // 1. القائمة الرئيسية
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'القائمة الرئيسية',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.home_outlined, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 2. ملفي الشخصي
                InkWell(
                  onTap: () {
                     Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(),));

                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('ملفي الشخصي',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.person_outline, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 3. تغيير اللغة
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (f)=>Formlanguge()));
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'تغيير اللغة',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.translate, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 4. تفاصيل الاشتراكات
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (F)=>FamilyAndFriendsScreen()));
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'تفاصيل الاشتراكات',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.link, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 5. خدمة الأهل والأصدقاء
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (a)=>FamilyAndFriendsScreen()));
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'خدمة الأهل والأصدقاء',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.people_outline, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 6. خدمة إتصل بي
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>CallMeScreen()));
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'خدمة إتصل بي',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.phone_callback_outlined, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 7. خدمة ثمار
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'خدمة ثمار',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.account_balance_wallet_outlined, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 8. خروج
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'خروج',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.logout, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),

                // 9. شارك التطبيق
                InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('شارك التطبيق',
                          style: TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 16),
                        Icon(Icons.share_outlined, size: 26, color: Colors.black87),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
     ],
    ),
    ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: AppBar(
        
          backgroundColor: Colors.white,
          elevation: 0,
        
          // أيقونة القائمة الجانبية في أقصى اليمين (حسب اتجاه RTL)
          // leading: IconButton(
          //   icon: Icon(Icons.menu, color: Colors.black),
          //   onPressed: () {
          //     // إجراء فتح القائمة الجانبية (Drawer)
          //   },
          // ),
          // عنوان الصفحة المتغير في المنتصف
          // title: Text(
          //   _getScreenTitle(_currentIndex), // دالة تجلب اسم الصفحة بناءً على رقم التبويب الحالي
          //   style: TextStyle(
          //     color: Colors.black,
          //     fontWeight: FontWeight.bold,
          //     fontSize: 18,
          //   ),
          // ),
          //centerTitle: true,




          // شعار الشركة "YOU" داخل إطار في أقصى اليسار
          actions: [
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Container(
                
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text('YOU', style: TextStyle(fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),

          ],
          bottom: PreferredSize(
              preferredSize:Size.fromHeight(1.0),
              child: Container(
                color: Colors.black,
                height: 1.0,
              )
          ),
        ),
      ),

      body:pages[currentIndex] ,
      // التبديل التلقائي لمحتوى الـ body بناءً على الضغطة
      bottomNavigationBar: SizedBox(
        height: 100,
        child: BottomNavigationBar(
          currentIndex: currentIndex, // المتغير المسؤول عن تحديد الصفحة النشطة حالياً
          selectedItemColor: Color(0xFFD4AF37), // اللون الذهبي/الأصفر للعنصر المحدد
          unselectedItemColor: Colors.grey, // لون العناصر غير المحددة
          type: BottomNavigationBarType.fixed, // ضروري لضمان ظهور جميع العناصر بشكل ثابت ومتجاور
          backgroundColor: Colors.white,
          onTap: (index) {
            // تحديث رقم التبويب عند الضغط عليه لتغيير الـ Body
            setState(() {
              currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.help_outline),
              label: 'المساعدة',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_horiz),
              label: 'تحويل الرصيد',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.touch_app_outlined),
              label: 'الباقات والخدمات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'القائمة الرئيسية',
            ),
          ],
        ),
      ),

    );
  }
}