import 'package:authentification_project/login_page.dart';
import 'package:authentification_project/register_page.dart';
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, "/home");
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.green,
            size: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body:
        SafeArea(
            child:  SingleChildScrollView(
              child:

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  
                    children: [

                Padding(padding:
                EdgeInsets.only(left: 120),
                  child: Text("Menu", style:
                    TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    )
                    ,)
                  ,),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Icon(Icons.notification_add,
                        size: 30,),
                      )
          
               ]
                    
                ),

                SizedBox(
                  height: 20,
                ),

                Padding(
                    padding:
                    EdgeInsets.only(left: 25),
                      child:
                    Text("Special Food for you !",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.greenAccent[400]

                    )
                      ,)
                ),

                SizedBox(height: 20,),


               Padding(padding:
               EdgeInsets.only(left: 20),
                 child:
                 Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 20),
                    child:
                    TextField(

                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.blueGrey[50],
                    labelText: "Search here!",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.
                      all(Radius.circular(15))

                    )


                  ),
                )
                     ),),

                SizedBox(height: 25,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [

                    Text("All"),
                    Text("Chicken", style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,

                    ),),
                    Text("Foutou"),
                    Text("Shandwish"),

                  ],
                ),



               Row(
                   children: [
                 Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                            padding: EdgeInsets.only(top: 20, left: 20),
                           child:  Container(
                          height: 200,
                          width: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                          ),
                          child: ClipRRect(
                            child:
                          Image.asset("assets/images/img_13.jpg",
                          fit: BoxFit.cover,
                          ),
                          )
                        ),
                        ),
                        SizedBox(height: 5,),

                        Padding(
                          padding: EdgeInsets.only(top: 10, left: 20),
                         child:
                        Text("Meilleur Pizza",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(top: 5, left: 20),
                          child:
                          Text("150 Euro",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          )
                            ,),
                        )



                      ],


                    )

                  ],
                ),

                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 20, left: 20),
                          child:  Container(
                              height: 200,
                              width: 180,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(20)),
                              ),
                              child: ClipRRect(
                                child:
                                Image.asset("assets/images/img_13.jpg",
                                  fit: BoxFit.cover,
                                ),
                              )
                          ),
                        ),
                        SizedBox(height: 5,),

                        Padding(
                          padding: EdgeInsets.only(top: 10, left: 20),
                          child:
                          Text("Meilleur Pizza",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(top: 5, left: 20),
                          child:
                          Text("150 Euro",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            )
                            ,),
                        )



                      ],


                    )

                  ],
                ),
                   ]
               ),


                Row(
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 20, left: 20),
                                child:  Container(
                                    height: 200,
                                    width: 180,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(20)),
                                    ),
                                    child: ClipRRect(
                                      child:
                                      Image.asset("assets/images/img_13.jpg",
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                ),
                              ),
                              SizedBox(height: 5,),

                              Padding(
                                padding: EdgeInsets.only(top: 10, left: 20),
                                child:
                                Text("Meilleur Pizza",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),

                              Padding(
                                padding: EdgeInsets.only(top: 5, left: 20),
                                child:
                                Text("150 Euro",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  )
                                  ,),
                              )



                            ],


                          )

                        ],
                      ),

                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 20, left: 20),
                                child:  Container(
                                    height: 200,
                                    width: 180,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(Radius.circular(20)),
                                    ),
                                    child: ClipRRect(
                                      child:
                                      Image.asset("assets/images/img_13.jpg",
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                ),
                              ),
                              SizedBox(height: 5,),

                              Padding(
                                padding: EdgeInsets.only(top: 10, left: 20),
                                child:
                                Text("Meilleur Pizza",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),

                              Padding(
                                padding: EdgeInsets.only(top: 5, left: 20),
                                child:
                                Text("150 Euro",
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  )
                                  ,),
                              )



                            ],


                          )

                        ],
                      ),
                    ]
                ),
                
              ],
            )

            )
        ),
      
      bottomNavigationBar: NavigationBar(

        onDestinationSelected: (int index) {
          if (index == 0) Navigator.pushNamed(context, "/produits");
          if (index == 1) Navigator.pushNamed(context, "/produits");
          if (index == 2) Navigator.pushNamed(context, "/log");
        },

        destinations:
      const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home,
              color: Colors.green),
            label: 'Accueil',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_border),
          selectedIcon: Icon(Icons.favorite,
              color: Colors.green),
          label: 'Favoris',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person,
              color: Colors.green),
            label: 'Profil',
            ),
      ]
        ,),

    );
  }
}
