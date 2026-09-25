import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class Mytemplate extends StatelessWidget {
  const Mytemplate({super.key});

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
                  height: 500,
                  child: OverflowBox(
                    alignment: const Alignment(0, -0.5),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 716,
                    child: VideoItem(
                      videoAsset: 'assets/videos/trip.mp4',
                    ),
                  ),
                ),
              ),
              Positioned(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          child: Image.asset(
                            'assets/icons/close.png',
                            color: const Color(0xffFFFFFF),
                            width: 30,
                            height: 30,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              // Account Profile
              Positioned(
                bottom: -50,
                right: 12,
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
                            'assets/images/girly.png',
                            width: double.infinity,
                            fit: BoxFit.cover,
                            alignment: const Alignment(0, -0.9),
                          ),
                        ),
                        Positioned(
                          top: -58,
                          child: Lottie.asset(
                            'assets/animations/cat_lottie.json',
                            width: 80,
                            height: 80,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Kim Jennie",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff1F2937),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          //Row 1: 2 images take turns (circle + animation)
          Padding(
            padding: const EdgeInsets.only(
              top: 70,
              bottom: 6,
              left: 12,
              right: 12,
            ),
            child: RotatingImages(
              images: const [
                'assets/images/profile.png',
                'assets/images/trip.png',
              ],
              slotCount: 2,
              interval: const Duration(seconds: 2),
              alignments: const {
                'assets/images/profile.png': Alignment(0, -0.8),
              },
              builder: (context, slots) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    slots[0],
                    Text(
                      "ចង់ទៅកំពត ☘️",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xff1F2937),
                      ),
                    ),
                    slots[1],
                  ],
                );
              },
            ),
          ),

          //  Row 2: 3 images take turns (circle + animation) 
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: RotatingImages(
              images: const [
                'assets/images/flower.png',
                'assets/images/slay.png',
                'assets/images/girl_slay.png',
              ],
              slotCount: 3,
              interval: const Duration(seconds: 3),
              builder: (context, slots) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: slots[0],
                    ),
                    const SizedBox(width: 16),
                    slots[1],
                    const SizedBox(width: 16),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 30),
                      child: slots[2],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

//  circle images 
class RotatingImages extends StatefulWidget {
  final List<String> images;
  final int slotCount;
  final Duration interval;
  final Duration animation;
  final double size;

  
  final Map<String, Alignment> alignments;

  final Widget Function(BuildContext context, List<Widget> slots) builder;

  const RotatingImages({
    super.key,
    required this.images,
    required this.slotCount,
    required this.builder,
    this.interval = const Duration(seconds: 2),
    this.animation = const Duration(milliseconds: 600),
    this.size = 100,
    this.alignments = const {},
  });

  @override
  State<RotatingImages> createState() => _RotatingImagesState();
}

class _RotatingImagesState extends State<RotatingImages> {
  int _tick = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted) return;
      setState(() => _tick++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _slot(int slotIndex) {
    final path = widget.images[(slotIndex + _tick) % widget.images.length];

    return AnimatedSwitcher(
      duration: widget.animation,
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: animation, child: child),
      ),
      child: Container(
        key: ValueKey(path), 
        width: widget.size,
        height: widget.size,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Image.asset(
          path,
          width: double.infinity,
          fit: BoxFit.cover,
          alignment: widget.alignments[path] ?? Alignment.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slots = List<Widget>.generate(widget.slotCount, _slot);
    return widget.builder(context, slots);
  }
}

//  Video 
class VideoItem extends StatefulWidget {
  final String videoAsset;
  const VideoItem({super.key, required this.videoAsset});

  @override
  State<VideoItem> createState() => _VideoItemState();
}

class _VideoItemState extends State<VideoItem> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoAsset)
      ..initialize().then((_) {
        setState(() {
          _controller.play();
          _controller.setLooping(true);
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return ClipRSuperellipse(
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: GestureDetector(child: VideoPlayer(_controller)),
        ),
      ),
    );
  }
}