import 'package:flutter/material.dart';
import 'package:location/location.dart';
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

  @override
  void initState() {
    getUserLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(userPosition?.city ?? "Ma météo"), backgroundColor: Colors.blue, foregroundColor: Colors.white,),
      body: Center(child: Text("Notre position : \n${userPosition?.lat} \n${userPosition?.lon}"),),
    );
  }

  getUserLocation() async {
    final loc = await LocationService().getCity();
    if (loc != null){
      setState(() {
        userPosition = loc;
        ApiService().callApi(userPosition!);
      });
    }
  }

}