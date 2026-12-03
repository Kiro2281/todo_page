import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_month_p4/ui/city/bloc/city_bloc.dart';
import 'package:flutter_month_p4/ui/weather/weather_page.dart';

class CityPage extends StatefulWidget {
  const CityPage({super.key});

  @override
  State<CityPage> createState() => _CityPageState();
}

class _CityPageState extends State<CityPage> {
  final CityBloc _cityBloc = CityBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<CityBloc, CityState>(
          bloc: _cityBloc,
          builder: (context, state) {
            if (state is ErrorCityState) {
              return Text(
                'ОШИБКА',
                style: TextStyle(fontSize: 100, color: Colors.red),
              );
            } else if (state is LoadingCityState) {
              return CircularProgressIndicator();
            } else if (state is LoadedCityState) {
              final cities = state.list;
              return Column(
                mainAxisSize: .min,
                children: [
                  Center(
                    child: SizedBox(height: 100,
                      child:
                    TextField(
                      style: const TextStyle(fontSize: 16),
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 12,horizontal: 16)
                      ),
                      onChanged: ((value) {
                        _cityBloc.add(SearchCityEvent(name: value));
                      }),
                    ),
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: state.list.length,
                      separatorBuilder: (context, index) => Divider(),
                      itemBuilder: (BuildContext context, int index) {
                        final city = cities[index];
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                            MaterialPageRoute(builder: (BuildContext context) => WeatherPage(lat: city.lat, lon: city.lon)
                            ));
                          },
                            child: Text(
                          '${state.list[index].displayName}',
                          style: TextStyle(fontSize: 50),
                            )
                        );
                      },
                    ),
                  ),
                ],
              );
            } else {
              return TextButton(
                onPressed: () {
                  _cityBloc.add(SearchCityEvent(name: 'Almaty'));
                },
                child: Text('Load', style: TextStyle(fontSize: 100)),
              );
            }
          },
        ),
      ),
    );

  }
  @override
  void dispose() {
    _cityBloc.close();
    super.dispose();
  }
}
