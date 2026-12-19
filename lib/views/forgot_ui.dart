// ignore_for_file: sort_child_properties_last
 
import 'package:flutter_sau_welcome_app/views/otp_ui.dart';
import 'package:material_ui/material_ui.dart';
 
class ForgotUi extends StatefulWidget {
  const ForgotUi({super.key});
 
  @override
  State<ForgotUi> createState() => _ForgotUiState();
}
 
class _ForgotUiState extends State<ForgotUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 65.5,
                    left: 35,
                    right: 35,
                    bottom: 30,
                  ),
                  child: Column(
                    children: [
                      // ปุ่มย้อนกลับ -------------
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
                      // ส่วนข้อความ Forgot ... และ Don't .....
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: MediaQuery.of(context).size.height * 0.03,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Don't worry! It occurs.Please enter the email",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "address linked with your account.",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      // ส่วนป้อนอีเมล์
                      TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Enter your email ป้อนอีเมล์...',
                          contentPadding: EdgeInsets.all(20),
                          filled: true,
                          fillColor: const Color.fromARGB(140, 227, 227, 227),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      // สว่นปุ่ม Send Code
                      ElevatedButton(
                        onPressed: () {
                          //เปิดไปหน้าจอ OtpUi() แบบย้อนกลับได้
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OtpUi(),
                            ),
                          );
                        },
                        child: Text(
                          'Send Code',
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
                      // ส่วนของ Space
                      Spacer(),
                      // ส่วนของ Row และข้อความ remember ปุ่มข้อความ login
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Remember Password? ",
                          ),
                          TextButton(
                            onPressed: () {
                              //ยัอนกลับไปหน้า LoginUi
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Login',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 13, 210, 197),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}