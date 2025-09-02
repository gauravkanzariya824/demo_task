class AudioState {
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final double playbackSpeed;

  AudioState({
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.playbackSpeed,
  });
}
