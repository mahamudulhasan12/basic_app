import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      darkTheme: ThemeData(primarySwatch: Colors.blue),
      color: Colors.deepPurpleAccent,
      home: HomePage(),

    );
  }
}
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: Text("Android Developer",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,

        ),),
        actions: [

          TextButton(onPressed: (){}, child: Text("About",textDirection: TextDirection.ltr,)),
          IconButton(onPressed: (){}, icon: Icon(Icons.home)),
        ],
      ),
      body: Body(),

    );
  }
}
class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      
      body: Center(child: Text("W",style: TextStyle(
        fontSize: 80,
        fontWeight: FontWeight.bold,
        color: Colors.deepPurpleAccent,
        
      ),),),
      
      floatingActionButton: TextButton(onPressed: (){}, child: Icon(Icons.add)),
      bottomSheet: Title(color: Colors.deepPurple, child: Text("powered by Mahamudul Hasan",style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Colors.cyan,
        
        

      ),),),
      backgroundColor:Colors.white,
      
    
      
    );
  }
}




