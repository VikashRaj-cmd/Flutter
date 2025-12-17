import 'package:http/http.dart';
import 'dart:convert';

//Class - different, method
//instance - different data;
class worker {
  String? location;
  //cunstructor
  worker({this.location}){
    location = this.location;
  }

  String? temp;
  String? humidity;
  String? air_speed;
  String? description;
  String? main;
  String? icon;

  // method =
  Future<void> getData() async {
    // get data
    try {
      Response response = await get(Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$location&units=metric&appid=d82e3935243353aec97bcc79f46ac1f4"),);
      if (response.statusCode != 200) {
        throw Exception("City not found");
      }

      Map data = jsonDecode(response.body);

      //getting temp and humidity
      Map temp_data = data['main'];
      String getHumidity = temp_data['humidity'].toString();
      double getTemp = temp_data['temp'];
      temp = getTemp.toStringAsFixed(1); // °C

      //getting air speed
      Map wind = data['wind'];
      double getAir_speed = wind["speed"] * 3.6;
      air_speed = getAir_speed.toStringAsFixed(1);

      //getting description
      List weather_data = data['weather'];
      Map weather_main_data = weather_data[0];
      String getMain_des = weather_main_data['main'];
      String getDesc = weather_main_data["description"];

      //Assigning values
      temp = getTemp.toString();
      humidity = getHumidity;
      air_speed = getAir_speed.toString();
      description = getDesc.toString();
      main = getMain_des.toString();
      icon = weather_main_data["icon"].toString();

    }

    catch(e){
      print(e);
      temp = "NA";
      humidity = "NA";
      air_speed = "NA";
      description = "can't find data";
      main = "NA";
      icon = "50d";
    }
  }
}

