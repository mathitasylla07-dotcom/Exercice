import 'package:firstapp/model/plats.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int counter = 0;
  List<Plats> plats = [
    Plats(nom: "Pizza", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/pizza.jpg"),
    Plats(nom: "Shawarma", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C2.jpg"),
     Plats(nom: "Tacos", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C3.jpg"),
      Plats(nom: "Thiep", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C4.jpg"),
       Plats(nom: "Hamberger", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C5.jpg"),
    
  ];
   void incrementCounter(){
    setState(() {
      counter++;
    });

  }
  void decrementCounter(){
  if(counter > 0){
    setState(() {
      counter--;
    });
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF7F0),
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Text(widget.title),
      ),
      body: ListView(
  children: [
    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
              child: Image.asset("images/pizza.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Pizza",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Un bon plat de pizza doux"),
                  Text("2000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: decrementCounter,
              icon: Icon(Icons.remove),
            ),

            Text("$counter"),

            IconButton(
              onPressed: incrementCounter,
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),

    SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
               child: Image.asset("images/C2.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Shawarma",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Shawarma"),
                  Text("15000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: decrementCounter,
              icon: Icon(Icons.remove),
            ),

            Text("$counter"),

            IconButton(
              onPressed: incrementCounter,
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),
    SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
              child: Image.asset("images/C3.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Tacos",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Tacos"),
                  Text("15000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: decrementCounter,
              icon: Icon(Icons.remove),
            ),

            Text("$counter"),

            IconButton(
              onPressed: incrementCounter,
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),
    SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
              child: Image.asset("images/C4.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Thiep",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Thiep"),
                  Text("15000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: decrementCounter,
              icon: Icon(Icons.remove),
            ),

            Text("$counter"),

            IconButton(
              onPressed: incrementCounter,
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),
    SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
              child: Image.asset("images/C5.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hamberger",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Hamberger"),
                  Text("15000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: decrementCounter,
              icon: Icon(Icons.remove),
            ),

            Text("$counter"),

            IconButton(
              onPressed: incrementCounter,
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),
    
  ],
),

    ) ;
      
  }
}
