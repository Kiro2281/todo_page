part of 'city_bloc.dart';

@immutable
sealed class CityEvent {}

final class SearchCityEvent extends CityEvent{
  new({required this.name});

  final String name;
}