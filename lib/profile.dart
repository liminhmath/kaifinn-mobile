import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Widget _blurIconButton({
    required String asset,
    required double iconSize,
    double size = 42,
  }) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            asset,
            color: Colors.white,
            width: iconSize,
            height: iconSize,
          ),
        ),
      ),
    );
  }

  // Start Tab bar fucntion
  Widget _buildTab(String label, bool isSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: GoogleFonts.roboto(
            fontSize: isSelected ? 16 : 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected
                ? const Color(0xff000000)
                : const Color(0xFF65676B),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 2,
          width: 30,
          color: isSelected ? const Color(0xFF1877F2) : Colors.transparent,
        ),
      ],
    );
  }
  // End Tab bar fucntion

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none, 
              children: [
                Image.asset(
                  'assets/images/cover_img.png',
                  width: double.infinity,
                  height: 350,
                  fit: BoxFit.cover,
                  alignment: Alignment(0, -0.8),
                ),

                Positioned(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 60,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _blurIconButton(
                          asset: 'assets/icons/back_arrow.png',
                          iconSize: 26,
                        ),
                        Row(
                          children: [
                            _blurIconButton(
                              asset: 'assets/icons/search.png',
                              iconSize: 24,
                            ),
                            SizedBox(width: 12),

                            _blurIconButton(
                              asset: 'assets/icons/more.png',
                              iconSize: 22,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Acount Profile
                Positioned(
                  top: 300,
                  left: 30,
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
                          'assets/images/profile.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, -0.9),
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        "Shakii Minh",
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Follower
            Padding(
              padding: const EdgeInsets.only(top: 45, left: 12, right: 12),
              child: Column(
                children: [
                  // Bio + info section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Designing Products that Users Love",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                      ),
                      SizedBox(height: 8),
                      Wrap(
                        spacing: 12,
                        runSpacing: 6,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.work_outline,
                                size: 16,
                                color: Color(0xff65676B),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Entrepreneur",
                                style: GoogleFonts.roboto(
                                  fontSize: 14,
                                  color: Color(0xff65676B),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/icons/location.png',
                                width: 16,
                                height: 16,
                                color: Color(0xff65676B),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Earth",
                                style: GoogleFonts.roboto(
                                  fontSize: 14,
                                  color: Color(0xff65676B),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/icons/links.png',
                                width: 18,
                                height: 18,
                                color: Color(0xff1877F2),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "neprokin.com",
                                style: GoogleFonts.roboto(
                                  fontSize: 14,
                                  // fontWeight: FontWeight.w500,
                                  color: Color(0xff1877F2),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                                color: Color(0xff65676B),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Joined November 2010",
                                style: GoogleFonts.roboto(
                                  fontSize: 14,
                                  color: Color(0xff65676B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  // Follower / Following / Like row
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "593K",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff000000),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Follwers",
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: Color(0xff65676B),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "463K",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff000000),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Follwing",
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: Color(0xff65676B),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "252K",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff000000),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "Like",
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: Color(0xff65676B),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Follow
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        width: 177,
                        height: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1877F2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Follow",
                          style: GoogleFonts.roboto(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 24),
                      Container(
                        alignment: Alignment.center,
                        width: 177,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Messages",
                          style: GoogleFonts.roboto(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Color(0xfff94A3B8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            //  Start Highlights
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Highlights",
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff000000),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1.5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14.5),
                            child: Image.asset(
                              'assets/images/profile.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              alignment: Alignment(0, -0.9),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Cute",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1.5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14.5),
                            child: Image.asset(
                              'assets/images/trip.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              alignment: Alignment(0, -0.12),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Trip ☘️",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1.5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14.5),
                            child: Image.asset(
                              'assets/images/flower.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              alignment: Alignment(0, -0.12),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Flower 🌺",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        width: 80,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(1.5),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14.5),
                            child: Image.asset(
                              'assets/images/girly.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              alignment: Alignment(0, -0.9),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Girly",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            //
            //  End Highlights
            SizedBox(height: 16),
            // Start Tab bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTab("All", true),
                    const SizedBox(width: 20),
                    _buildTab("Feed", false),
                    const SizedBox(width: 20),
                    _buildTab("Posts", false),
                    const SizedBox(width: 20),
                    _buildTab("Share", false),
                    const SizedBox(width: 20),
                    _buildTab("Article", false),
                    const SizedBox(width: 20),
                    _buildTab("Qoute", false),
                    const SizedBox(width: 20),
                    _buildTab("Saves", false),
                    const SizedBox(width: 20),
                    _buildTab("Media", false),
                    const SizedBox(width: 20),
                  ],
                ),
              ),
            ),
            // End Tab bar
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 180,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 180,
                          height: 300,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: const VideoItem(
                              videoAsset: 'assets/videos/cute_girl.mp4',
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                "You gays don't know...",
                                style: GoogleFonts.roboto(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff65676B),
                                  fontSize: 13,
                                ),
                                softWrap: true,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.favorite,
                              size: 16,
                              color: Color(0xffE0245E),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              "1.2K",
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w400,
                                fontSize: 13,
                                color: const Color(0xff65676B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 180,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 180,
                          height: 300,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: const VideoItem(
                              videoAsset: 'assets/videos/girl_trip.mp4',
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                "Trip at kompo",
                                style: GoogleFonts.roboto(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff65676B),
                                  fontSize: 13,
                                ),
                                softWrap: true,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.favorite_border,
                              size: 16,
                              color: Color(0xff65676B),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              "1.2K",
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w400,
                                fontSize: 13,
                                color: const Color(0xff65676B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 180,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 180,
                          height: 300,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: const VideoItem(
                              videoAsset: 'assets/videos/cute_girl.mp4',
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                "You gays don't know...",
                                style: GoogleFonts.roboto(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff65676B),
                                  fontSize: 13,
                                ),
                                softWrap: true,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.favorite,
                              size: 16,
                              color: Color(0xffE0245E),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              "1.2K",
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w400,
                                fontSize: 13,
                                color: const Color(0xff65676B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 180,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 180,
                          height: 300,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: const VideoItem(
                              videoAsset: 'assets/videos/girl_trip.mp4',
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                "Trip at kompo",
                                style: GoogleFonts.roboto(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xff65676B),
                                  fontSize: 13,
                                ),
                                softWrap: true,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              Icons.favorite_border,
                              size: 16,
                              color: Color(0xff65676B),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              "1.2K",
                              style: GoogleFonts.roboto(
                                fontWeight: FontWeight.w400,
                                fontSize: 13,
                                color: const Color(0xff65676B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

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
        setState(() {});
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
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller.value.size.width,
          height: _controller.value.size.height,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _controller.value.isPlaying
                    ? _controller.pause()
                    : _controller.play();
              });
            },
            child: VideoPlayer(_controller),
          ),
        ),
      ),
    );
  }
}
