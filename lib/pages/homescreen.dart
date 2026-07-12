import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/weather_service.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final search = TextEditingController();
  final WeatherService weatherService = WeatherService();
  Weather? weather;
 bool isLoading=false;
 String error='';

 void searchWeather() async{
   setState(() {
     isLoading= true;
     error='';
   });
   try{
     final result= await weatherService.getWeather(search.text);
     setState(() {
       weather = result;
       isLoading=false;

     });
   }
   catch(e){
     setState(() {
       isLoading=false;
       error='City not found';
     });
     print(e);
   }
 }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30,),
            TextField(
              controller: search,
              onSubmitted: (value)=> searchWeather(),
              decoration: InputDecoration(

                hintText: 'Type your city name here.',
                suffixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
            ),
            SizedBox(height: 10,),
            if(isLoading) CircularProgressIndicator(color: Colors.deepOrange,),
            if(error.isNotEmpty) Text(error,style:TextStyle(color: Colors.deepOrange),),
            if (weather != null && !isLoading) ...[
              SizedBox(height: 20),

              // city name
              Text(
                weather!.cityName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              // temperature
              Text(
                '${weather!.temperature}°C',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              // condition
              Text(
                weather!.condition,
                style: TextStyle(color: Colors.grey, fontSize: 20),
              ),

              SizedBox(height: 30),

              // humidity and wind
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(children: [
                    Icon(Icons.water_drop, color: Colors.blue),
                    Text('${weather!.humidity}%',
                        style: TextStyle(color: Colors.white)),
                    Text('Humidity',
                        style: TextStyle(color: Colors.grey)),
                  ]),
                  Column(children: [
                    Icon(Icons.air, color: Colors.blue),
                    Text('${weather!.windSpeed} m/s',
                        style: TextStyle(color: Colors.white)),
                    Text('Wind',
                        style: TextStyle(color: Colors.grey)),
                  ]),
                ],
              ),

            ],


          ],

        ),
      ),
    );
  }
}
