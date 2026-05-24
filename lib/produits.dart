import 'package:flutter/material.dart';


class Produits extends StatefulWidget {
  const Produits({super.key});

  @override
  State<Produits> createState() => _ProduitsState();
}

class _ProduitsState extends State<Produits> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView( child:
        SafeArea(child:
            Column(
              children: [
                IconButton(onPressed: (){
                  Navigator.pushNamed(context, "/home");

                }, icon: Icon(Icons.arrow_back_ios, color: Colors.green, size: 30,))
              ],
            )
        ),)
    );
  }
}
