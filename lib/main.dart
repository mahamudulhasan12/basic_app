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
      theme: ThemeData(primarySwatch: Colors.blue),
      darkTheme: ThemeData(primarySwatch: Colors.brown),
      color: Colors.blue,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  MySnackBar(message,context){
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text("Android Devloper",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
          
        ),),
        titleSpacing: 50,
        centerTitle: false,
        backgroundColor: Colors.amber,
        toolbarHeight: 60,
        toolbarOpacity: 1,
        elevation: 0,
        actions: [
          IconButton(onPressed: (){MySnackBar("I am Home Action Baton", context);}, icon: Icon(Icons.home)),
          IconButton(onPressed: (){MySnackBar("App Setting ", context);}, icon: Icon(Icons.settings)),
          IconButton(onPressed: (){MySnackBar("About search ", context);}, icon: Icon(Icons.search)),
          
         
          


        ],

      ),
      floatingActionButton: FloatingActionButton(
        elevation: 10,
        child: Icon(Icons.add),
        backgroundColor: Colors.amber,
        onPressed: (){
          MySnackBar("FloatingAction Button", context);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.comment),label: "Comment"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
          
        ],
        onTap: (int index){
          if(index == 0){
            MySnackBar("Home Action Bottom",context);

          }
          else if(index == 1){
            MySnackBar("Comment action Bottom",context);

          }
          else{
            MySnackBar("profile action bottom",context);

          }
        },
      ),
    );
  }
}