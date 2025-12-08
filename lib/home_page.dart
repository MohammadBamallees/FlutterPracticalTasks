import 'package:flutter/material.dart';
import 'package:ads_store/service_details_page.dart';

class HomePage extends StatelessWidget {
  final List<String> titles = [
    "تصميم لوجو",
    "مونتاج فيديو",
    "تصميم بوسترات",
    "كروت شخصية",
    "خدمات الطباعة",
    "إدارة سوشيال ميديا",
  ];

  final List<IconData> icons = [
    Icons.brush,
    Icons.video_camera_back,
    Icons.image,
    Icons.badge,
    Icons.print,
    Icons.campaign,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "متجر الدعاية والإعلان",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff5e4f85),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      // إضافة القائمة الجانبية Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xff5e4f85),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.store, size: 40, color: Color(0xff5e4f85)),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "متجر الدعاية والإعلان",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "أفضل الخدمات التسويقية",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("الصفحة الرئيسية"),
              onTap: () {
                Navigator.pop(context); // تغلق القائمة
              },
            ),
            ListTile(
              leading: Icon(Icons.info),
              title: Text("من نحن"),
              onTap: () {
                Navigator.pop(context);
                // هنا يمكن إضافة صفحة من نحن
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text("تواصل معنا"),
              onTap: () {
                Navigator.pop(context);
                // هنا يمكن إضافة صفحة التواصل
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text("خروج"),
              onTap: () {
                Navigator.pop(context);
                // هنا يمكن إضافة إغلاق التطبيق
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: titles.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // تحديد الخدمات الفرعية لكل خدمة
                List<String> sub;
                if (titles[index] == "تصميم لوجو") {
                  sub = [
                    "لوجو احترافي",
                    "لوجو نصي",
                    "لوجو ثلاثي أبعاد",
                    "لوجو سريع (Express)"
                  ];
                } else if (titles[index] == "مونتاج فيديو") {
                  sub = [
                    "مونتاج إعلاني",
                    "مونتاج سوشيال ميديا",
                    "مونتاج حفلات",
                    "مونتاج تعليمي"
                  ];
                } else if (titles[index] == "تصميم بوسترات") {
                  sub = ["بوستر تجاري", "بوستر مناسبات", "بوستر متجر", "بوستر عروض"];
                } else if (titles[index] == "كروت شخصية") {
                  sub = ["كرت شخصي عادي", "كرت شخصي فاخر", "كرت شخصي بملمس"];
                } else if (titles[index] == "خدمات الطباعة") {
                  sub = ["طباعة بنر", "طباعة استيكر", "طباعة فلكس", "طباعة كروت"];
                } else if (titles[index] == "إدارة سوشيال ميديا") {
                  sub = ["خطة محتوى", "تصميم منشورات", "إدارة إعلانات"];
                } else {
                  sub = ["خدمة غير معروفة"];
                }

                // الانتقال لصفحة التفاصيل
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServiceDetailsPage(
                      title: titles[index],
                      icon: icons[index],
                      subServices: sub,
                    ),
                  ),
                );
              },

              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffcbd4fd),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icons[index],
                      size: 50,
                      color: Color(0xff624d8b),
                    ),
                    SizedBox(height: 10),
                    Text(
                      titles[index],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff624d8b),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
