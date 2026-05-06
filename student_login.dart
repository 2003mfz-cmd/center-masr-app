import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}





class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Login App', 
      theme: ThemeData(
        primarySwatch: Colors.blue, 
       




      ),
      home: const StudentLoginScreen(), 
      debugShowCheckedModeBanner: false, 
    );
  }
}

class StudentLoginScreen extends StatelessWidget {
  const StudentLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end, // محاذاة لليمين (عربي)
              children: [
                const SizedBox(height: 50),
                
                // 1. لوجو المنصة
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

                const SizedBox(height: 70),

                // 2. ترحيب خاص بالطالب
                const Text(
                  'تسجيل دخول الطالب', 
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2D4759)),
                ),
                const SizedBox(height: 10),
                const Text(
                  'أهلاً بك مجدداً في رحلتك التعليمية',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

                const SizedBox(height: 40),

                // 3. خانات البيانات (البريد وكلمة السر)
                _buildTextField(
                  label: 'البريد الإلكتروني', 
                  hint: 'example@email.com',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  label: 'كلمة السر', 
                  isPassword: true,
                ),

                // 4. رابط استعادة كلمة السر
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    // هنا نبرمج استعادة كلمة السر لاحقاً
                  },
                  child: const Text(
                    'هل نسيت كلمة السر؟',
                    style: TextStyle(color: Colors.red, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 30),

                // 5. زر تسجيل الدخول
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D4759),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'تسجيل الدخول',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // 6. رابط لإنشاء حساب جديد
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'إنشاء حساب',
                        style: TextStyle(color: Color(0xFF5191B0), fontWeight: FontWeight.bold),
                      ),
                      Text(' لا تملك حساب طالب ؟ '),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget  لسهولة التعديل
  Widget _buildTextField({
    required String label, 
    String? hint, 
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          textAlign: TextAlign.right,
          obscureText: isPassword,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF9F9F9),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }
}




