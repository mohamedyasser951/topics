import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:screen_protector/screen_protector.dart';
import 'package:topics/cubit/video_cubit.dart';
import 'package:topics/video_item.dart';
import 'package:video_player/video_player.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> with WidgetsBindingObserver {
  bool isActive = true;
  bool isRecording = false;
  late VideoPlayerController _controller;

  Future<void> checkAndMuteAudioIniOS() async {
    // Check if the App is Recording But Supported for iOS only
    var recordingStatus = await ScreenProtector.isRecording();
    setState(() {
      isRecording = recordingStatus;
      isActive = true;
    });

    if (isRecording) {
      _controller.setVolume(0.0);
    } else {
      _controller.setVolume(1.0);
      ();
    }
  }

  void blockRecording() async {
    if (Platform.isAndroid) {
      await ScreenProtector.protectDataLeakageOn();
    } else if (Platform.isIOS) {
      await ScreenProtector.preventScreenshotOn();
    }
  }

  void allowRecording() async {
    if (Platform.isAndroid) {
      await ScreenProtector.protectDataLeakageOff();
    } else if (Platform.isIOS) {
      await ScreenProtector.preventScreenshotOff();
    }
  }

  @override
  void initState() {
    context.read<VideoCubit>().initializePlayer();
    _controller = context.read<VideoCubit>().videoPlayerController;
    WidgetsBinding.instance.addObserver(this);
    blockRecording();
    super.initState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive) {
      // In case of App is in Background ❌
      isActive = false;
    } else if (state == AppLifecycleState.resumed) {
      // In case of App is in Foreground ✅
      if (Platform.isIOS) {
        checkAndMuteAudioIniOS();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    allowRecording();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(child: Column(children: const [ChewieVideoPlayer()])),
    );
  }
}
