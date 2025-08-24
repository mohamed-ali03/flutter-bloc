import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:Timer/app.dart';
import 'package:Timer/timer_observer.dart';

void main() {
  Bloc.observer = const TimerObserver();
  return runApp(const App());
}
