import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';

class ButterFly extends StatelessWidget {
  const ButterFly({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                child: SizedBox(
                  height: 320,
                  child: OverflowBox(
                    alignment: const Alignment(0, -0.5),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 714,
                    child: VideoItem(videoAsset: 'assets/videos/cute1.mp4'),
                  ),
                ),
              ),
              Positioned(
                bottom: -26,
                right: 20,
                child: Row(
                  children: [
                    Text(
                      "Jang Sochii",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xffffffff),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 80,
                      height: 80,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.asset(
                        'assets/images/cute4.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Padding(
          // padding: const EdgeInsets.only(
          //   top: 4,
          //   right: 88,
          //   ),
          // child: Text("Ocean breeze and coconut trees 🥥", 
          //   style: GoogleFonts.greatVibes(
          //     fontSize: 28,
          //     fontWeight: FontWeight.w400,
          //   ) 
          // ),
          // ),
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40, left: 167),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/butter_img2.png',
                          width: 159,
                          height: 170,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 299,
                  left: 85),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/butter_img1.png',
                        width: 160,
                        height: 164,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 50),
                  child: Positioned(
                    child: SizedBox(
                      width: 300,
                      child: Image.asset(
                        'assets/images/bg_cute3.png',
                      ),
                    ),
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
