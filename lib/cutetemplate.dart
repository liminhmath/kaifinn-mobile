import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';

class Cutepink extends StatelessWidget {
  const Cutepink({super.key});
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
                  height: 320,
                  child: OverflowBox(
                    alignment: const Alignment(0, 0.2),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 714,
                    child: VideoItem(videoAsset: 'assets/videos/flower1.mp4'),
                  ),
                ),
              ),
              Positioned(
                bottom: -20,
                left: 20,
                child: Row(
                  children: [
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
                        'assets/images/cute7.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Text(
                      "Chii Taekook",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xffffffff),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 450,
                right: 0,
                child: ClipRRect(
                  child: SizedBox(
                    width: 150,
                    height: 150,
                    child: VideoItem(videoAsset: 'assets/videos/cute_sticker.mp4')
                    )
                  ),
              ),
              Positioned(
                top: 650,
                left: 30,
                child: ClipRRect(
                  child: SizedBox(
                    width: 120,
                    height: 200,
                    child: VideoItem(videoAsset: 'assets/videos/sticker1.mp4')
                    )
                  ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 36, left: 81),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/cute5.png',
                          width: 164,
                          height: 166,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 290,
                    left: 165),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/cute6.png',
                        width: 164,
                        height: 170,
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
                        'assets/images/bg_cute4.png',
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
