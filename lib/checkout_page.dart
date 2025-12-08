import 'package:flutter/material.dart';

class CheckoutPage extends StatefulWidget {
  final String serviceTitle;
  final double price;

  CheckoutPage({required this.serviceTitle, required this.price});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String paymentMethod = "كاش (عند الاستلام)";

  // دالة لإظهار التنبيه
  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إتمام الطلب",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Color(0xff5e4f85),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text("الخدمة: ${widget.serviceTitle}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("السعر: ${widget.price.toStringAsFixed(2)} \$",
                style: TextStyle(fontSize: 18, color: Colors.green)),
            SizedBox(height: 20),

            // حقل الاسم
            TextField(
              controller: nameController,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                labelText: "الاسم الكامل",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // حقل الهاتف
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "رقم الهاتف",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // حقل الملاحظات
            TextField(
              controller: notesController,
              maxLines: 3,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                labelText: "ملاحظات إضافية",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // طريقة الدفع
            Text("طريقة الدفع:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ListTile(
              title: Text("كاش (عند الاستلام)"),
              leading: Radio(
                value: "كاش (عند الاستلام)",
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() {
                    paymentMethod = value.toString();
                  });
                },
              ),
            ),
            ListTile(
              title: Text("تحويل بنكي"),
              leading: Radio(
                value: "تحويل بنكي",
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() {
                    paymentMethod = value.toString();
                  });
                },
              ),
            ),
            SizedBox(height: 30),

            // زر إرسال الطلب مع التحقق
            ElevatedButton(
              onPressed: () {
                String name = nameController.text.trim();
                String phone = phoneController.text.trim();

                // التحقق من الاسم (العربية والإنجليزية فقط)
                final nameValid = RegExp(r'^[\u0621-\u064A a-zA-Z]+$');
                if (!nameValid.hasMatch(name) || name.isEmpty) {
                  showError("الرجاء إدخال اسم يحتوي على حروف عربية أو إنجليزية فقط");
                  return;
                }

                // التحقق من الهاتف (أرقام فقط)
                final phoneValid = RegExp(r'^[0-9]+$');
                if (!phoneValid.hasMatch(phone) || phone.isEmpty) {
                  showError("الرجاء إدخال رقم هاتف صحيح");
                  return;
                }

                // إذا كل شيء صحيح
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("تم إرسال الطلب بنجاح!")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff5e4f85),
                padding: EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text("إرسال الطلب", style: TextStyle(fontSize: 20,color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
