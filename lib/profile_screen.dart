import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'you_code.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      // دراور فاضي يفتح تلقائياً عند الضغط على زر القائمة
      drawer: const Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        // لون أيقونة القائمة (الدراور) بالأسود
        iconTheme: const IconThemeData(color: Colors.black, size: 28),
        title: const Text(
          'الملف الشخصي',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        // السهم في الطرف الأيمن للرجوع للواجهة الرئيسية
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black, size: 26),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
        // الخط الأسود الرفيع أسفل الهيدر
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.black, height: 1.0),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // العنوان
          const Center(
            child: Text(
              'التفاصيل الشخصية',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(height: 16),

          // الكونتينر الأول: البيانات الشخصية
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                // 1. رقم المشترك
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('رقم المشترك', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['phone_number']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // 2. اسم المشترك
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('اسم المشترك', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['full_name']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // 3. رمز الـ PUK
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('رمز ال', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['puk_code']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('PUK', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 25),

                // 4. رمز الـ PUK2
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('رمز ال', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['puk2_code']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('PUK2', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 25),

                // 5. المدينة
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('المدينة', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['city']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // 6. تاريخ تفعيل الحساب
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('تاريخ تفعيل الحساب', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['account_activation_date']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // 7. حالة التجوال
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('حالة التجوال', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Selector<YouCode, String>(
                      selector: (context, provider) =>
                      provider.userData['roaming_status']?.toString() ?? '',
                      builder: (context, value, child) {
                        return Text(value, style: const TextStyle(fontSize: 18));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // الكونتينر الثاني: إشعار نهاية المكالمة
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // زر ON
                Container(
                  width: 65,
                  height: 28,
                  color: Colors.grey.shade600,
                  child: Row(
                    children: [
                      const Expanded(child: SizedBox()),
                      Expanded(
                        child: Container(
                          color: Colors.amber,
                          alignment: Alignment.center,
                          child: const Text(
                            'ON',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // النص
                const Text(
                  'إشعار نهاية المكالمة',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}