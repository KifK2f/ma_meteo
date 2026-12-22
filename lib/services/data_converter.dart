import 'package:ma_meteo/model/api_response.dart';
import 'package:ma_meteo/model/grouped_weather.dart';

class DataConverter {
  
  List<Map<String, dynamic>> listMappable(List<dynamic> list) {
    return list.map((e) => e as Map<String, dynamic>).toList();
  }

  //Récupérere une image de OpenWeatherMap
  //How to get icon URL
  // For code 500 - light rain icon = "10d". See below a full list of codesURL is https://openweathermap.org/payload/api/media/file/10d@2x.png
  // https://openweathermap.org/api/weather-conditions?collection=reference
  String fromIcon(String string){
    return "https://openweathermap.org/img/wn/$string@2x.png";
    // return "https://openweathermap.org/payload/api/media/file/10d@2x.png";
    // return "https://openweathermap.org/payload/api/media/file/$string@2x.png";
  }

  List<GroupedWeather> byDay(APIResponse response){
    List<GroupedWeather> daily = [];
    response.list.forEach((forecast){
      var date = DateTime.fromMillisecondsSinceEpoch(forecast.dt * 1000);
      String day = dayFromInt(date.weekday);
      // Récupére l'here actuelle'
      int hour = date.hour;
      int min = forecast.main.temp_min.toInt();
      int max = forecast.main.temp_max.toInt();
      String description = forecast.weather.first.description;
      String icon = forecast.weather.first.icon;
      final index = daily.indexWhere((d) => d.day == day); // d = abreévationde daily
      if (index == -1){
        //S'il n'existe pas on va le créer
        daily.add(GroupedWeather(min, max, description, icon, day));
      } else {
        if (daily[index].min > min) daily[index].min = min;
        if (daily[index].max < max) daily[index].max = max;
        // print(hour);
        if (hour == 12 || hour == 13 || hour == 14) {//Montrere la description de l'heure plus chaud de la journée
          // print("L'heure sélectionné est $hour pour icone: $icon");
          daily[index].description = description;
          daily[index].icon = icon;
        }
      }
    });
    return daily;
  }

  String dayFromInt(int day){
    switch (day){
      case 1: return "Lundi";
      case 2: return "Mardi";
      case 3: return "Mercredi";
      case 4: return "Jeudi";
      case 5: return "Vendredi";
      case 6: return "Samedi";
      default: return "Dimanche";
    }
  }

}