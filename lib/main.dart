import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'graphql_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REST y GraphQL',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: CatPage(),
    );
  }
}

class CatPage extends StatefulWidget {
  @override
  _CatPageState createState() => _CatPageState();
}

class _CatPageState extends State<CatPage> {

  List cats = [];

  Future getCats() async {

    var response = await http.get(
      Uri.parse("https://api.thecatapi.com/v1/breeds"),
    );

    var data = jsonDecode(response.body);

    setState(() {
      cats = data;
    });

  }

  @override
  void initState() {
    super.initState();
    getCats();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Razas de Gatos (REST)"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton.icon(
              icon: Icon(Icons.api),
              label: Text("Ver Usuarios GraphQL"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GraphQLPage(),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: cats.length,
              itemBuilder: (context, index) {

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  elevation: 4,
                  child: ListTile(
                    leading: Icon(Icons.pets, color: Colors.orange),
                    title: Text(
                      cats[index]["name"],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Origen: ${cats[index]["origin"]}"),
                  ),
                );

              },
            ),
          ),

        ],
      ),
    );
  }
}