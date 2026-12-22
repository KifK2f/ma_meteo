import 'package:flutter/services.dart';
import 'package:location/location.dart';
import 'package:ma_meteo/model/geo_position.dart';
import 'package:geocoding/geocoding.dart' as geocoding;

class LocationService {

  //Get Position
  Future<LocationData?> getPosition() async {
    try{
      Location location =  Location();
      return location.getLocation();
    } on PlatformException catch (error) {
      print("Nous avons une erreur pour récupérer la position: \n ${error.message}");
      return null;
    }
  }

  //Convertir Position en ville
  Future<GeoPosition?> getCity() async {
    final position = await getPosition();
    if (position == null) return null;
    final lat = position.latitude ?? 0.0;
    final lon = position.longitude ?? 0.0;

    // geocoding.Geocoding() crée un objet.
    // geo.placemarkFromCoordinates() convertit les coordonnées GPS en adresses.
    final geo = geocoding.Geocoding();
    List<geocoding.Placemark> placemarks = await geo.placemarkFromCoordinates(lat, lon);
    // print(placemarks);
    // for (final placemark in placemarks) {
    //   print("Postal code: ${placemark.postalCode}");
    //   print("Administrative area: ${placemark.administrativeArea}");
    //   print("Subadministrative area: ${placemark.subAdministrativeArea}");
    //   print("Locality: ${placemark.locality}");
    //   print("Sublocality: ${placemark.subLocality}");
    //   print("Thoroughfare: ${placemark.thoroughfare}");
    //   print("Subthoroughfare: ${placemark.subThoroughfare}");
    //   print("Name: ${placemark.name}");
    //   print("Street: ${placemark.street}");
    // }
    final firstChoice = placemarks.first;
    final GeoPosition geoPosition = GeoPosition(
        city: firstChoice.locality ?? "",
        lat: lat,
        lon: lon
    );
    return geoPosition;
  }


  //Convertir ville en position
  Future<GeoPosition?> getCoordsFromCity(String city) async {
    final geo = geocoding.Geocoding();
    final placemarks = await geo.locationFromAddress(city);
    if (placemarks.isEmpty) return null;
    final bestChoice = placemarks.first;
    return GeoPosition(city: city, lat: bestChoice.latitude, lon: bestChoice.longitude);
  }

}