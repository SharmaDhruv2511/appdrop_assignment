import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import '../blocs/video/video_cubit.dart';
import '../blocs/video/video_state.dart';
import '../models/video_component.dart';

/// Widget that renders a video player component
/// Displays video with playback controls, auto-play, and loop functionality
class VideoWidget extends StatelessWidget {
  final VideoComponent component;

  const VideoWidget({super.key, required this.component});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VideoCubit()
        ..initialize(
          component.url,
          autoPlay: component.autoPlay,
          loop: component.loop,
        ),
      child: _VideoPlayerView(component: component),
    );
  }
}

class _VideoPlayerView extends StatelessWidget {
  final VideoComponent component;

  const _VideoPlayerView({required this.component});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoCubit, VideoState>(
      builder: (context, state) {
        Widget videoPlayer;

        if (state is VideoError) {
          videoPlayer = Container(
            height: component.height,
            color: Colors.grey[300],
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48, color: Colors.grey[600]),
                const SizedBox(height: 8),
                Text(
                  'Failed to load video',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          );
        } else if (state is VideoLoading || state is VideoInitial) {
          videoPlayer = Container(
            height: component.height,
            color: Colors.grey[200],
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).primaryColor,
                ),
              ),
            ),
          );
        } else {
          final controller = context.read<VideoCubit>().controller;
          if (controller == null || !controller.value.isInitialized) {
            // Fallback if something weird happens
            return Container(height: component.height, color: Colors.grey[200]);
          }

          videoPlayer = SizedBox(
            height: component.height,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AspectRatio(
                  aspectRatio: controller.value.aspectRatio,
                  child: VideoPlayer(controller),
                ),
                // Play/Pause overlay
                GestureDetector(
                  onTap: () {
                    context.read<VideoCubit>().togglePlay();
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: (state as VideoLoaded).isPlaying ? 0.0 : 1.0,
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Icon(
                            state.isPlaying ? Icons.pause : Icons.play_arrow,
                            color: Colors.white,
                            size: 48,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Progress indicator
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: VideoProgressIndicator(
                    controller,
                    allowScrubbing: true,
                    colors: VideoProgressColors(
                      playedColor: Theme.of(context).primaryColor,
                      bufferedColor: Colors.grey[300]!,
                      backgroundColor: Colors.grey[200]!,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        if (component.padding != null && component.padding! > 0) {
          return Padding(
            padding: EdgeInsets.all(component.padding!),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: videoPlayer,
            ),
          );
        }

        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: videoPlayer,
        );
      },
    );
  }
}
