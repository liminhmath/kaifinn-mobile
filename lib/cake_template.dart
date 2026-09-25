import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class MyCake extends StatelessWidget {
  const MyCake({super.key});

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
                  height: 600,
                  child: OverflowBox(
                    alignment: const Alignment(0, -0.12),
                    minWidth: MediaQuery.of(context).size.width,
                    maxWidth: MediaQuery.of(context).size.width,
                    maxHeight: 716,
                    child: VideoItem(
                      videoAsset: 'assets/videos/birthday.mp4',
                    ),
                  ),
                ),
              ),
              // Account Profile
              Positioned(
                bottom: -50,
                left: 20,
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
                            'assets/images/birthday.png',
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: -22,
                          right: -12, 
                          child: Transform.rotate(
                            angle: 0.4, 
                            child: Lottie.asset(
                              'assets/animations/birthday_hat.json',
                              width: 30,
                              height: 30,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "គិម សូនី",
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
          Padding(
              padding: const EdgeInsets.only(
                top: 12,
                right: 12
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text("Today it's My birthday",style: GoogleFonts.mrsSaintDelafield(
                      fontSize: 28,
                      color: const Color(0xfff1F2937),
                    ),
                  ),
                  SizedBox(width: 12,),
                  Text("🎂🎀", style: GoogleFonts.mrsSaintDelafield(
                    fontSize: 36,
                    fontWeight: FontWeight.w400,
                  ),
                )
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 132,
                        height: 132,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(
                          'assets/images/cake_imgone.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: -40,
                        right: -70, // ជាប់ជ្រុងខាងស្តាំ
                        child: Image.asset(
                          'assets/images/img_bo.png',
                          width: 180,
                          height: 180,
                        ),
                      ),
                    ],
                  ),
                   SizedBox(width: 3,),
                   Container(
                     width: 132,
                     height: 132,
                     clipBehavior: Clip.antiAlias,
                     decoration: BoxDecoration(
                       color: Colors.white,
                       borderRadius: BorderRadius.circular(8),
                     ),
                     child: Image.asset(
                       'assets/images/cake_imgtwo.png',
                       width: double.infinity,
                       fit: BoxFit.cover,
                     ),
                   ),
                   SizedBox(width: 3,),
                   Container(
                     width: 132,
                     height: 132,
                     clipBehavior: Clip.antiAlias,
                     decoration: BoxDecoration(
                       color: Colors.white,
                       borderRadius: BorderRadius.circular(8),
                     ),
                     child: Image.asset(
                       'assets/images/cake_imgthree.png',
                       width: double.infinity,
                       fit: BoxFit.cover,
                     ),
                   ),
                ],
              ),
              Positioned(
                top: 12,
                right: 4, 
                child: Image.asset(
                  'assets/images/img_flower.png',
                  width: 398,
                  height: 300,
                ),
              ),  
              Positioned(
                bottom: 130,
                right: 0,
                child: Lottie.asset(
                  'assets/animations/birthday_lottie.json',
                  width: 500,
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

// Video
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
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: GestureDetector(child: VideoPlayer(_controller)),
        ),
      ),
    );
  }
}