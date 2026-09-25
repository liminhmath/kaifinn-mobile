import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'dart:math' as math;

class MyCuteTamplate extends StatelessWidget {
  const MyCuteTamplate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            children: [
              Padding(
              padding: const EdgeInsets.only(
                top: 159,
              ),
              child: Container(
                width: double.infinity,
                child: Image.asset('assets/images/bg_cute5.png', 
              )
                
              ),
            ),
             Positioned(
                top: 70,
                right: 12,
                child: Row(
                  children: [
                    Text(
                      "Jang Sochii",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xff000000),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 80,
                      height: 80,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                        'assets/images/cute8.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 70,
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: Transform.rotate(
                    angle: math.pi / 4, 
                    child: Lottie.asset('assets/animations/cute.json'),
                  ),
                ),
              ),
                Positioned(
                top: 200,
                left: 20,
                child: Column(
                children: [
                  Container(
                    width: 143,
                    height: 141,
                    child: Image.asset('assets/images/cute9.png',
                    fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 11,),
                  Container(
                    width: 143,
                    height: 141,
                    child: Image.asset('assets/images/cute10.png',
                    fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 11,),
                  Container(
                    width: 143,
                    height: 141,
                    child: Image.asset('assets/images/cute11.png',
                    fit: BoxFit.cover,
                    ),
                  )
                ],
              )
              ),
              Positioned(
                top: 354,
                right: 20.1,
                child: Column(
                children: [
                  Container(
                    width: 147,
                    height: 146,
                    child: Image.asset('assets/images/cute12.png',
                    fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 11,),
                  Container(
                    width: 147,
                    height: 145,
                    child: Image.asset('assets/images/cute13.png',
                    fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 11,),
                  Container(
                    width: 147,
                    height: 145,
                    child: Image.asset('assets/images/cute14.png',
                    fit: BoxFit.cover,
                    ),
                  )
                ],
              )
              )
            ],
          ),
        ],
      ),
    );
  }
}