import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:Timer/ticker.dart';

part 'timer_event.dart';
part 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  final Ticker _ticker;
  static const int _second = 0;
  static const int _minute = 0;
  static const int _hours = 0;

  StreamSubscription<int>? _tickerSubscription;

  TimerBloc({required Ticker ticker})
    : _ticker = ticker,
      super(TimerInitial(_second, _minute, _hours)) {
    on<TimerStarted>(_onStarted);
    on<TimerPaused>(_onPaused);
    on<TimerResumed>(_onResumed);
    on<TimerReset>(_onReset);
    on<_TimerTicked>(_onTicked);
  }

  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    emit(TimerRunInProgress(event.second, event.minute, event.hours));
    _tickerSubscription?.cancel();
    _tickerSubscription = _ticker
        .tick(ticks: event.second + event.minute * 60 + event.hours * 60 * 60)
        .listen((duration) => add(_TimerTicked(duration: duration)));
  }

  void _onPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerRunInProgress) {
      _tickerSubscription?.pause();
      emit(TimerRunPause(state.second, state.minute, state.hours));
    }
  }

  void _onResumed(TimerResumed event, Emitter<TimerState> emit) {
    if (state is TimerRunPause) {
      _tickerSubscription?.resume();
      emit(TimerRunInProgress(state.second, state.minute, state.hours));
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    emit(const TimerInitial(_second, _minute, _hours));
  }

  void _onTicked(_TimerTicked event, Emitter<TimerState> emit) {
    emit(_helpFunc(event.duration));
  }

  TimerState _helpFunc(int val) {
    if (val > 0) {
      int hours = val ~/ 3600;
      int minutes = (val % 3600) ~/ 60;
      int seconds = val % 60;
      return TimerRunInProgress(seconds, minutes, hours);
    } else {
      return TimerRunComplete();
    }
  }
}
