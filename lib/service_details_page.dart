import 'package:flutter/material.dart';
import 'final_service_page.dart'; // الصفحة النهائية بعد اختيار الخدمة الفرعية

class ServiceDetailsPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> subServices; // 👈 إضافة قائمة الخدمات الفرعية

  ServiceDetailsPage({
    required this.title,
    required this.icon,
    required this.subServices,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title,style: TextStyle(color: Colors.white,),
        ),
        backgroundColor: Color(0xff5e4f85),
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Icon(icon, size: 120, color: Color(0xff5e4f85)),
            SizedBox(height: 20),

            Text(
              "اختر نوع الخدمة:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: subServices.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(
                        subServices[index],
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.blueGrey.shade800,
                        ),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios),
                      // onTap: () {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => FinalServicePage(
                      //         mainService: title,
                      //         selectedService: subServices[index],
                      //       ),
                      //     ),
                      //   );
                      // },
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FinalServicePage(
                              title: subServices[index],
                              description: "خدمة ${subServices[index]} تقدم لك جودة عالية واحترافية في العمل، مع تنفيذ سريع ودقة في التفاصيل.",
                              price: 29.99 + index * 10,  // فقط مثال، تقدر تغير الأسعار
                              icon: icon,
                            ),
                          ),
                        );
                      },

                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
