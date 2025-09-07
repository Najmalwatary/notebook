import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("الرئيسية",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 30),
        ),
        centerTitle: true,
        actions: [
          Padding(
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.search, size:40, color: Colors.white,)
          )
        ],
      ),
      drawer: Drawer(),
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.red,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.amberAccent,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          currentIndex: 1,
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "الاعدادات"),
            BottomNavigationBarItem(icon: Icon(Icons.call), label: "الاتصال"),
          ]),
      floatingActionButton: FloatingActionButton.extended(
          backgroundColor: Colors.red,
          icon: Icon(Icons.add,color: Colors.white,),
          label: Text("add",style: TextStyle(color: Colors.white),),
          onPressed:(){
            print("Hello Flutter");
    },
    ),
      
    ),
  );
  }
}