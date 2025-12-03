import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import 'video_state.dart';

class VideoCubit extends Cubit<VideoState> {
  VideoPlayerController? _controller;
  VideoPlayerController? get controller => _controller;

  VideoCubit() : super(VideoInitial());

  Future<void> initialize(
    String url, {
    bool autoPlay = false,
    bool loop = false,
  }) async {
    emit(VideoLoading());
    try {
      _controller = VideoPlayerController.networkUrl(Uri.parse(url));
      await _controller!.initialize();
      await _controller!.setLooping(loop);

      if (autoPlay) {
        await _controller!.play();
      }

      emit(VideoLoaded(isPlaying: autoPlay, isLooping: loop));
    } catch (e) {
      emit(VideoError('Failed to load video: ${e.toString()}'));
    }
  }

  void togglePlay() {
    if (_controller != null && state is VideoLoaded) {
      final currentState = state as VideoLoaded;
      if (_controller!.value.isPlaying) {
        _controller!.pause();
        emit(currentState.copyWith(isPlaying: false));
      } else {
        _controller!.play();
        emit(currentState.copyWith(isPlaying: true));
      }
    }
  }

  @override
  Future<void> close() {
    _controller?.dispose();
    return super.close();
  }
}
