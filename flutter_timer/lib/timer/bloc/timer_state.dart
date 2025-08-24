part of 'timer_bloc.dart';

sealed class TimerState extends Equatable {
  const TimerState(this.second, this.minute, this.hours);
  final int second;
  final int minute;
  final int hours;

  @override
  List<Object> get props => [second, minute, hours];
}

final class TimerInitial extends TimerState {
  const TimerInitial(super.second, super.minute, super.hours);

  @override
  String toString() =>
      'TimerInitial {second : $second}{minute : $minute}{hours : $hours}';
}

final class TimerRunPause extends TimerState {
  const TimerRunPause(super.second, super.minute, super.hours);

  @override
  String toString() =>
      'TimerRunPause {second : $second}{minute : $minute}{hours : $hours}';
}

final class TimerRunInProgress extends TimerState {
  const TimerRunInProgress(super.second, super.minute, super.hours);

  @override
  String toString() =>
      'TimerRunInProgress {second : $second}{minute : $minute}{hours : $hours}';
}

final class TimerRunComplete extends TimerState {
  const TimerRunComplete() : super(0, 0, 0);
}
