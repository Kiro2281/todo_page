
import 'package:bloc/bloc.dart';
import 'package:flutter_month_p4/data/models/city_model.dart';
import 'package:flutter_month_p4/data/repository/weather_repository.dart';
import 'package:meta/meta.dart';

part 'city_event.dart';
part 'city_state.dart';

class CityBloc extends Bloc<CityEvent, CityState> {
  WeatherRepository _repository = WeatherRepository();
  CityBloc() : super(CityInitial()) {
    on<SearchCityEvent>((event, emit) async {
      try{
        emit(LoadingCityState());
        final List<CityModel> cityList = await _repository.seacrhCity(
          event.name,
        );
        emit(LoadedCityState(list: cityList));
      } catch (error,stackTrace){
        print(error);
        print(stackTrace);
        emit(ErrorCityState());
      }
    });
  }
}
