part of 'weather_bloc.dart';

@immutable
sealed class WeatherEvent {}

final class TemperatureCityEvent extends WeatherEvent{
  new({required this.lat, required this.lon});

  final String lat;
  final String lon;
}
