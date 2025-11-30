part of 'homek_bloc.dart';

@immutable
sealed class HomekEvent {}

class LoadCwEvent extends HomekEvent{
  final String cityName;
  LoadCwEvent(this.cityName);
}
