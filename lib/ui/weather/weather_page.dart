import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_month_p4/ui/weather/bloc/weather_bloc.dart';
class WeatherPage extends StatefulWidget {

  final String lat;
  final String lon;
  const WeatherPage({super.key, required this.lat, required this.lon});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  WeatherBloc _weatherBloc = WeatherBloc();

  @override
  void initState() {
    super.initState();
    _weatherBloc = WeatherBloc()
      ..add(TemperatureCityEvent(lat: widget.lat, lon: widget.lon));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<WeatherBloc, WeatherState>(
          bloc: _weatherBloc,
          builder: (context, state) {
            if (state is ErrorWeatherState){
              return Text(
                'ОШИБКА',
                style: TextStyle(fontSize: 100, color: Colors.red),
              );
            } else if (state is LoadingWeatherState){
              return CircularProgressIndicator();
            } else if (state is LoadedWeatherState){
              final w = state.weatherModel;
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                      Text('Широта: ${w.latitude}'),
                      Text('Долгота: ${w.longitude}'),
                      Text('Температура: ${w.temperature} ${w.temperatureUnit}')
                  ],
                ),
              );
            } else {
              return TextButton(onPressed: () {
                _weatherBloc.add(TemperatureCityEvent(lat: 'latitude', lon: 'longitude'));
              }, child: Text('Load'));
            }
          },
        ),
      ),
    );

  }
  @override
  void dispose() {
    _weatherBloc.close();
    super.dispose();
  }
}
