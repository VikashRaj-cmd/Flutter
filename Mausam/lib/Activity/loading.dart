import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:mausam/worker/worker.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});


  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {

  String? city = "Delhi";
  String? temp;
  String? hum;
  String? air_speed;
  String? desc;
  String? main;
  String? icon;

  void startApp(String? city) async {
    worker instance = worker(location: city);
    await instance.getData();

    temp = instance.temp;
    hum = instance.humidity;
    air_speed = instance.air_speed;
    desc = instance.description;
    main = instance.main;
    icon = instance.icon;

    Future.delayed(Duration(seconds: 2), () {} );
    Navigator.pushReplacementNamed(context, '/home', arguments: {
      "temp_value" : temp,
      "hum_value" : hum,
      "air_speed_value" : air_speed,
      "desc_value" : desc,
      "main_value" : main,
      "icon_value" : icon,
      "city_value" : city,
    });

  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    final Map<String, dynamic> search = route?.settings.arguments as Map<String, dynamic>? ?? {};

    if (search.isNotEmpty && search['searchText'] != null) {
      city = search['searchText'] as String;
    }
    startApp(city);

    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 200,),
              Image.asset("images/weather-icon.png", height: 240,width: 240,),
              SizedBox(height: 40,),
              Text("Mausam App", style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500, color: Colors.white),),
              SizedBox(height: 10,),
              Text("Made by Vikash", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.white),),
              SizedBox(height: 40,),
              SpinKitWave(
                color: Colors.white,
                size: 50.0,
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.blue[200],
    );
  }
}
