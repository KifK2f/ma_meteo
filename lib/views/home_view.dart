import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:ma_meteo/model/api_response.dart';
import 'package:ma_meteo/model/geo_position.dart';
import 'package:ma_meteo/services/api_service.dart';
import 'package:ma_meteo/services/data_services.dart';
import 'package:ma_meteo/services/location_service.dart';
import 'package:ma_meteo/views/add_city_view.dart';
import 'package:ma_meteo/views/forecast_view.dart';
import 'package:ma_meteo/views/my_drawer.dart';
import 'package:ma_meteo/views/nodata_view.dart';

class HomeView extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return HomeState();
  }
}

class HomeState extends State<HomeView> {
  GeoPosition? userPosition; //Position de l'utilisateur
  GeoPosition? positionToCall; //Position de l'appel à l'API

  List<String> cities = [];
  APIResponse? apiResponse;

  @override
  void initState() {
    getUserLocation();
    updateCities();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text(userPosition?.city ?? "Ma météo"), backgroundColor: Colors.blue, foregroundColor: Colors.white,),
      appBar: AppBar(title: Text(positionToCall?.city ?? "Ma météo"), backgroundColor: Colors.blue, foregroundColor: Colors.white,),
      drawer: MyDrawer(
          myposition: userPosition,
          cities: cities,
          onTap: onTap,
          onDelete: removeCity,
      ),
      body: Column(
        children: [
          AddCityView(onAddCity: onAddCity),
          Expanded(child:
          (apiResponse == null)
              ? NodataView()
              : ForecastView(response: apiResponse!,),
          )
        ],
      )
      

    );
  }

  //Obtenir position via GPS
  getUserLocation() async {
    final loc = await LocationService().getCity();
    if (loc != null){
      setState(() {
        userPosition = loc;
        positionToCall = loc;
      });
      callApi();
    }
  }

  //CallApi
  callApi() async {
    if (positionToCall == null) return;
    apiResponse = await ApiService().callApi(positionToCall!);
    setState(() {

    });
  }

  //Nouvelle ville
  onTap(String string) async{
    Navigator.of(context).pop(); //Fermer en appuyant dessus
    removeKeyboard();
    if (string == userPosition?.city){
      positionToCall = userPosition;
      callApi();
    } else {
      positionToCall = await LocationService().getCoordsFromCity(string);
      callApi();
    }
  }

  //removeKeyboard
  removeKeyboard(){
    FocusScope.of(context).requestFocus(FocusNode());
  }

  //Ajouter nouyvelle ville
  onAddCity(String string) async{
    DataServices().addCity(string).then((onSuccess) => updateCities());
  }

  //Ajouter nouyvelle ville
  removeCity(String string) async{
    DataServices().removeCity(string).then((onSuccess) => updateCities());
    removeKeyboard();
  }

  //Metter à jour les villes
  updateCities() async {
    cities = await DataServices().getCities();
    setState(() {

    });
  }



}