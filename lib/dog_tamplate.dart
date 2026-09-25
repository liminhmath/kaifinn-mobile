import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class TamplateDog extends StatelessWidget {
  const TamplateDog({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                child: SizedBox(
                  height: 350,
                  child: OverflowBox(
                    alignment: const Alignment(0, -0.6),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 714,
                    child: VideoItem(videoAsset: 'assets/videos/valentine.mp4'),
                  ),
                ),
              ),
              Positioned(
                top: 290,
                left: 20,
                child: Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                        'assets/images/cute18.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Minh Taekook",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xffffffff),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
              // Positioned(
              //   top: 260,
              //   left: 12, 
              //   child: Lottie.asset(
              //     'assets/animations/flower_pink.json',
              //     width: 100,
              //     height: 100,
              //   ),
              // ),
                Padding(
                  padding: const EdgeInsets.only(left: 50),
                  child: Positioned(
                    child: SizedBox(
                      width: 300,
                      child: Image.asset('assets/images/bg_cute7.png',
                     height: 520,
                      fit: BoxFit.cover,
                      alignment: Alignment(0, 0),),
                    ),
                  ),
                ),
                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 64, left: 219),
                    child: Row(
                      children: [
                        Transform.rotate(
                          angle: 0.37, 
                          child: Image.asset(
                            'assets/images/cute16.png',
                            width: 92,
                            height: 60,
                            fit: BoxFit.cover,
                            alignment: Alignment(0, -0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 214, left: 77),
                  child: Row(
                    children: [
                      Transform.rotate(
                        angle: 0.37, 
                        child: Image.asset(
                          'assets/images/cute17.png',
                          width: 92,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 408, left: 202),
                  child: Row(
                    children: [
                      Transform.rotate(
                        angle: 0.37, 
                        child: Image.asset(
                          'assets/images/cute15.png',
                          width: 92,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
