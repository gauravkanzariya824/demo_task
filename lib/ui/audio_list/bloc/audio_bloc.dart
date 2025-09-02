import 'package:bloc/bloc.dart';
import 'package:demo_task/ui/audio_list/bloc/audio_event.dart';
import 'package:demo_task/ui/audio_list/bloc/audio_state.dart';
import 'package:just_audio/just_audio.dart';

class AudioBloc extends Bloc<AudioEvent, AudioState> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  AudioBloc() : super(AudioState(isPlaying: false, position: Duration.zero, duration: Duration.zero, playbackSpeed: 1.0)) {
    on<PlayPauseEvent>((event, emit) async {
      if (event.play) {
        await _audioPlayer.play();
        emit(AudioState(isPlaying: true, position: state.position, duration: state.duration, playbackSpeed: state.playbackSpeed));
      } else {
        await _audioPlayer.pause();
        emit(AudioState(isPlaying: false, position: state.position, duration: state.duration, playbackSpeed: state.playbackSpeed));
      }
    });

    on<UpdatePositionEvent>((event, emit) {
      emit(AudioState(isPlaying: state.isPlaying, position: event.position, duration: state.duration, playbackSpeed: state.playbackSpeed));
    });

    on<ChangeSpeedEvent>((event, emit) async {
      await _audioPlayer.setSpeed(event.speed);
      emit(AudioState(isPlaying: state.isPlaying, position: state.position, duration: state.duration, playbackSpeed: event.speed));
    });

    _audioPlayer.positionStream.listen((position) {
      add(UpdatePositionEvent(position));
    });

    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        emit(AudioState(isPlaying: state.isPlaying, position: state.position, duration: duration, playbackSpeed: state.playbackSpeed));
      }
    });
  }

  Future<void> setAudioSource(String url) async {
    await _audioPlayer.setUrl(url);
  }

  void seek(Duration position) {
    _audioPlayer.seek(position);
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
