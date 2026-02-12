import 'package:flutter/material.dart';

class E06PageUI extends StatefulWidget {
  const E06PageUI({super.key});

  @override
  State<E06PageUI> createState() => _E06PageUIState();
}

class _E06PageUIState extends State<E06PageUI> {
  // สร้าง Controller สำหรับเก็บค่า (เผื่อเอาไปใช้ต่อ)
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- 1. ส่วนหัวรูปภาพโค้งๆ (Reuse จากหน้าก่อนๆ) ---
            Stack(
              children: [
                ClipPath(
                  clipper: BottomCurveClipper(),
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.35, // สูง 35%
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
                crossAxisAlignment: CrossAxisAlignment.start, // จัดชิดซ้าย
                children: [
                  const SizedBox(height: 20),

                  // 2.1 หัวข้อ
                  const Text(
                    'Create New Password',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Enter new password',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 2.2 ช่องกรอก New Password
                  _buildPasswordField(
                    controller: _newPasswordController,
                    hintText: 'Enter New password',
                  ),

                  const SizedBox(height: 20),

                  // 2.3 ช่องกรอก Confirm Password
                  _buildPasswordField(
                    controller: _confirmPasswordController,
                    hintText: 'Confirm password',
                  ),

                  const SizedBox(height: 40),

                  // 2.4 ปุ่ม Submit
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        // 🟡 ใส่โค้ดบันทึกรหัสผ่านใหม่ตรงนี้
                        // แล้วเด้งกลับไปหน้า Login
                        // Navigator.pushAndRemoveUntil(...)
                        print('Submit New Password');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFA726), // สีส้ม
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        'Submit',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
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

  // ฟังก์ชันสร้างช่องกรอกรหัสผ่าน (มีขอบสีเหลือง/ส้ม)
  Widget _buildPasswordField({required TextEditingController controller, required String hintText}) {
    return TextField(
      controller: controller,
      obscureText: true, // ซ่อนรหัสผ่าน (ถ้าอยากได้ปุ่มลูกตาบอกได้นะครับ)
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        // ขอบปกติ (สีเหลือง/ส้ม ตามแบบ)
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFFCC80), width: 1.5), // สีส้มอ่อนๆ
        ),
        // ขอบตอนกด (สีส้มเข้ม)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.orange, width: 2.0),
        ),
        // ขอบตอน error
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFFFCC80)),
        ),
      ),
    );
  }
}

// --- ตัวตัดขอบโค้ง (ใช้ตัวเดิมได้เลย) ---
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
      size.width / 2, size.height,
      size.width, size.height - 50,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}