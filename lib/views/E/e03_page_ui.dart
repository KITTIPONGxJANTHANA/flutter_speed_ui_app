import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class E03PageUI extends StatefulWidget {
  const E03PageUI({super.key});

  @override
  State<E03PageUI> createState() => _E03PageUIState();
}

class _E03PageUIState extends State<E03PageUI> {
  bool _isObscure = true; // ตัวแปรสำหรับซ่อน/แสดงรหัสผ่าน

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
                ClipPath(
                  clipper: BottomCurveClipper(),
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height *
                        0.25, // ลดความสูงลงหน่อยสำหรับหน้า Register
                    decoration: const BoxDecoration(
                      color: Colors.orangeAccent,
                    ),
                    child: Image.asset(
                      'assets/images/e02_03_04_06.jpg', // 👈 ใช้รูปส้มรูปเดิม
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // ปุ่มย้อนกลับ
                Positioned(
                  top: 50,
                  left: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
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

                  // 2.1 หัวข้อ
                  const Text(
                    'Register',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Create your new account',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 2.2 ช่องกรอกข้อมูล
                  _buildTextField(hintText: 'Name'),
                  const SizedBox(height: 15),
                  _buildTextField(
                      hintText: 'E-mail',
                      keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 15),
                  _buildTextField(
                      hintText: 'Phone', keyboardType: TextInputType.phone),
                  const SizedBox(height: 15),

                  // ช่อง Password (มีปุ่มตา)
                  TextField(
                    obscureText: _isObscure,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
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

                  const SizedBox(height: 20),

                  // 2.3 Terms & Conditions
                  const Text.rich(
                    TextSpan(
                      text: 'By signing up you agree to our ',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                      children: [
                        TextSpan(
                          text: 'Terms & Conditions\n',
                          style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: 'and ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  // 2.4 ปุ่ม Sign Up
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        // 🟡 ใส่โค้ดสมัครสมาชิกตรงนี้
                        print('Sign Up Pressed');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFA726), // สีส้ม
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 2.5 เส้น OR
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

                  const SizedBox(height: 20),

                  // 2.6 ปุ่ม Social Media
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialButton(
                          icon: FontAwesomeIcons.google, color: Colors.red),
                      const SizedBox(width: 20),
                      _buildSocialButton(
                          icon: FontAwesomeIcons.facebookF, color: Colors.blue),
                      const SizedBox(width: 20),
                      _buildSocialButton(
                          icon: FontAwesomeIcons.apple, color: Colors.black),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // 2.7 Already have an Account? Log In
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an Account? ",
                          style: TextStyle(color: Colors.grey)),
                      GestureDetector(
                        onTap: () {
                          // กลับไปหน้า Login
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Log In",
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

  // Helper สร้าง TextField ปกติ
  Widget _buildTextField(
      {required String hintText, TextInputType? keyboardType}) {
    return TextField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400]),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.orange),
        ),
      ),
    );
  }

  // Helper สร้างปุ่ม Social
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

// Clipper ตัวเดิมสำหรับทำขอบโค้ง
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 50,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
