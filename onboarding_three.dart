import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: OnboardingThree(),
    );
  }
}

class OnboardingThree extends StatelessWidget {
  const OnboardingThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 1. الجزء العلوي (اللغة)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Align(
                alignment: Alignment.centerLeft, // اللغة على الشمال حسب الصورة
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.language, color: Colors.grey, size: 22),
                    SizedBox(width: 8),
                    Text(
                      'English',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // 2.   مكان الصورة
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Image.asset(
                'assets/images/path117.png', 
                height: 320,
                fit: BoxFit.contain,
              
                // عشان لو الصورة مش موجودة  الكود ميعلقش
              /*
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 100, color: Colors.grey),
              ),
              */
            ),

            const SizedBox(height: 30),

            // 3. النصوص (العنوان والوصف)
            const Text(
              'ابدأ رحلتك التعليمية',
              style: TextStyle(
                fontSize: 26, 
                fontWeight: FontWeight.w900, 
                color: Color(0xFF2D4759),
                fontFamily: 'Cairo', //   الخطوط   
          
              ),
            ),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              child: Text(
                'سنتر مصر منصة تجمع السناتر والمدرسين والطلاب في مكان واحد',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15, 
                  color: Colors.grey, 
                  height: 1.6,
                ),
              ),
            ),

            const Spacer(flex: 2),

            // 4. منطقة الأزرار السفلية
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Row(
                children: [
                  // زر تسجيل الدخول 
                  Expanded(
                    child: Container(
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8DA8B9), 
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            color: Color(0xFF2D4759), 
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  // زر إنشاء حساب جديد 
                  Expanded(
                    child: Container(
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFF346883),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          'إنشاء حساب جديد',
                          style: TextStyle(
                            color: Colors.white, 
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}