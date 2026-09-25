import 'package:flutter/material.dart';
import 'video_main.dart';
import 'package:google_fonts/google_fonts.dart';

class Flowertamplate extends StatelessWidget {
  const Flowertamplate({super.key});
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
                      videoAsset: 'assets/videos/tm_animal.mp4',
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -50,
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
                            'assets/images/imgg.png',
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Kim yunhung",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xfff1F2937),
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
                 Padding(
                   padding: const EdgeInsets.only(right: 12),
                   child: SizedBox(
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/bg_flower.png',
                      fit: BoxFit.cover,
                      alignment: Alignment(0,-1.5),
                    ),
                  ),
                 ),
                  Positioned(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 68,
                        left: 175.5,
                        ),
                      child: Image.asset('assets/images/imga.png',
                      width: 116,
                      height: 118,
                      fit: BoxFit.cover,
                      alignment: Alignment(0,-1),
                                        ),
                    ),
                  ),
                   Positioned(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 151,
                        left: 39.2,
                        ),
                      child: Image.asset('assets/images/imgb.png',
                      width: 111,
                      height: 110,
                      fit: BoxFit.cover,
                      alignment: Alignment(0,0),
                      ),
                    ),
                  ),
                  Positioned(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 236,
                        left: 230,
                        ),
                      child: Image.asset('assets/images/imgc.png',
                      width: 116,
                      height: 120,
                      fit: BoxFit.cover,
                      alignment: Alignment(0,0),
                      ),
                    ),
                  ),
                  Positioned(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 315,
                        left: 25,
                        ),
                      child: Image.asset('assets/images/imgd.png',
                      width: 167,
                      height: 105,
                      fit: BoxFit.cover,
                      alignment: Alignment(0,-0.3),
                      ),
                    ),
                  ),
                  Positioned(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 406,
                        left: 244,
                        ),
                      child: Image.asset('assets/images/imge.png',
                      width: 136,
                      height: 85,
                      fit: BoxFit.cover,
                      alignment: Alignment(0,-0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 465,
                        left: 38,
                        ),
                      child: Image.asset('assets/images/imgg.png',
                      width: 124,
                      height: 58,
                      fit: BoxFit.cover,
                      alignment: Alignment(0,-0.2),
                      ),
                    ),
                  )
              ]
            )
          ),
        ]
      )
    );
  }
}