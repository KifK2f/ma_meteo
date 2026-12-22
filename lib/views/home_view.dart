import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:ma_meteo/model/api_response.dart';
import 'package:ma_meteo/model/geo_position.dart';
import 'package:ma_meteo/services/api_service.dart';
import 'package:ma_meteo/services/location_service.dart';
import 'package:ma_meteo/views/forecast_view.dart';
import 'package:ma_meteo/views/nodata_view.dart';

class HomeView extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return HomeState();
  }
}

class HomeState extends State<HomeView> {
  GeoPosition? userPosition;
  APIResponse? apiResponse;

  @override
  void initState() {
    getUserLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(userPosition?.city ?? "Ma météo"), backgroundColor: Colors.blue, foregroundColor: Colors.white,),
      body: (apiResponse == null)
          ? NodataView()
          : ForecastView(response: apiResponse!,),
    );
  }

  getUserLocation() async {
    final loc = await LocationService().getCity();
    if (loc != null){
      setState(() {
        userPosition = loc;
      });
        apiResponse = await ApiService().callApi(userPosition!);
        setState(() {

        });
    }
  }

}