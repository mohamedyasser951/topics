import 'package:flutter/material.dart';
import 'package:topics/screen_security.dart';
import 'package:topics/video_item.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _enableProtection();
  }

  @override
  void dispose() {
    _disableProtection();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _enableProtection();
    }
  }

  Future<void> _enableProtection() async {
    await ScreenSecurity.enable();
    // Add your video player initialization here
  }

  Future<void> _disableProtection() async {
    await ScreenSecurity.disable();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ChewieVideoPlayer());
  }
}
