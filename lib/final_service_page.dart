import 'package:flutter/material.dart';
import 'checkout_page.dart';

class FinalServicePage extends StatelessWidget {
  final String title;
  final String description;
  final double price;
  final IconData icon;

  FinalServicePage({
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title,style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff5e4f85),
        iconTheme: IconThemeData(color: Colors.white,)
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 120,
              color: Color(0xff5e4f85),
            ),
            SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xff624d8b),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Text(
              description,
              style: TextStyle(
                fontSize: 18,
                color: Colors.blueGrey.shade700,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            Text(
              "السعر:  ${price.toStringAsFixed(2)} \$",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade600,
              ),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // الانتقال إلى CheckoutPage
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CheckoutPage(
                      serviceTitle: title,
                      price: price,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff5e4f85),
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "انتقل للدفع",
                style: TextStyle(fontSize: 18,color: Colors.white),

              ),
            ),
          ],
        ),
      ),
    );
  }
}
