import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:topics/cubit/video_cubit.dart';

class ChewieVideoPlayer extends StatefulWidget {
  const ChewieVideoPlayer({super.key});

  @override
  State<ChewieVideoPlayer> createState() => _ChewieVideoPlayerState();
}

class _ChewieVideoPlayerState extends State<ChewieVideoPlayer> {

  @override
  Widget build(BuildContext context) {
    final chewieController = context.watch<VideoCubit>().chewieController;
    if (chewieController != null &&
        chewieController.videoPlayerController.value.isInitialized) {
      return AspectRatio(
        aspectRatio: chewieController.videoPlayerController.value.aspectRatio,
        child: Chewie(controller: chewieController),
      );
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }
}
