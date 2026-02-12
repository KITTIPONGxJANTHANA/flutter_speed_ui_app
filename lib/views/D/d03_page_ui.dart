import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class D03PageUI extends StatefulWidget {
  const D03PageUI({super.key});

  @override
  State<D03PageUI> createState() => _D03PageUIState();
}

class _D03PageUIState extends State<D03PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              // --- 1. Status Bar (ส่วนบนตามที่คุณขอ) ---
              const Row(
                children: [
                  Text(
                    '9:41',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.network_cell_outlined, size: 20),
                  SizedBox(width: 10),
                  Icon(Icons.wifi_rounded, size: 20),
                  SizedBox(width: 10),
                  Icon(Icons.battery_alert_outlined, size: 20),
                ],
              ),
              const SizedBox(height: 20),

              // --- 2. ปุ่มย้อนกลับ ---
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey.shade300,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context); // กดย้อนกลับไปหน้า Login
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 25,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- 3. ข้อความหัวข้อ ---
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Hello! Register to get\nstarted',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    height: 1.2, // ระยะห่างบรรทัด
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- 4. ช่องกรอกข้อมูล ---
              _buildTextField(hintText: 'Username'),
              const SizedBox(height: 15),
              _buildTextField(hintText: 'Email', keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 15),
              _buildTextField(hintText: 'Password', isPassword: true),
              const SizedBox(height: 15),
              _buildTextField(hintText: 'Confirm password', isPassword: true),

              const SizedBox(height: 30),

              // --- 5. ปุ่ม Register (ลิ้งค์ได้) ---
              ElevatedButton(
                onPressed: () {
                  // 👇 ใส่โค้ดสมัครสมาชิกตรงนี้ แล้วอาจจะเด้งไปหน้า Login หรือ Home
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                  print("กด Register");
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    55,
                  ),
                  backgroundColor: const Color(0xFF1E232C), // สีดำ/เทาเข้ม
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Register',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- 6. เส้นแบ่ง Or Register with ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.grey[300],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Or Register with',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: Colors.grey[300],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // --- 7. ปุ่ม Social Media (ทรงสี่เหลี่ยมขอบมน) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // จัดให้กระจายเต็มความกว้าง
                children: [
                  _buildSocialButton(
                      icon: FontAwesomeIcons.facebookF, color: const Color(0xFF1877F2)),
                  _buildSocialButton(
                      icon: FontAwesomeIcons.google, color: Colors.red), // Google สีแดงตามรูป
                  _buildSocialButton(
                      icon: FontAwesomeIcons.apple, color: Colors.black),
                ],
              ),

              const SizedBox(height: 40),

              // --- 8. ลิงก์ Already have an account? Login Now ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(
                      color: Color(0xFF1E232C),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context); // กลับไปหน้า Login
                    },
                    child: const Text(
                      "Login Now",
                      style: TextStyle(
                        color: Color(0xFF35C2C1), // สีเขียวมิ้นท์
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Helper สร้าง TextField
  Widget _buildTextField({
    required String hintText, 
    bool isPassword = false, 
    TextInputType keyboardType = TextInputType.text
  }) {
    return TextField(
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF7F8F9), // สีเทาอ่อนมาก
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.grey, width: 1),
        ),
      ),
    );
  }

  // Helper สร้างปุ่ม Social แบบสี่เหลี่ยมขอบมน (ตามรูป)
  Widget _buildSocialButton({required IconData icon, required Color color}) {
    return Container(
      width: 100, // กำหนดความกว้างให้เท่าๆ กัน
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE8ECF4)), // เส้นขอบสีเทาจางๆ
      ),
      child: Center(
        child: FaIcon(icon, color: color, size: 26),
      ),
    );
  }
}