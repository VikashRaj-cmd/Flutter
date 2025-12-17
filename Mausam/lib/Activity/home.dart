import 'dart:math';
import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}


//Async - function starts but return some delayed
//Future.delayed - Function start after some delayed
class _HomeState extends State<Home> {

  TextEditingController searchController = new TextEditingController();

  // 🔴City list ONLY for random hint (UI purpose)
  final List<String> cities = [
    "Mumbai",
    "Delhi",
    "Chennai",
    "Indore",
    "Agra",
    "London",
    "Paris",
    "Tokyo",
  ];

  // safe default
  String? city = "Delhi";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    city = cities[Random().nextInt(cities.length)];

    print("This is a init state");
  }

  @override
  void setState(VoidCallback fn) {
    // TODO: implement setState
    super.setState(fn);
    print("Set state called.");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    searchController.dispose(); //Proper cleanup
    super.dispose();
    print("Widget Destroyed");
  }

  @override
  Widget build(BuildContext context) {

    final route = ModalRoute.of(context);
    final Map<String, dynamic> info = route?.settings.arguments as Map<String, dynamic>? ?? {};

    String temp = (info['temp_value'] ?? "NA").toString();
    String icon = (info['icon_value'] ?? "01d").toString();
    String getcity = (info['city_value'] ?? "Unknown").toString();
    String hum = (info['hum_value'] ?? "NA").toString();
    String air = (info['air_speed_value'] ?? "NA").toString();
    String desc = (info['desc_value'] ?? "N/A").toString();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [Colors.blue[800]!, Colors.blue[300]!,],),
              ),
              child: Column(
                children: [      //Search container..........
                  Container(padding: EdgeInsets.symmetric(horizontal: 8),
                      margin: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if((searchController.text).replaceAll(" ", "") == ""){
                                print("search is empty");
                              }else {
                                Navigator.pushReplacementNamed(context, "/loading", arguments: {
                                  "searchText" : searchController.text,}
                                );
                              }
        
                            },
                            child: Container(child: Icon(Icons.search), margin: EdgeInsets.fromLTRB(3, 0, 7, 0),),
                          ),
                          Expanded(
                              child: TextField(
                                controller: searchController,
                                decoration: InputDecoration(border: InputBorder.none, hintText: "Search city e.g. $city"),
                              ),
                          ),
                        ],
                      ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container( height: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.white.withOpacity(0.5),),
                          margin: EdgeInsets.symmetric(horizontal: 26),
                          padding: EdgeInsets.all(25),
                          child:Row(children: [
                            Image.network("https://openweathermap.org/img/wn/$icon@2x.png"),
                            SizedBox(width: 20,),
                            Column(children: [
                              Text("$desc", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              Text(" in $getcity", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            ],),
                          ],) ,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(height: 250, decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white.withOpacity(0.5),
                        ),
        
                          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          padding: EdgeInsets.all(26),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(WeatherIcons.thermometer),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("$temp", style: TextStyle(fontSize: 70),),
                                  Text("°C", style: TextStyle(fontSize: 50)),
                                ],
                              )
                            ],
                          ),),
                      ),
                    ],
                  ),
        
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Container(decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white.withOpacity(0.5),
                        ),
        
                          margin: EdgeInsets.fromLTRB(20, 0, 10, 0),
                          height: 250,
                          padding: EdgeInsets.all(26),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(WeatherIcons.day_windy)
                                ],
                              ),
                              SizedBox(height: 30,),
                              Text(
                                double.tryParse(air) != null ? double.parse(air).toStringAsFixed(1) : air,
                                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                              ),
                              Text("km/hr"),
                            ],
                          ),),
                      ),
                      Expanded(
                        child: Container(decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.white.withOpacity(0.5),
                        ),
        
                          margin: EdgeInsets.fromLTRB(10, 0, 20, 0),
                          height: 250,
                          padding: EdgeInsets.all(26),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(WeatherIcons.humidity)
                                ],
                              ),
                              SizedBox(height: 30,),
                              Text("$hum", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),),
                              Text("Percent"),
                            ],
                          ),),
                      )],
                  ),

                  SizedBox(height: 70,),
                  Text("Made by Vikash", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                  Text("Data provided by a openweathermap.org"),
                  SizedBox(height: 70,)
                ],
              ),
            ),
        ),
      ),
    );
  }
}