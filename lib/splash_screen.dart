import 'package:flutter/material.dart';
import 'dart:async';

class SplashAnimated extends StatefulWidget {
  @override
  _SplashAnimatedState createState() => _SplashAnimatedState();
}

class _SplashAnimatedState extends State<SplashAnimated>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late Animation<double> _logoScale;
  late Animation<Offset> _logoSlide;
  late Animation<double> _textReveal; // للتحكم بعرض النص التدريجي

  @override
  void initState() {
    super.initState();

    // نبض الشعار
    _pulseController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2300),
    );

    _logoScale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 2.0, end: 0.65), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 0.65, end: 0.65), weight: 50),
    ]).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    _pulseController.forward();

    // السحب الأفقي للشعار والنص
    _slideController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    );

    _logoSlide = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(0.45, 0), // الشعار يمين
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    _textReveal = Tween<double>(
      begin: 0.0,
      end: 1.80,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    // عند انتهاء نبض الشعار يبدأ السحب
    _pulseController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _slideController.forward();
      }
    });

    // الانتقال للصفحة الرئيسية بعد 4 ثواني
    Timer(Duration(milliseconds: 5500), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String text = "ADs Store"; // النص الذي تريد
    return Scaffold(
      backgroundColor: Color(0xFFCBD4FD),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // النص يظهر تدريجيًا أثناء السحب
            AnimatedBuilder(
              animation: _textReveal,
              builder: (context, child) {
                return ClipRect(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: _textReveal.value, // التحكم بعرض النص تدريجيًا
                    child: child,
                  ),
                );
              },
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(0, 0),
                  end: Offset(0, 0),
                ).animate(_slideController),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff624d8b),
                  ),
                ),
              ),
            ),

            // الشعار
            SlideTransition(
              position: _logoSlide,
              child: ScaleTransition(
                scale: _logoScale,
                child: Image.asset(
                  'images/logo.png',
                  width: 150,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




