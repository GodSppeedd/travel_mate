import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ScrollVideoSection extends StatefulWidget {
  const ScrollVideoSection({super.key});

  @override
  State<ScrollVideoSection> createState() => _ScrollVideoSectionState();
}

class _ScrollVideoSectionState extends State<ScrollVideoSection> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset('assets/videos/video1.mp4')
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true); // 🔥 continuous play
        _controller.setPlaybackSpeed(0.75); // smooth cinematic
        _controller.play();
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
      return const SizedBox(
        height: 220,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            ),
          ),

          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: [0.0, 0.5, 1.0],
                  colors: [
                    Color.fromARGB(200, 0, 0, 0), // strong bottom fade
                    Color.fromARGB(120, 0, 0, 0),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          const Text(
            "Explore. enjoy. Save. More.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
