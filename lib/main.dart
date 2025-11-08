import 'package:flutter/material.dart';

void main() {
  runApp(MyWarmCV());
}

class MyWarmCV extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xFFBC7946); // برتقالي دافئ
    const backgroundColor = Color(0xFF121212); // خلفية داكنة
    const cardColor = Color(0xFF1E1E1E); // خلفية الكروت
    const textColor = Color(0xFFE0E0E0); // نصوص بيضاء فاتحة
    const accentText = Color(0xFFBEBCA5); // بيج فاتح

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: mainColor,
          title: const Text(
            'السيرة الذاتية',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // الصورة الشخصية
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: mainColor.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 55,
                  backgroundImage: AssetImage('assets/images/mo.jpg'),
                ),
              ),
              const SizedBox(height: 15),

              // الاسم والمسمى
              const Text(
                'محمد صبري بامليص',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Flutter Developer',
                style: TextStyle(
                  fontSize: 18,
                  color: accentText,
                ),
              ),

              const SizedBox(height: 25),
              Divider(color: mainColor, thickness: 1),

              const SizedBox(height: 15),
              infoRow(Icons.email_outlined, 'mohammed@gmail.com', mainColor, textColor),
              const SizedBox(height: 8),
              infoRow(Icons.phone_android, '772622301', mainColor, textColor),

              const SizedBox(height: 25),
              sectionTitle(Icons.star, 'المهارات', mainColor, textColor),
              const SizedBox(height: 10),
              skillItem(Icons.code, 'تطوير تطبيقات Flutter & Dart', mainColor, cardColor, textColor),
              skillItem(Icons.design_services, 'تصميم واجهات المستخدم (UI/UX)', mainColor, cardColor, textColor),
              skillItem(Icons.cloud, 'ربط التطبيقات مع Firebase', mainColor, cardColor, textColor),

              const SizedBox(height: 25),
              sectionTitle(Icons.school, 'المؤهلات العلمية', mainColor, textColor),
              const SizedBox(height: 10),
              skillItem(Icons.workspace_premium, 'بكالوريوس تقنية معلومات - جامعة سيئون', mainColor, cardColor, textColor),
              skillItem(Icons.book, 'شهادة Flutter Development', mainColor, cardColor, textColor),

              const SizedBox(height: 25),
              sectionTitle(Icons.work_outline, 'المؤهلات العملية', mainColor, textColor),
              const SizedBox(height: 10),
              skillItem(Icons.business_center, 'تدريب في شركة تقنية', mainColor, cardColor, textColor),
              skillItem(Icons.phone_android, 'تطوير تطبيقات موبايل شخصية', mainColor, cardColor, textColor),

              const SizedBox(height: 30),
              const Text(
                'إعداد: محمد صبري بامليص',
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget sectionTitle(IconData icon, String title, Color color, Color textColor) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }

  static Widget skillItem(IconData icon, String text, Color color, Color cardColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 16, color: textColor),
            ),
          ),
        ],
      ),
    );
  }

  static Widget infoRow(IconData icon, String text, Color color, Color textColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(fontSize: 16, color: textColor),
        ),
      ],
    );
  }
}
