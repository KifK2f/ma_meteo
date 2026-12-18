import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:ma_meteo/model/api_response.dart';
import 'package:ma_meteo/model/geo_position.dart';
import 'package:ma_meteo/services/api_service.dart';
import 'package:ma_meteo/services/location_service.dart';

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
      body: Center(child: Text("Notre réponse : ${apiResponse?.cnt ?? 0}"),),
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