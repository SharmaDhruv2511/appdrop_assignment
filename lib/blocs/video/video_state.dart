import 'package:equatable/equatable.dart';

abstract class VideoState extends Equatable {
  const VideoState();

  @override
  List<Object> get props => [];
}

class VideoInitial extends VideoState {}

class VideoLoading extends VideoState {}

class VideoLoaded extends VideoState {
  final bool isPlaying;
  final bool isLooping;

  const VideoLoaded({required this.isPlaying, required this.isLooping});

  @override
  List<Object> get props => [isPlaying, isLooping];

  VideoLoaded copyWith({bool? isPlaying, bool? isLooping}) {
    return VideoLoaded(
      isPlaying: isPlaying ?? this.isPlaying,
      isLooping: isLooping ?? this.isLooping,
    );
  }
}

class VideoError extends VideoState {
  final String message;

  const VideoError(this.message);

  @override
  List<Object> get props => [message];
}
