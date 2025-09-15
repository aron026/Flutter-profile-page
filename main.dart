import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());

}

class MyApp extends StatelessWidget {
  @override

  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
          primarySwatch: Colors.blue
      ), //ThemeData
      home: ProfilePage(),
    ); //MaterialApp
  }
}

class ProfilePage extends StatelessWidget {
  @override

  Widget build (BuildContext context){
    return Scaffold (
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Center(
        child: Column (
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //profile picture

            Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.red,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:Colors.black26,
                        blurRadius: 40,
                        offset: Offset(0, 5),
                      )
                    ]
                ),
                child: ClipOval(
                    child:Image.network(
                      'https://avatars.githubusercontent.com/u/223242055?v=4',
                      width: 200,
                      height:200,
                      fit:BoxFit.cover,
                    )
                )
            ),
            //name

            SizedBox(height: 40),
            Text('BSIT-304',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color:Colors.black87,
              ),
            ),
            SizedBox(height: 9),
            Text('EDI WOW',
              style: TextStyle(
                fontSize: 18,
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 3)
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('BASTA ITO NA TO',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text('Hi My Name Is Pedirck Aron D DelaPeña I Live In Obando, Bulacan, 20 Years Old Current 3rd Year College In Global Reciprocal College',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.left,
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}