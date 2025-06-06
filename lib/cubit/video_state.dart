part of 'video_cubit.dart';

@immutable
sealed class VideoState {}

final class VideoInitial extends VideoState {}

final class VideoInitialized extends VideoState {}

final class VideoLoaded extends VideoState {}
