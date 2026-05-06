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
      title: 'Teacher Specialization',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TeacherSpecializationScreen(),
    );
  }
}

class TeacherSpecializationScreen extends StatelessWidget {
  const TeacherSpecializationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black), // سهم الرجوع اللي في الصورة
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // 1. الشعار
              Center(
                child: Column(
                  children: [
                    const Text(
                      'سنتر مصر',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2D4759)),
                    ),
                    Container(height: 2, width: 80, color: const Color(0xFF2D4759)), // الخط اللي تحت الكلمة في الصورة
                  ],
                ),
              ),

              const SizedBox(height: 60),

              const Text('...مرحباً بك', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),

              // 2. الخانات المطلوبة للمدرس
              _buildSpecialField(label: 'مادة التخصص'),
              const SizedBox(height: 30),
              _buildSpecialField(label: 'النظام الدراسي'),

              const SizedBox(height: 40),

              // 3. زر إنشاء حساب
              Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  color: const Color(0xFF2D4759),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    'انشاء حساب',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 4. الرابط السفلي
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'سجل الآن',
                      style: TextStyle(color: Color(0xFF5191B0), fontWeight: FontWeight.bold),
                    ),
                    Text(' هل لديك حساب بالفعل ؟ '),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // تصميم الخانة المميز اللي عليه Label في نص الخط
  Widget _buildSpecialField({required String label}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade400),
          ),
          child: const TextField(
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 15),
            ),
          ),
        ),
        // النص اللي فوق الخط (Label)
        Positioned( 
          top: -12,
          right: 20,
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }
}