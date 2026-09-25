import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';

class Sweet extends StatelessWidget {
  const Sweet({super.key});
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
                  height: 350,
                  child: OverflowBox(
                    alignment: const Alignment(0, 0),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 716,
                    child: VideoItem(
                      videoAsset: 'assets/videos/sweet.mp4',
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                right: 20,
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.bottomCenter,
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
                            'assets/images/trip.png',
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Sen Nora",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Expanded(
            child: Stack(
              children: [
                 SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/bg.png',
                    fit: BoxFit.cover,
                    alignment: Alignment(0, -0.3),
                  ),
                ),
                Positioned(
                  top: 13,
                  left: 3,
                  right: 0,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 2.5,
                          right: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 127,
                              height: 128,
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(14)
                                ),
                                child: Image.asset(
                                  'assets/images/trip.png',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 30),
                            Container(
                               width: 127,
                                height: 128,
                                child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(18)
                                ),
                              child: Image.asset(
                                'assets/images/swpic.png',
                                fit: BoxFit.cover,
                              ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 44),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/sw_pic.png',
                            width: 127,
                            height: 128,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 30),
                          Image.asset(
                            'assets/images/swgirl.png',
                            width: 127,
                            height: 128,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),

                      const SizedBox(height: 46),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/swcute.png',
                            width: 127,
                            height: 128,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(width: 30),
                          Image.asset(
                            'assets/images/swfl.png',
                            width: 127,
                            height: 128,
                            fit: BoxFit.cover,
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}