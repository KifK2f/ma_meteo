import 'package:flutter/material.dart';
import 'package:ma_meteo/model/api_response.dart';

class CurrentWeather extends StatelessWidget{
  Forecast forecast;
  CurrentWeather({required this.forecast});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      height: size.height / 3,
      padding: EdgeInsets.all(8),
      child: Card(
        elevation: 7,
        child: Container(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Image
                  Text("${forecast.main.temp.toInt()}°C")
                ],
              ),
              const Spacer(),
              Text(forecast.weather.first.description),
              Text("Min: ${forecast.main.temp_min.toInt()}°C - Max: ${forecast.main.temp_max.toInt()}°C"),
            ],
          ),
        ),
      ),
    );
  }


}