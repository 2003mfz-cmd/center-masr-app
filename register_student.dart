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
      title: 'Student Registration', 
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const RegisterStudentScreen(), 
    );
  }
}

class RegisterStudentScreen extends StatelessWidget {
  const RegisterStudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView( // عشان الصفحة تسكرول لو الخانات كتير
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: 30),
                
                // 1. الشعار 
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'سنتر مصر',
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2D4759)),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.school_outlined, size: 35, color: Color(0xFF2D4759)),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // 2. نص ترحيبي
                const Text('...مرحباً بك', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),

                // 3. الخانات 
                _buildTextField(label: 'الاسم الأول'),
                const SizedBox(height: 15),
                _buildTextField(label: 'الاسم الأخير'),
                const SizedBox(height: 15),
                
                // خانة المرحلة التعليمية (اختيار)
                const Text('المرحلة التعليمية', style: TextStyle(color: Colors.grey)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: DropdownButton<String>(
                    isExpanded: true,
                    underline: const SizedBox(),
                    hint: const Text('اختر', textAlign: TextAlign.right),
                    items: const [], // هنا هتضيف المراحل لاحقاً
                    onChanged: (value) {},
                  ),
                ),

                const SizedBox(height: 15),
                _buildTextField(label: 'البريد الإلكتروني', hint: 'example@email.com'),
                const SizedBox(height: 15),
                _buildTextField(label: 'كلمة السر', isPassword: true),

                const SizedBox(height: 30),

                // 4. زر إنشاء الحساب
                Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D4759),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'إنشاء حساب',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 5. رابط تسجيل الدخول
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('سجل الآن', style: TextStyle(color: Color(0xFF5191B0), fontWeight: FontWeight.bold)),
                    Text(' هل لديك حساب بالفعل؟ '),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget لتصميم خانة الكتابة بشكل موحد
  Widget _buildTextField({required String label, String? hint, bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        TextField(
          textAlign: TextAlign.right,
          obscureText: isPassword,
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