class AudioEvent {}

class PlayPauseEvent extends AudioEvent {
  final bool play;
  PlayPauseEvent(this.play);
}

class UpdatePositionEvent extends AudioEvent {
  final Duration position;
  UpdatePositionEvent(this.position);
}

class ChangeSpeedEvent extends AudioEvent {
  final double speed;
  ChangeSpeedEvent(this.speed);
}
