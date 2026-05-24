import 'package:flutter/material.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child:
      SafeArea(
        child:
      Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(

                height: 75,
                width: 320,
                child:
                  Center(
                      child:  Text("Home",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30
                        
                      )
                        ,)
                  ),
              ),

              Expanded(
                  child:
              Icon(Icons.notification_add,
                size: 35,
             )
              )
            ],
          ),
          SizedBox(height: 15,),


         Padding(
           padding:  EdgeInsets.symmetric(horizontal: 30),
          child:
          TextField(

            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey[50],

              prefixIcon: Icon(Icons.search, size: 40,),
              labelText: "Seraach here",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    topLeft:
                  Radius.circular(15),
                    bottomLeft: Radius.circular(15)
                  ),

              )

            )
            ),
          ),



          SizedBox(height: 15,),
          Container(
            height: 180,
            width: 360,
            decoration: BoxDecoration(
              color: Colors.green[900],
              borderRadius: BorderRadius.all(
                  Radius.circular(20))

            ),
            child: Column(
              children: [
                Padding(
                    padding:
                    EdgeInsets.only(top: 20,),
                ),

                Row(

                  children: [
                    SizedBox(
                      width: 30,
                    ),

                    Text("Delevry at your home!",
                      style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    ),

                    Expanded(
                        child:
                        Align(
                          alignment: Alignment.centerRight,
                            child:
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 30,
                      color: Colors.white
                      ,)
                    ),
                    ),

                  ],

                ),

                SizedBox(
                  height: 15,
                ),

                SizedBox(
                  height: 40,
                  width: 300,

                  child:
                  Text("Best food ever text before",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.white,

                  ),
                  ),
                ),

               SizedBox(height: 15,),
                
               SizedBox(
                   width: 200,

                 child: Container(
                   decoration: BoxDecoration(
                     color: Colors.white,
                     borderRadius: BorderRadius.all(Radius.circular(10))

                   ),
                   child: Text("Show more! ",
                   style: TextStyle(
                     fontSize: 22,
                     fontWeight: FontWeight.bold
                   ),
                     ),
                 ),
               ),


              ],
            ),
          ),

          SizedBox(height: 20,),

        SingleChildScrollView( child:
          Container(
            height: 180,
            width: 360,
            decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.all(
                    Radius.circular(20))

            ),
            child:
              Row(
              
              children: [
                Padding(
                    padding: EdgeInsets.all(16),
                child:

                Column(
                  children: [
                    Text(
                      "Chicken Teriyaki",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),


                    SizedBox(height: 10),
                    Text(
                      "Discount 25%",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),

                    SizedBox(height: 25),

                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: Text(
                        "Order Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,

                        ),
                      ),
                    ),

                  ],
                )
                ),

                // Partie droite — image
                ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20),
                  ),
                  child: Image.asset(
                    "assets/images/img_13.jpg",
                    width: 130,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),

              ],
            )

          ),
        ),

          SizedBox(height: 15,),

          Padding(
              padding: EdgeInsets.only(left: 30, top: 15),
              child:


              Row(
                children: [
                  Text("Top of week", style:
                    TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22
                    ),)
                ],
              )
          ),

          SizedBox(
            height: 15,
          ),



          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child:  Row(


              children: [
                Padding(padding:
                EdgeInsets.only(top: 20, left: 20),
                child:
                    Column(

                      children: [

                        Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                 boxShadow: [
                BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                ),

                     ],


                  ),

                  child:

                  Image.asset("assets/images/img_12.png"),
                  
                ),

              ]
                    )
                ),

                SizedBox(width: 15,),

                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 8,
                      ),

                    ],


                  ),

                  child: Image.asset("assets/images/img_13.jpg"),
                ),

                SizedBox(width: 15,),

                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 8,
                      ),

                    ],


                  ),

                  child: Image.asset("assets/images/img_13.jpg"),
                ),




              ],
            ),


          ),


          SizedBox(height: 15,),



          Text("Good food levery!"),
          Text("Good food levery!"),
          Text("Good food levery!"),
          Text("Good food levery!"),
          Text("Good food levery!"),
          Text("Good food levery!"),
          
          
          
          IconButton(onPressed: (){
            Navigator.pushNamed(context, '/produits');
          }, icon: Icon(Icons.arrow_forward_ios)),




        ],
      )

        ,)
      )

    );
  }
}
