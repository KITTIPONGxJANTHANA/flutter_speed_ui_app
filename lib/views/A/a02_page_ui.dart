import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
 

class A02PageUI extends StatefulWidget {
  const A02PageUI({super.key});

  @override
  State<A02PageUI> createState() => _A02PageUIState();
}

class _A02PageUIState extends State<A02PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Center(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      '9:41',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Spacer(),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.network_cell_outlined,
                        size: 20,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.wifi_rounded,
                        size: 20,
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.battery_alert_outlined,
                        size: 20,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Column(
                  // ถ้า Parent เป็น Column ให้เติมบรรทัดนี้เพื่อให้กล่องข้อความอยู่กลางจอ
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Welcome Back',
                      textAlign: TextAlign.center, // <--- 1. จัดกึ่งกลางหัวข้อ
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 35,
                        color: Colors.black87, // (แถม) ใส่สีให้เข้มขึ้นนิดนึง
                      ),
                    ),

                    SizedBox(height: 10), // เว้นระยะห่างนิดหน่อย

                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Diam maecenas mi non sed ut odio. Non, justo, sed facilisi et.',
                      textAlign:
                          TextAlign.center, // <--- 2. จัดกึ่งกลางเนื้อหาที่ยาวๆ
                      style: TextStyle(
                        // fontWeight: FontWeight.bold, // <--- ❌ ลบอันนี้ออก เพื่อให้ตัวหนังสือไม่หนา เหมือนในรูป
                        fontSize: 16,
                        color: const Color.fromARGB(255, 58, 55, 55), // (แถม) เปลี่ยนสีเป็นเทาเพื่อให้ดู soft ลงเหมือนแบบ
                        height: 1.5, // (แถม) เพิ่มระยะห่างบรรทัดให้อ่านง่าย
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    filled: true, // <--- 1. ต้องเปิดตัวนี้ก่อน ถึงจะเห็นสี
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide
                          .none, // <--- (แถม) ลบเส้นขอบดำออก ให้ดูเนียนเหมือนในรูป
                    ),

                    hintText: 'Username , Email & Phone Number',
                    hintStyle: TextStyle(
                      // แก้จาก helperStyle เป็น hintStyle เพื่อเปลี่ยนสีข้อความ hint
                      color: Colors.grey,
                    ),
                    contentPadding: EdgeInsets.all(25),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    filled: true, // <--- 1. ต้องเปิดตัวนี้ก่อน ถึงจะเห็นสี
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                      // <--- (แถม) ลบเส้นขอบดำออก ให้ดูเนียนเหมือนในรูป
                    ),

                    hintText: 'Password',
                    hintStyle: TextStyle(
                      // แก้จาก helperStyle เป็น hintStyle เพื่อเปลี่ยนสีข้อความ hint
                      color: Colors.grey,
                    ),
                    contentPadding: EdgeInsets.all(25),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Forgot Password ?',
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                    'SIGN IN',
                  ),
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: Color(0xFFE89AEE),
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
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
                                  0xFFFA8AF5), // ไล่มาเป็นสีชมพู (ขวา - ชิดตัวหนังสือ)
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
                        'Or Sign up With',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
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
                                  0xFFFA8AF5), // เริ่มจากสีชมพู (ซ้าย - ชิดตัวหนังสือ)
                              Colors.white, // ไล่ไปเป็นสีขาว/ใส (ขวาสุด)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                // --- ส่วนปุ่ม Social Media (วงกลม 3 อัน) ---              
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
                

                const SizedBox(
                    height:
                        20), // เว้นระยะห่างก่อนถึงบรรทัด 'Already have an Account?'
              ],
            ),
          ),
        ),
      ),
    );
  }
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
