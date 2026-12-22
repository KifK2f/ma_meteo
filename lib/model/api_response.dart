import 'package:ma_meteo/services/data_converter.dart';

class APIResponse {
  String cod;
  int message;
  int cnt;
  List<Forecast> list;
  City city;

  APIResponse(this.cod, this.message, this.cnt, this.list, this.city);

  APIResponse.fromJson(Map<String, dynamic> map) :
      cod = map["cod"],
      message = map["message"],
      cnt = map["cnt"],
      list = DataConverter().listMappable(map["list"]).map((e) => Forecast.fromJson(e)).toList(),
      city = City.fromJson(map["city"]);
}

class City {
  String name;
  String country;
  double population;
  double timezone;
  double sunrise;
  double sunset;
  City(
      this.name,
      this.country,
      this.population,
      this.timezone,
      this.sunrise,
      this.sunset,
      );

  City.fromJson(Map<String, dynamic> map):
      name = map["name"],
      country = map["country"],
      population = map["population"].toDouble(),
      timezone = map["timezone"].toDouble(),
      sunrise = map["sunrise"].toDouble(),
      sunset = map["sunset"].toDouble();

}

class Forecast {
  int dt;
  Main main;
  List<Weather> weather;
  Wind wind;
  Clouds clouds;
  int visibility;
  double pop;
  Rain? rain;
  Sys sys;
  String dt_txt;

  Forecast(
      this.dt,
      this.main,
      this.weather,
      this.wind,
      this.clouds,
      this.visibility,
      this.pop,
      this.rain,
      this.sys,
      this.dt_txt,
      );

  Forecast.fromJson(Map<String, dynamic> map):
        dt = map["dt"],
        main = Main.fromJson(map["main"]),
        weather = DataConverter().listMappable(map["weather"]).map((e) => Weather.fromJson(e)).toList(), //Car Weather est une liste imbriqué dans un liste
        wind = Wind.fromJson(map["wind"]),
        clouds = Clouds.fromJson(map["clouds"]),
        visibility = map["visibility"],
        pop = map["pop"].toDouble(),
        rain = map["rain"] != null ? Rain.fromJson(map["rain"]) : null,
        sys = Sys.fromJson(map["sys"]),
        dt_txt = map["dt_txt"];

}

class Main {
  double temp;
  double feels_like;
  double temp_min;
  double temp_max;
  double pressure;
  double sea_level;
  double grnd_level;
  double humidity;
  double temp_kf;

  Main(
      this.temp,
      this.feels_like,
      this.temp_min,
      this.temp_max,
      this.pressure,
      this.sea_level,
      this.grnd_level,
      this.humidity,
      this.temp_kf,
      );

  Main.fromJson(Map<String, dynamic> map):
        temp = map["temp"].toDouble(),
        feels_like = map["feels_like"].toDouble(),
        temp_min = map["temp_min"].toDouble(),
        temp_max = map["temp_max"].toDouble(),
        pressure = map["pressure"].toDouble(),
        sea_level = map["sea_level"].toDouble(),
        grnd_level = map["grnd_level"].toDouble(),
        humidity = map["humidity"].toDouble(),
        temp_kf = map["temp_kf"].toDouble();

}

class Weather {
  int id;
  String main;
  String description;
  String icon;

  Weather(
      this.id,
      this.main,
      this.description,
      this.icon,
      );

  Weather.fromJson(Map<String, dynamic> map):
        id = map["id"],
        main = map["main"],
        description = map["description"],
        icon = map["icon"];

}

class Clouds {
  int all;

  Clouds(this.all);

  Clouds.fromJson(Map<String, dynamic> map):
        all = map["all"];

}

class Wind{
  double speed;
  int deg;
  double gust;

  Wind(
      this.speed,
      this.deg,
      this.gust,
      );

  Wind.fromJson(Map<String, dynamic> map):
        speed = map["speed"].toDouble(),
        deg = map["deg"],
        gust = map["gust"].toDouble();

}

class Rain {
  double threehours;

  Rain(this.threehours);

  Rain.fromJson(Map<String, dynamic> map):
        threehours = map["3h"].toDouble();

}

class Sys {
  String pod;

  Sys(this.pod);

  Sys.fromJson(Map<String, dynamic> map):
        pod = map["pod"];

}

/*
*
* C'est sur ce Json qu'on sait basé pour créer les classes
*
{
  "cod": "200",
  "message": 0,
  "cnt": 40,
  "list": [
    {
      "dt": 1661871600,
      "main": {
        "temp": 296.76,
        "feels_like": 296.98,
        "temp_min": 296.76,
        "temp_max": 297.87,
        "pressure": 1015,
        "sea_level": 1015,
        "grnd_level": 933,
        "humidity": 69,
        "temp_kf": -1.11
      },
      "weather": [
        {
          "id": 500,
          "main": "Rain",
          "description": "light rain",
          "icon": "10d"
        }
      ],
      "clouds": {
        "all": 100
      },
      "wind": {
        "speed": 0.62,
        "deg": 349,
        "gust": 1.18
      },
      "visibility": 10000,
      "pop": 0.32,
      "rain": {
        "3h": 0.26
      },
      "sys": {
        "pod": "d"
      },
      "dt_txt": "2022-08-30 15:00:00"
    },
    {
      "dt": 1661882400,
      "main": {
        "temp": 295.45,
        "feels_like": 295.59,
        "temp_min": 292.84,
        "temp_max": 295.45,
        "pressure": 1015,
        "sea_level": 1015,
        "grnd_level": 931,
        "humidity": 71,
        "temp_kf": 2.61
      },
      "weather": [
        {
          "id": 500,
          "main": "Rain",
          "description": "light rain",
          "icon": "10n"
        }
      ],
      "clouds": {
        "all": 96
      },
      "wind": {
        "speed": 1.97,
        "deg": 157,
        "gust": 3.39
      },
      "visibility": 10000,
      "pop": 0.33,
      "rain": {
        "3h": 0.57
      },
      "sys": {
        "pod": "n"
      },
      "dt_txt": "2022-08-30 18:00:00"
    },
    {
      "dt": 1661893200,
      "main": {
        "temp": 292.46,
        "feels_like": 292.54,
        "temp_min": 290.31,
        "temp_max": 292.46,
        "pressure": 1015,
        "sea_level": 1015,
        "grnd_level": 931,
        "humidity": 80,
        "temp_kf": 2.15
      },
      "weather": [
        {
          "id": 500,
          "main": "Rain",
          "description": "light rain",
          "icon": "10n"
        }
      ],
      "clouds": {
        "all": 68
      },
      "wind": {
        "speed": 2.66,
        "deg": 210,
        "gust": 3.58
      },
      "visibility": 10000,
      "pop": 0.7,
      "rain": {
        "3h": 0.49
      },
      "sys": {
        "pod": "n"
      },
      "dt_txt": "2022-08-30 21:00:00"
    },
    ....
    {
      "dt": 1662292800,
      "main": {
        "temp": 294.93,
        "feels_like": 294.83,
        "temp_min": 294.93,
        "temp_max": 294.93,
        "pressure": 1018,
        "sea_level": 1018,
        "grnd_level": 935,
        "humidity": 64,
        "temp_kf": 0
      },
      "weather": [
        {
          "id": 804,
          "main": "Clouds",
          "description": "overcast clouds",
          "icon": "04d"
        }
      ],
      "clouds": {
        "all": 88
      },
      "wind": {
        "speed": 1.14,
        "deg": 17,
        "gust": 1.57
      },
      "visibility": 10000,
      "pop": 0,
      "sys": {
        "pod": "d"
      },
      "dt_txt": "2022-09-04 12:00:00"
    }
  ],
  "city": {
    "id": 3163858,
    "name": "Zocca",
    "coord": {
      "lat": 44.34,
      "lon": 10.99
    },
    "country": "IT",
    "population": 4593,
    "timezone": 7200,
    "sunrise": 1661834187,
    "sunset": 1661882248
  }
}
*
* */
