import 'package:flutter/material.dart';
import 'package:flutter_awesome_app/views/D/d06_page_ui.dart';

class D05PageUI extends StatefulWidget {
  const D05PageUI({super.key});

  @override
  State<D05PageUI> createState() => _D05PageUIState();
}

class _D05PageUIState extends State<D05PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              // --- 1. Status Bar ---
              const Row(
                children: [
                  Text(
                    '9:41',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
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
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(12),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.arrow_back_ios_new, size: 25, color: Colors.black),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- 3. Welcome Text ---
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'OTP Verification',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Enter the verification code we just sent on your email address.',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // --- 4. Email Input ---
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildOtpBox(context),
                    _buildOtpBox(context),
                    _buildOtpBox(context),
                    _buildOtpBox(context),
                  ],
                ),
              const SizedBox(height: 25),


              // --- 7. Login Button ---
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const D06PageUI(), // 👈 ลิ้งค์ไปหน้า D04
                      ),
                    );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(MediaQuery.of(context).size.width, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  backgroundColor: const Color(0xFF1E232C),
                ),
                child: const Text(
                  'Verify',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 70),

              // --- 8. Or Login with ---

              // --- 9. Social Buttons ---             

              // --- 10. Register Link ---
           
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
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