import 'package:flutter/material.dart';

class FamilyAndFriendsScreen extends StatefulWidget {
  const FamilyAndFriendsScreen({super.key});

  @override
  State<FamilyAndFriendsScreen> createState() => _FamilyAndFriendsScreenState();
}

class _FamilyAndFriendsScreenState extends State<FamilyAndFriendsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      drawer: const Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black, size: 28),
        title: const Text(
          'خدمة الأهل و الاصدقاء',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black, size: 28),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: Colors.black,
            height: 1.0,
          ),
        ),
      ),
      body: Form(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          child: Column(
            children: [
              // النص التعريفي بالخدمة
              const Text(
                'خدمة الأهل و الاصدقاء لجميع المشتركين والتي تمكنك من إختيار ثلاثة أرقام ضمن الشبكة و اتصل بهم بريال للدقيقة الواحدة طوال اليوم لإضافة اي رقم اضغط على إضافة رقم إضافة الرقم مجانا عند كل رقم و لتعديل أو إلغاء اي رقم إضغط على الرقم و اتبع التعليمات',
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  height: 1.8,
                ),
              ),

              const SizedBox(height: 50),

              // زر الاشتراك (FilledButton)
              Padding(
                padding: const EdgeInsets.only(left: 25),
                child: SizedBox(
                  width: double.infinity,
                  height: 65,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF13687D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35),
                      ),
                    ),
                    onPressed: () {
                      // كود الاشتراك المجاني
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 30,
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 30),
                          child: Text(
                            'اشترك مجانا',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
