import 'package:bloc/bloc.dart';
import 'package:flutter_month_p4/data/models/weather_model.dart';
import 'package:flutter_month_p4/data/repository/weather_repository.dart';
import 'package:meta/meta.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherRepository repository = WeatherRepository();
  WeatherBloc() : super(WeatherInitial()) {
    on<TemperatureCityEvent>((event, emit) async{
      try{
        emit(LoadingWeatherState());
        final WeatherModel weather = await repository.getTemperature(
            event.lat, event.lon);
        emit(LoadedWeatherState(weatherModel: weather));
      } catch (error , stackTrace){
        print(error);
        print(stackTrace);
        emit(ErrorWeatherState());
      }
    });
  }
}
