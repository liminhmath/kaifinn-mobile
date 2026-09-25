import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';

class Cutetamplate extends StatelessWidget {
  const Cutetamplate({super.key});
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
                  height: 382,
                  child: OverflowBox(
                    alignment: const Alignment(0, -0.5),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 714,
                    child: VideoItem(videoAsset: 'assets/videos/sea.mp4'),
                  ),
                ),
              ),
              Positioned(
                bottom: -26,
                right: 20,
                child: Row(
                  children: [
                    Text(
                      "Kim Sahoung",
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
                        'assets/images/cutee.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
          padding: const EdgeInsets.only(
            top: 4,
            right: 88,
            ),
          child: Text("Ocean breeze and coconut trees 🥥", 
            style: GoogleFonts.greatVibes(
                  fontSize: 28,
                  fontWeight: FontWeight.w400,) 
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 30, left: 24),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/cuteb.png',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, 1),
                        ),
                        SizedBox(width: 40),
                        Image.asset(
                          'assets/images/cutec.png',
                          width: 97,
                          height: 100,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, 1.2),
                        ),
                        SizedBox(width: 30),
                        Image.asset(
                          'assets/images/cuted.png',
                          width: 97,
                          height: 100,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 220,
                  left: 17),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/cutef.png',
                        width: 144,
                        height: 173,
                        fit: BoxFit.cover,
                        alignment: Alignment(0,1),
                      ),
                      SizedBox(width: 66),
                      Image.asset(
                        'assets/images/cutea.png',
                        width: 166,
                        height: 180,
                        fit: BoxFit.cover,
                        alignment: Alignment(0, 1.1),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Positioned(
                    child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        'assets/images/frame.png',
                        fit: BoxFit.cover,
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
