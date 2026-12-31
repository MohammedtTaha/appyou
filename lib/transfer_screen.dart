import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'you_code.dart';

class TransferScreen extends StatelessWidget {
  TransferScreen({super.key});

  final TextEditingController receiverController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // النص التوضيحي (رقم الهاتف المرسل إليه)
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'رقم الهاتف المرسل إليه:',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // حقل إدخال الرقم مع أيقونة جهات الاتصال
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.contacts_outlined, size: 28, color: Colors.black54),
                  onPressed: () {
                    // فتح جهات الاتصال
                  },
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: receiverController,
                    keyboardType: TextInputType.phone,
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: '73x xxx xxx',
                      hintStyle: const TextStyle(color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: const BorderSide(color: Color(0xFF165B7A), width: 2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // زر التالي (يفتح نافذة إدخال المبلغ)
            SizedBox(
              width: 150,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF165B7A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  String receiver = receiverController.text.trim();

                  if (receiver.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('الرجاء إدخال رقم الهاتف المرسل إليه'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  bool isAmountEmpty = false; // متغير لتحديد هل الحقل فارغ أم لا

                  // فتح النافذة المنبثقة لإدخال المبلغ
                  showDialog(
                    context: context,
                    builder: (dialogContext) {
                      return AlertDialog(
                        title: const Text(
                          'تأكيد التحويل',
                          textAlign: TextAlign.right,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'التحويل إلى الرقم: $receiver',
                              textDirection: TextDirection.rtl,
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: amountController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                hintText: 'أدخل المبلغ (ريال)',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              amountController.clear();
                              Navigator.pop(dialogContext);
                            },
                            child: const Text('إلغاء', style: TextStyle(color: Colors.grey)),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF165B7A),
                            ),
                            onPressed: () async {
                              String amount = amountController.text.trim();
                              if (amount.isEmpty) return;

                              // إغلاق النافذة المنبثقة
                              Navigator.pop(dialogContext);

                              // تنفيذ التحويل عبر YouCode
                              String result = await context.read<YouCode>().transferBalance(
                                receiverPhone: receiver,
                                amount: amount,
                              );

                              if (result == "success") {
                                receiverController.clear();
                                amountController.clear();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('تم تحويل الرصيد بنجاح'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(result),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                            child: const Text('تحويل', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Row(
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
            const SizedBox(height: 40),

            // عنوان قسم التفاصيل السفلية
            const Center(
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
            const SizedBox(height: 30),

            // نص لا يوجد تاريخ
            const Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.only(right: 14.0),
                child: Text(
                  'لا يوجد تاريخ',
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
      ),
    );
  }
}