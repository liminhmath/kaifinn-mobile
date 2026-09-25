import 'package:flutter/material.dart';
import 'package:profile/video_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import 'flower_img.dart';

class StarTamplate extends StatefulWidget {
  const new({super.key});

  @override
  State<StarTamplate> createState() => _StarTamplateState();
}

class _StarTamplateState extends State<StarTamplate>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 6),
    vsync: this,
  )..repeat(reverse: false);

  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.linear,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            children: [
              ClipRRect(
                child: SizedBox(
                  height: 550,
                  child: OverflowBox(
                    alignment: const Alignment(0, 0),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 716,
                    child: VideoItem(
                      videoAsset: 'assets/videos/video_star.mp4',
                    ),
                  ),
                ),
              ),
              Image.asset(
                'assets/images/backgroud.png',
                width: double.infinity,
                height: 304,
                fit: BoxFit.cover,
              ),
            ],
          ),
          Positioned(
            top: 490,
            left: 24,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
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
                    'assets/images/girl_dance.png',
                    alignment: const Alignment(0, -0.3),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  "លី ម៉ាលីដា",
                  style: GoogleFonts.khmer(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 600,
            child: ClipPath(
              clipper: const FlowerClipper(petals: 5, depth: 0.14),
              child: SizedBox(
                width: 150,
                height: 150,
                child: Image.asset(
                  'assets/images/girl_dancethree.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            top: 720,
            left: 130,
            child: RotationTransition(
              turns: _animation,
              child: ClipPath(
                clipper: const FlowerClipper(petals: 5, depth: 0.14),
                child: SizedBox(
                  width: 150,
                  height: 150,
                  child: Image.asset(
                    'assets/images/girl_danceone.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 595,
            right: 0,
            child: ClipPath(
              clipper: const FlowerClipper(petals: 5, depth: 0.14),
              child: SizedBox(
                width: 150,
                height: 150,
                child: Image.asset(
                  'assets/images/girl_dancetwo.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            top: 450,
            right: 12,
            child: ClipPath(
              clipper: const FlowerClipper(petals: 5, depth: 0.14),
              child: SizedBox(
                width: 150,
                height: 150,
                child: Lottie.asset('assets/animations/dance_sticker.json'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
