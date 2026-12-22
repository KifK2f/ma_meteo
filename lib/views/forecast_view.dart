import 'package:flutter/material.dart';
import 'package:ma_meteo/model/api_response.dart';
import 'package:ma_meteo/views/current_weather.dart';

class ForecastView extends StatelessWidget {
  final APIResponse? response;
  ForecastView({required this.response});

  @override
  Widget build(BuildContext context) {
    return (response == null)
      ? Center(child: Text("No Data"),)
      : Column(
      children: [
          CurrentWeather(forecast: response!.list.first),
        Expanded(child: ListView.separated(
            itemBuilder: ((context, index) => Text(response!.list[index].main.temp.toString())),
            separatorBuilder: ((c, i) => const Divider()),
            itemCount: response!.cnt //CNT = count
        ))
      ],
    );
  }
}