import 'package:firstapp/model/plats.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int pizzaCounter = 0;
  int shawarmaCounter = 0;
  int tacosCounter = 0;
  int thiepCounter = 0;
  int hamburgerCounter = 0;
  int pouletCounter = 0;
  int poissonCounter = 0;
  int brochetteCounter = 0;
  int fritesCounter = 0;
  int spaghettiCounter = 0;  


  int get totalArticles {
  return pizzaCounter +
      shawarmaCounter +
      tacosCounter +
      thiepCounter +
      hamburgerCounter+
      pouletCounter +
      poissonCounter +
      brochetteCounter +
      fritesCounter +
      spaghettiCounter;
 }
 int get totalAchats {
  return (pizzaCounter * 2000) +
      (shawarmaCounter * 2500) +
      (tacosCounter * 2500) +
      (thiepCounter * 10000) +
      (hamburgerCounter * 2000)+
      (pouletCounter * 5000) +
      (poissonCounter * 6000) +
      (brochetteCounter * 3000) +
      (fritesCounter * 1500) +
      (spaghettiCounter * 2500);
}
  List<Plats> plats = [
      Plats(nom: "Pizza", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/pizza.jpg"),
      Plats(nom: "Shawarma", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C2.jpg"),
      Plats(nom: "Tacos", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C3.jpg"),
        Plats(nom: "Thiep", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C4.jpg"),
        Plats(nom: "Hamberger", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C5.jpg"),
      Plats(nom: "Poulet", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C7.jpg"),
    Plats(nom: "Poisson", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C8.jpg"),
     Plats(nom: "Brochette", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C9.jpg"),
      Plats(nom: "Frites", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C10.jpg"),
       Plats(nom: "Spaghetti", description: "Un bon plat", prix: 1500, quantite: 0, imageUrl: "images/C11.jpg"),
    
  ];
   void incrementCounter(){
    setState(() {
      pizzaCounter++;
    });

  }
  void decrementCounter(){
  if(pizzaCounter > 0){
    setState(() {
      pizzaCounter--;
    });
  }
}
void incrementPoulet() {
  setState(() {
    pouletCounter++;
  });
}

void decrementPoulet() {
  if (pouletCounter > 0) {
    setState(() {
      pouletCounter--;
    });
  }
}

void incrementPoisson() {
  setState(() {
    poissonCounter++;
  });
}

void decrementPoisson() {
  if (poissonCounter > 0) {
    setState(() {
      poissonCounter--;
    });
  }
}

void incrementBrochette() {
  setState(() {
    brochetteCounter++;
  });
}

void decrementBrochette() {
  if (brochetteCounter > 0) {
    setState(() {
      brochetteCounter--;
    });
  }
}

void incrementFrites() {
  setState(() {
    fritesCounter++;
  });
}

void decrementFrites() {
  if (fritesCounter > 0) {
    setState(() {
      fritesCounter--;
    });
  }
}

void incrementSpaghetti() {
  setState(() {
    spaghettiCounter++;
  });
}

void decrementSpaghetti() {
  if (spaghettiCounter > 0) {
    setState(() {
      spaghettiCounter--;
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
          actions: [
  IconButton(
    onPressed: () {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(" Panier"),
            content: Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    if (pizzaCounter > 0)
      Text("Pizza × $pizzaCounter = ${pizzaCounter * 2000} FCFA"),

    if (shawarmaCounter > 0)
      Text("Shawarma × $shawarmaCounter = ${shawarmaCounter * 2500} FCFA"),

    if (tacosCounter > 0)
      Text("Tacos × $tacosCounter = ${tacosCounter * 2500} FCFA"),

    if (thiepCounter > 0)
      Text("Thiep × $thiepCounter = ${thiepCounter * 10000} FCFA"),

    if (hamburgerCounter > 0)
      Text("Hamburger × $hamburgerCounter = ${hamburgerCounter * 2000} FCFA"),
    
    if (pouletCounter > 0)
  Text("Poulet braisé × $pouletCounter = ${pouletCounter * 5000} FCFA"),

if (poissonCounter > 0)
  Text("Poisson braisé × $poissonCounter = ${poissonCounter * 6000} FCFA"),

if (brochetteCounter > 0)
  Text("Brochettes × $brochetteCounter = ${brochetteCounter * 3000} FCFA"),

if (fritesCounter > 0)
  Text("Frites × $fritesCounter = ${fritesCounter * 1500} FCFA"),

if (spaghettiCounter > 0)
  Text("Spaghetti × $spaghettiCounter = ${spaghettiCounter * 2500} FCFA"),

    SizedBox(height: 15),

    Text(
      "TOTAL : $totalAchats FCFA",
      style: TextStyle(fontWeight: FontWeight.bold),
    ),
  ],
),
          );
        },
      );
    },
    icon: Row(
      children: [
        Icon(Icons.shopping_cart),
        SizedBox(width: 5),
        Text("$totalArticles"),
      ],
    ),
  ),
],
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
              onPressed: () {
  if (pizzaCounter > 0) {
    setState(() {
      pizzaCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$pizzaCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    pizzaCounter++;
  });
},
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
                  Text("1500 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (shawarmaCounter > 0) {
    setState(() {
      shawarmaCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$shawarmaCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    shawarmaCounter++;
  });
},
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
                  Text("2500 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (tacosCounter > 0) {
    setState(() {
      tacosCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$tacosCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    tacosCounter++;
  });
},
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
                  Text("10000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (thiepCounter > 0) {
    setState(() {
      thiepCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$thiepCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    thiepCounter++;
  });
},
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
                  Text("2000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (hamburgerCounter > 0) {
    setState(() {
      hamburgerCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$hamburgerCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    hamburgerCounter++;
  });
},
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
               child: Image.asset("images/C7.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Poulet",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Poulet braisé"),
                  Text("5000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (pouletCounter > 0) {
    setState(() {
      pouletCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$pouletCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    pouletCounter++;
  });
},
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
               child: Image.asset("images/C8.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Poisson",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Poisson grillé"),
                  Text("6000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (poissonCounter > 0) {
    setState(() {
      poissonCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$poissonCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    poissonCounter++;
  });
},
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
               child: Image.asset("images/C9.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Brochette",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse brochette au poulet"),
                  Text("3000 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (brochetteCounter > 0) {
    setState(() {
      brochetteCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$brochetteCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    brochetteCounter++;
  });
},
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
               child: Image.asset("images/C10.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Frites",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Des délicieuses frites"),
                  Text("1500 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (fritesCounter > 0) {
    setState(() {
      fritesCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$fritesCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    fritesCounter++;
  });
},
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),SizedBox(height: 10),

    Card(
      elevation: 10,
      child: Container(
        height: 100,
        child: Row(
          children: [
            CircleAvatar(
               child: Image.asset("images/C11.jpg"),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Spaghetti",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("Une délicieuse Spaghetti"),
                  Text("2500 FCFA"),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
  if (spaghettiCounter > 0) {
    setState(() {
      spaghettiCounter--;
    });
  }
},
              icon: Icon(Icons.remove),
            ),

            Text("$spaghettiCounter"),

            IconButton(
              onPressed: () {
  setState(() {
    spaghettiCounter++;
  });
},
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ),
    ),
    
  ],
),
bottomNavigationBar: Container(
  padding: EdgeInsets.all(20),
  color: Colors.black,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        "TOTAL :",
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      Text(
        "$totalAchats FCFA",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),
    ) ;
      
  }
}
