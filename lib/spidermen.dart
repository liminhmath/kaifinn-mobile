import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';

class Spidermen extends StatelessWidget {
  const Spidermen({super.key});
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
                    alignment: const Alignment(0, -0.6),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 714,
                    child: VideoItem(videoAsset: 'assets/videos/slay2.mp4'),
                  ),
                ),
              ),
              Positioned(
                top: 230,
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
                        'assets/images/slay_girl2.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 6),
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
                top: 600,
                right: 0,
                child: ClipRRect(
                  child: SizedBox(
                    width: 120,
                    height: 150,
                    child: Image.asset(
                        'assets/images/slay_sk.png',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 0),
                  child: Positioned(
                    child: SizedBox(
                      width: 300,
                      child: Image.asset('assets/images/bg_spidermen.png'),
                    ),
                  ),
                ),
                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 38, left: 112),
                    child: Row(
                      children: [
                        Transform.rotate(
                          angle: 0.09, 
                          child: Image.asset(
                            'assets/images/slay_girl.png',
                            width: 166,
                            height: 160,
                            fit: BoxFit.cover,
                            alignment: Alignment(0, -0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 323, left: 15),
                  child: Row(
                    children: [
                      Transform.rotate(
                        angle: -0.02, 
                        child: Image.asset(
                          'assets/images/slay_girl1.png',
                          width: 157,
                          height: 154,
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
