import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/E/e03_page_ui.dart';
import 'package:flutter_awesome_app/views/E/e04_page_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // 📦 อย่าลืมลง package นี้

class E02PageUI extends StatefulWidget {
  const E02PageUI({super.key});

  @override
  State<E02PageUI> createState() => _E02PageUIState();
}

class _E02PageUIState extends State<E02PageUI> {
  bool _isObscure = true; // ตัวแปรสำหรับเปิด/ปิดรหัสผ่าน

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- 1. ส่วนหัวรูปภาพโค้งๆ ---
            Stack(
              children: [
                // 1.1 รูปภาพพื้นหลังพร้อม Curve
                ClipPath(
                  clipper:
                      BottomCurveClipper(), // เรียกใช้ตัวตัดขอบโค้ง (อยู่ด้านล่างสุดของไฟล์)
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height *
                        0.35, // สูง 35% ของจอ
                    decoration: const BoxDecoration(
                      color: Colors.orangeAccent, // สีสำรอง
                    ),
                    child: Image.asset(
                      'assets/images/e02_03_04_06.jpg', // 👈 ใส่รูปส้มตรงนี้
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // 1.2 ปุ่มย้อนกลับ (วงกลมสีขาว)
                Positioned(
                  top: 50, // ระยะห่างจากด้านบน
                  left: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.8), // พื้นหลังขาวโปร่งแสง
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context); // กดย้อนกลับ
                      },
                      icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),

            // --- 2. ส่วนเนื้อหาฟอร์ม ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  // 2.1 ข้อความต้อนรับ
                  const Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Login to your account',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 2.2 ช่องกรอก Email
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Enter email or phone',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30), // ขอบมนมาก
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                            color: Colors.orange), // สีส้มตอนกด
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 2.3 ช่องกรอก Password
                  TextField(
                    obscureText: _isObscure,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.orange),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isObscure ? Icons.visibility_off : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _isObscure = !_isObscure;
                          });
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // 2.4 Forgot Password (กดไปหน้าอื่นได้)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const E04PageUI(), // ใส่ const เพิ่มประสิทธิภาพ
                          ),
                        );
                      },
                      child: const Text(
                        'Forgot Password ?',
                        style: TextStyle(
                          color: Colors.orange, // สีส้มตามแบบ
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // 2.5 ปุ่ม Log In
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFA726), // สีส้ม
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        'Log In',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 2.6 เส้น OR
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // --- 1. เส้นฝั่งซ้าย (ไล่สีจากจาง -> เข้ม) ---
                    Expanded(
                      child: Container(
                        height: 2, // ความหนาของเส้น
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white, // เริ่มจากใส/ขาว (ซ้ายสุด)
                              Color(
                                  0xFFF79515), // ไล่มาเป็นสีส้ม (ขวา - ชิดตัวหนังสือ)
                            ],
                          ),
                        ),
                      ),
                    ),

                    // --- 2. ข้อความตรงกลาง ---
                    const Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10), // เว้นระยะห่างซ้ายขวา
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),

                    // --- 3. เส้นฝั่งขวา (ไล่สีจากเข้ม -> จาง) ---
                    Expanded(
                      child: Container(
                        height: 2, // ความหนาของเส้น
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(
                                  0xFFF79515), // เริ่มจากสีชมพู (ซ้าย - ชิดตัวหนังสือ)
                              Colors.white, // ไล่ไปเป็นสีขาว/ใส (ขวาสุด)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                  const SizedBox(height: 30),

                  // 2.8 Create Account
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an Account? ",
                          style: TextStyle(color: Colors.grey)),
                      GestureDetector(
                        onTap: () {
                          // ใส่โค้ดไปหน้า Register ตรงนี้
                        },
                        child: const Text(
                          "Create Account",
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันสร้างปุ่ม Social แบบวงกลม (Helper Widget)
  Widget _buildSocialButton({required IconData icon, required Color color}) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: FaIcon(icon, color: color, size: 24),
      ),
    );
  }
}

// --- 3. ส่วนตัดขอบโค้งด้านล่าง (Clipper) ---
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 50); // ลากเส้นลงมา เกือบสุด (เว้นไว้ 50)

    // วาดเส้นโค้ง
    path.quadraticBezierTo(
      size.width / 2, size.height, // จุดควบคุม (กลางล่างสุด)
      size.width, size.height - 50, // จุดปลาย (ขวาสูงเท่าซ้าย)
    );

    path.lineTo(size.width, 0); // ลากขึ้นไปขวาบน
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
