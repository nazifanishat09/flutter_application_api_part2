import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Screen')),
      body: Container(
        padding: EdgeInsets.all(20),
        height: Get.height,
        width: Get.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff1c1364), Color(0xff005d9a)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Container(
            height: 500,
            width: Get.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff154994), Color(0xff176fae)],
                begin: Alignment.bottomRight,
                end: Alignment.topLeft,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Color(0xff9AEDEA), width: 3),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xff9AEDEA), width: 2),
                        borderRadius: BorderRadius.circular(50),
                        gradient: LinearGradient(
                          colors: [Color(0xff1c1364), Color(0xff005d9a)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Icon(
                        Icons.person,
                        color: Color(0xffFFFFFF),
                        size: 50,
                      ),
                    ),
                  ),
                  SizedBox(height: 40),

                  TextField(
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Color(0xff9AEDEA)),
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person, color: Color(0xff9AEDEA)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color(0xff9AEDEA),
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color(0xff9AEDEA),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color(0xff9AEDEA),
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  TextField(
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Color(0xff9AEDEA)),
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock, color: Color(0xff9AEDEA)),
                      suffixIcon: Icon(
                        Icons.visibility,
                        color: Color(0xff9AEDEA),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color(0xff9AEDEA),
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color(0xff9AEDEA),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Color(0xff9AEDEA),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 50),

                  InkWell(
                    child: Container(
                      height: 50,
                      width: Get.width,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xff1c1364), Color(0xff005d9a)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Color(0xff9AEDEA), width: 2),
                      ),
                      child: Center(
                        child: Text(
                          'Login',
                          style: TextStyle(
                            color: Color(0xffFFFFFF),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
