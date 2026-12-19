// ignore_for_file: sized_box_for_whitespace, sort_child_properties_last
 
import 'package:flutter_sau_welcome_app/views/new_password_ui.dart';
import 'package:material_ui/material_ui.dart';
 
class OtpUi extends StatefulWidget {
  const OtpUi({super.key});
 
  @override
  State<OtpUi> createState() => _OtpUiState();
}
 
class _OtpUiState extends State<OtpUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 65.5,
            left: 35,
            right: 35,
            bottom: 30,
          ),
          child: Column(
            children: [
              // ส่วนของปุ่มย้อนกลับ ----------------
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton(
                  onPressed: () {
                    // ย้อนกลับไปหน้าก่อนหน้า
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 20,
                  ),
                  style: OutlinedButton.styleFrom(
                    fixedSize: Size(
                      60.5,
                      60.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              // ส่วนของข้อความ OTP... และ Enter the .... ----------------
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'OTP Verification',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Enter the verification code we just sent on your",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "email address.",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              // ส่วนของ Row ที่มีให้ป้อน 4 ช่อง ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 75,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(163, 234, 234, 234)),
                    ),
                  ),
                  Container(
                    width: 75,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(163, 234, 234, 234)),
                    ),
                  ),
                  Container(
                    width: 75,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(163, 234, 234, 234)),
                    ),
                  ),
                  Container(
                    width: 75,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(163, 234, 234, 234)),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              // ส่วนของปุ่ม verify ----------------
              ElevatedButton(
                onPressed: () {
                  // เปิดไปหน้าอจอ NewPasswordUi แบบย้อนกลับได้
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NewPasswordUi(),
                    ),
                  );
                },
                child: Text(
                  'Verify',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    55.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}