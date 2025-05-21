import 'package:crop_compass/Home/home.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    // Load the video from the assets
    _controller = VideoPlayerController.asset('assets/splash.mp4')
      ..initialize().then((_) {
        // Ensure the first frame is shown before playing the video
        setState(() {});
        _controller.play();
        
        // Optionally loop the video (remove this line if you don't want it to loop)
        _controller.setLooping(false);
      });

    // Navigate to the home screen after the video completes
    _controller.addListener(() {
      if (_controller.value.position == _controller.value.duration) {
        _navigateToHome();
      }
    });
  }

  void _navigateToHome() {
    // Navigate to the home screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => Home()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: Center(
      child: _controller.value.isInitialized
          ? Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: VideoPlayer(_controller),
            )
          : const CircularProgressIndicator(),
    ),
  );
}
}

