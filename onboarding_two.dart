import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Onboarding App',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const OnboardingTwo(), 
    );
  }
}

class OnboardingTwo extends StatelessWidget {
  const OnboardingTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // زر "تخطى" باللون البرتقالي
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.topRight,
                child: Text(
                  'تخطى',
                  style: TextStyle(
                    color: Color(0xFFE67E22), 
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const Spacer(),

// دي الصوره الأوف لاين 

/*
child: Image.asset(
  'assets/images/teacher_hero1.png', 
  fit: BoxFit.contain,
*/






            // صورة المدرس والطلاب 
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Image.network(
                'https://center-masr.vercel.app/_next/image?url=%2F_next%2Fstatic%2Fmedia%2FcenterHeroSection.6429eae6.png&w=1920&q=75',
                height: 300, 
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.group, size: 100, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 40),











            // العنوان
            const Text(
              'احجز سنترك',
              style: TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.w900, 
                color: Color(0xFF2D4759),
              ),
            ),
            
            // الوصف
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              child: Text(
                'نحن نقدم لك مجموعة من أفضل السناتر الموجودة ونحدد لك السناتر الموجودة بجانبك يمكنك الحجز بسهولة من خلال المنصة',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14, 
                  color: Colors.grey, 
                  height: 1.6,
                ),
              ),
            ),

            const Spacer(flex: 2),

            // زر التالي
            Padding(
              padding: const EdgeInsets.only(right: 20, bottom: 40),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  width: 130,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFF346883),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'التالي',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 22),
                    ],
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