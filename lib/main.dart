import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main () => runApp(Citadiaria());

class Citadiaria extends StatelessWidget{

@override
Widget build(BuildContext context){
  return MaterialApp( 
    debugShowCheckedModeBanner: false,
    home:DogHomePage(),
  );
}

}

class DogHomePage extends StatefulWidget {
  @override
  _DogPageState createState() => _DogPageState();
}

class _DogPageState extends State <DogHomePage>{
    var demo_clip_rep_size = 50.0;
    String dogImageUrl = '';
    bool isLoading = false;
    
    Future <void> fetchRandomDog() async{
      setState (()=> isLoading = true);
      try {
        final response = await http.get(Uri.parse('https://dog.ceo/api/breeds/image/random'));
        if (response.statusCode == 200){
          final data = json.decode(response.body);
          dogImageUrl = data['message'];
          print (data);
          dogImageUrl = data['message'];
          isLoading = false;
          setState(() {});
        } else {
          throw Exception('Failed to load dog image');
        }
      } catch (e) {
        print(e);
      } finally {
        setState(() => isLoading = false);
      }


    }
    
      
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generador de Perritos 🐶')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: dogImageUrl == null || isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Image.network(dogImageUrl!, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: isLoading ? null : fetchRandomDog,
              icon: const Icon(Icons.refresh),
              label: const Text('¡Otro perro!'),
            ),
          ],
        ),
      ),
    );
  }
  @override
  void initState() {
    super.initState();
    fetchRandomDog();
  }
}
