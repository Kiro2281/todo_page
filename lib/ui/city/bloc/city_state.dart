part of 'city_bloc.dart';

@immutable
sealed class CityState {}

final class CityInitial extends CityState {}

final class LoadingCityState extends CityState {}

final class LoadedCityState extends CityState {
  final List<CityModel> list;

  new({required this.list});
}

final class ErrorCityState extends CityState;
