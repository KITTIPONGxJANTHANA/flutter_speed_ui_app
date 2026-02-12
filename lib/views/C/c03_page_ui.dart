import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/C/c02_page_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class C03PageUI extends StatefulWidget {
  const C03PageUI({super.key});

  @override
  State<C03PageUI> createState() => _C03PageUIState();
}

class _C03PageUIState extends State<C03PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // --- ส่วนจำลอง Status Bar (ตามโค้ดเดิมของคุณ) ---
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

                const SizedBox(height: 10),

                // --- หัวข้อ Welcome Back ---
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    width: 40, // ปรับขนาดเผื่อขอบนิดหน่อย
                    height: 40,
                    decoration: BoxDecoration(
                      // 🟢 1. สร้างเส้นขอบสีเขียว
                      border: Border.all(
                        color: Colors.green, // สีขอบ
                        width: 3.0, // ความหนาของเส้น
                      ),
                      // 🟢 2. ทำให้ขอบมน (ถ้าอยากได้เหลี่ยมๆ ให้ลบบรรทัดนี้ออก)
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                          5.0), // เว้นระยะให้รูปไม่ชิดขอบเกินไป
                      child: Image.asset(
                        'assets/images/logo01C.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // --- เนื้อหา Lorem Ipsum ---
                const Text(
                  'Create your account',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Color.fromARGB(255, 58, 55, 55),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                // --- ช่องกรอก Username ---
                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Name',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    hintText: 'ex: jon smith',
                    hintStyle: const TextStyle(color: Colors.grey),
                    contentPadding: const EdgeInsets.all(15),
                  ),
                ),
                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    hintText: 'ex: jon.smith@email.com',
                    hintStyle: const TextStyle(color: Colors.grey),
                    contentPadding: const EdgeInsets.all(15),
                  ),
                ),

                const SizedBox(height: 10),

                // --- ช่องกรอก Password ---
                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true, // ซ่อนรหัสผ่าน
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    hintText: '**************',
                    hintStyle: const TextStyle(color: Colors.grey),
                    contentPadding: const EdgeInsets.all(15),
                  ),
                ),

                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Confirm password',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: true, // ซ่อนรหัสผ่าน
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                    hintText: '**************',
                    hintStyle: const TextStyle(color: Colors.grey),
                    contentPadding: const EdgeInsets.all(15),
                  ),
                ),

                const SizedBox(height: 15),

                // --- Forgot Password ---
                Row(
                  children: [
                    // --- 1. ตัว Checkbox (สร้างด้วย Container) ---
                    Container(
                      width: 15,
                      height: 15,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFF00B140), // สีขอบเขียว
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(3), // ขอบมนนิดนึง
                      ),
                      // ถ้าอยากให้มีเครื่องหมายถูก ให้ใส่ Icon ข้างในนี้
                      // child: const Icon(Icons.check, size: 18, color: Color(0xFF00B140)),
                    ),

                    const SizedBox(width: 10), // เว้นระยะห่าง

                    // --- 2. ข้อความ "I understood..." (ใช้ Text.rich เพื่อผสมสี) ---
                    const Expanded(
                      // ใช้ Expanded กันข้อความล้นจอ
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 14, // ปรับขนาดตัวหนังสือ
                            color: Colors.black54, // สีข้อความปกติ (สีเทาเข้ม)
                          ),
                          children: [
                            TextSpan(text: 'I understood the '),
                            TextSpan(
                              text: 'terms & policy.',
                              style: TextStyle(
                                color: Color(0xFF00B140), // สีเขียว
                                fontWeight: FontWeight.bold, // ตัวหนา
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // --- ปุ่ม SIGN IN ---
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(MediaQuery.of(context).size.width, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: const Color(0xFF00B140),
                  ),
                  child: const Text(
                    'SIGN IN',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // --- เส้นกั้น Or Sign up With ---
                Text(
                  'Or Sign up With',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 15),

                // --- ปุ่ม Social Media ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 1. Google
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                        border: Border.all(
                            color: const Color(0xFFFA8AF5), width: 1),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.g_mobiledata_outlined, size: 30),
                        color: Colors.red,
                      ),
                    ),

                    const SizedBox(width: 20),

                    // 2. Facebook
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                        border: Border.all(
                            color: const Color(0xFFFA8AF5), width: 1),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.facebook, size: 30),
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(width: 20),

                    // 3. Twitter (แก้ไขให้ถูกต้องแล้ว)
                    Container(
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey[200],
                        border: Border.all(
                            color: const Color(0xFFFA8AF5), width: 1),
                      ),
                      child: IconButton(
                        // 👈 ใส่ child: ให้ถูกต้อง
                        onPressed: () {},
                        icon: const FaIcon(
                          FontAwesomeIcons.twitter, // ใช้ไอคอนนกฟ้า
                          size: 30,
                        ),
                        color: const Color(0xFF1DA1F2), // สีฟ้านก Twitter
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // จัดกึ่งกลางแนวนอน
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const C02PageUI(),
                          ),
                        );
                      },
                      child: const Text(
                        "SIGN UP",
                        style: TextStyle(
                          color: Colors.green, // สีเขียว
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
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
      ),
    );
  }
}
