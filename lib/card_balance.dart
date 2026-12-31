import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isTextValue; // للتمييز بين الأرقام والنصوص في الحجم واللون

  const BalanceCard({
    Key? key,
    required this.title,
    required this.value,
    required this.icon,
    this.isTextValue = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),

      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.0),
          onTap: () {
// حدث عند النقر على البطاقة
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
// القسم الأيمن: القيمة (أرقام أو نصوص)
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isTextValue ? 16 : 24,
                    fontWeight: FontWeight.bold,
                    color: isTextValue ? Colors.black87 : Color(0xFF165B7A), // أزرق للأرصدة، أسود للتفاصيل
                  ),
                ),

// القسم الأيسر: العنوان والأيقونة
                Row(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(icon, size: 28, color: Colors.black87),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




















// boxShadow: [
//   BoxShadow(
//     color: Colors.grey.withOpacity(0.08),
//     spreadRadius: 1,
//     blurRadius: 4,
//     offset: Offset(0, 2),
//   ),
// ],