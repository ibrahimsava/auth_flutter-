import 'package:flutter/material.dart';


class Log extends StatefulWidget {
  const Log({super.key});

  @override
  State<Log> createState() => _LogState();
}

class _LogState extends State<Log> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

                Stack(
                    children: [

                 Container(
                   child: Image.asset('assets/images/img_7.png',
                   width: 201,
                   height: 201,
                   fit: BoxFit.cover,),
                     ),

                      Positioned(
                        top: 20,
                        left: 20,
                        child: Text("9:45 pm",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      Container(
                        child: Image.asset("assets/images/img_8.png",
                        width: double.infinity,
                        height: 400,
                        fit: BoxFit.cover,),
                      ),

                     Positioned(
                          top: 170,
                          left: 120,
                         child: Container(
                         child: Image.asset("assets/images/img_9.png",
                         )
                         )

                      ),
                      Positioned(
                          top: 170,
                          left: 120,
                          child: Container(
                              child: Image.asset("assets/images/img_10.png",
                              )
                          )

                      ),
                      
                     Positioned(
                       top: 365,
                         left: 150,
                         child: Text("Welcome miss",
                           style: TextStyle(
                             fontSize: 22,
                             fontWeight: FontWeight.bold,
                           ),
                         )
                     )


                ]
                ),
                 ElevatedButton(
                     onPressed: (){
                       Navigator.pop(context, '/');
                     },
                     child: Text("CLICK"))
              ],
            )
          )
      ),
    );
  }
}
