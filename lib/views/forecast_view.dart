import 'package:flutter/material.dart';
import 'package:ma_meteo/model/api_response.dart';
import 'package:ma_meteo/model/grouped_weather.dart';
import 'package:ma_meteo/services/data_converter.dart';
import 'package:ma_meteo/views/current_weather.dart';
import 'package:ma_meteo/views/daily_tile.dart';

class ForecastView extends StatelessWidget {
  final APIResponse response;

  ForecastView({required this.response});

  @override
  Widget build(BuildContext context) {
    List<GroupedWeather> byDay = DataConverter().byDay(response);
    return Column(
      children: [
          CurrentWeather(forecast: response!.list.first),
        Expanded(child: ListView.builder(
            itemBuilder: ((context, index) => DailyTile(day: byDay[index])),
            itemCount: byDay.length //CNT = count
        ))
      ],
    );
  }
}