import 'package:flutter/material.dart';





void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      title: 'سنتر مصر',
      theme: ThemeData(
        primarySwatch: Colors.blue,
       
      ),
      home: const AccountTypeScreen(),
    );
  }
}

class AccountTypeScreen extends StatelessWidget {
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end, // عشان الكلام يبدأ من اليمين
            children: [
              const SizedBox(height: 50),

              // 1. الشعار (Logo)
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'سنتر مصر',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D4759),
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.school_outlined, size: 40, color: Color(0xFF2D4759)),
                  ],
                ),
              ),

              const SizedBox(height: 60),

              // 2. نصوص الترحيب
              const Text(
                'مرحباً بك..',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textDirection: TextDirection.rtl, 
              ),
              const SizedBox(height: 10),
              const Text(
                'اختر نوع حسابك...',
                style: TextStyle(fontSize: 18, color: Colors.grey),
                textDirection: TextDirection.rtl, 
              ),

              const SizedBox(height: 40),

              // 3. أزرار أنواع الحسابات
              _buildAccountButton(
                title: 'سجل كطالب',
                icon: Icons.person_outline,
                color: const Color(0xFF2D4759),
              ),
              const SizedBox(height: 20),
              _buildAccountButton(
                title: 'سجل كمدرس',
                icon: Icons.assignment_ind_outlined,
                color: const Color(0xFF3D6B81),
              ),
              const SizedBox(height: 20),
              _buildAccountButton(
                title: 'سجل كسنتر',
                icon: Icons.corporate_fare_outlined,
                color: const Color(0xFF5191B0),
              ),

              const Spacer(),

              // 4. رابط تسجيل الدخول
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
              
              


                  children: const [
                    Text(' هل لديك حساب بالفعل؟ ', textDirection: TextDirection.rtl),
                    Text(
                      'سجل الآن',
                      style: TextStyle(
                        color: Color(0xFF5191B0),
                        fontWeight: FontWeight.bold,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // "Widget" صغير عشان م نكررش الكود للأزرار
  Widget _buildAccountButton({required String title, required IconData icon, required Color color}) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
         



          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textDirection: TextDirection.rtl,
            ),
            Icon(icon, color: Colors.white),
          ],
        ),
      ),
    );
  }
}