import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/E/e06_page_ui.dart';

class E05PageUI extends StatelessWidget {
  const E05PageUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // --- 1. ส่วนหัว (ปุ่มย้อนกลับ + หัวข้อ) ---
                Row(
                  children: [
                    // ปุ่มย้อนกลับ (วงกลมสีเหลืองอ่อน)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1), // สีเหลืองอ่อน
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                        color: Colors.orange, // ไอคอนสีส้ม
                      ),
                    ),
                    
                    // หัวข้อตรงกลาง
                    const Expanded(
                      child: Center(
                        child: Text(
                          'OTP Verification',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    
                    // กล่องเปล่าด้านขวา เพื่อดันหัวข้อให้อยู่ตรงกลางเป๊ะๆ
                    const SizedBox(width: 45), 
                  ],
                ),

                const SizedBox(height: 40),

                // --- 2. รูปภาพประกอบ ---
                SizedBox(
                  height: 220, 
                  child: Image.asset(
                    'assets/images/e05.jpg', // 👈 อย่าลืมหารูป Vector มาใส่ชื่อนี้นะครับ
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 30),

                // --- 3. ข้อความ Enter OTP ---
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Enter OTP',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                
                const SizedBox(height: 10),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'An 4 digit code has been sent to your\nemail',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // --- 4. ช่องกรอก OTP 4 ช่อง ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildOtpBox(context),
                    _buildOtpBox(context),
                    _buildOtpBox(context),
                    _buildOtpBox(context),
                  ],
                ),

                const SizedBox(height: 20),

                // --- 5. ข้อความนับถอยหลัง ---
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'You should recieve the OTP in ',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Text(
                      '30 Second',
                      style: TextStyle(
                        color: Colors.orange, // สีส้ม
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // --- 6. ปุ่ม Verify ---
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const E06PageUI(), // ใส่ const เพิ่มประสิทธิภาพ
                          ),
                        );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFA726), // สีส้ม
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'Verify',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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

  // ฟังก์ชันสร้างกล่อง OTP
  Widget _buildOtpBox(BuildContext context) {
    return Container(
      width: 65,
      height: 65,
      decoration: BoxDecoration(
        color: Colors.grey[200], 
        borderRadius: BorderRadius.circular(15), 
      ),
      child: const TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1, 
        decoration: InputDecoration(
          border: InputBorder.none, 
          counterText: '', 
        ),
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}