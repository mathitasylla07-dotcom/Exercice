import 'package:firstapp/Pages/myhomePage.dart';
import 'package:flutter/material.dart';

class Loginpages extends StatefulWidget {
  const Loginpages({super.key});

  @override
  State<Loginpages> createState() => _LoginpagesState();
}

class _LoginpagesState extends State<Loginpages> {
  final usercontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  FocusNode userfocus = FocusNode();
  FocusNode passwordfocus = FocusNode();
  var  showPassword = true ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Center(
            child: Icon(Icons.person , size: 100,),
          ), SizedBox(height: 20,),
          Padding(
            padding:EdgeInsets.all(15),
            child: TextField(
              controller: usercontroller,
              focusNode: userfocus,
              decoration: InputDecoration(
                label: Text("Username"),
                hintText: "Votre nom d'utulisation",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            ),SizedBox(height: 20,),
          Padding(
            padding:EdgeInsets.all(15),
            child: TextField(
              controller: passwordcontroller,
              focusNode: passwordfocus,
              obscureText: showPassword,
              decoration: InputDecoration(
                suffixIcon:InkWell(
                    onTap: (){
                      showPassword = !showPassword;
                      setState(() { });
                    },
                    child: Icon( 
                    showPassword ? Icons.visibility_off
                    :Icons.visibility)),
                label: Text("Password"),
                hintText: "Votre mot de passe",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            ), SizedBox(height: 20,),
            ElevatedButton(onPressed: () {
              if(usercontroller.text.isEmpty){
                userfocus.requestFocus();
              }
              else if(passwordcontroller.text.isEmpty){
                passwordfocus.requestFocus();
              }
              else if((usercontroller.text == "3II" ||
                             usercontroller.text == "Adama" ||
                             usercontroller.text == "Moussa" ||
                             usercontroller.text == "Issa") &&
                            passwordcontroller.text == "SupM@2026"){
                              Navigator.of(context).push(
                       MaterialPageRoute<void>(
                    builder: (context) => MyHomePage(title: "Bonjour ${usercontroller.text}"),
                     ),
                  );
                            }
                            else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content:Text("Le login est incorrecte"),
                                backgroundColor: Colors.red,
                           ));
                            }

           
},
child: Text("Connexion"),
)
        ],
      ),
    );
  }
}