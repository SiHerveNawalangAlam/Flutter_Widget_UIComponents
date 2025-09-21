import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Edited ListView',
      home: MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Profile"), backgroundColor: Colors.blue),
      body: ListView(
        children: <Widget>[
          // Profile picture
          Container(
            margin: EdgeInsets.all(20),
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white, size: 60),
            ),
          ),

          // Name
          Container(
            margin: EdgeInsets.all(10),
            child: Text(
              'Jerve Gwapo',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),

          // About text
          Container(
            margin: EdgeInsets.all(20),
            child: Text(
              "Practice kay gwapo. di pagyud mo gana ang flutter nako sir sa flutlab rako nag himo",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),

          // Simple buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: () {}, child: Text('Follow')),
              ElevatedButton(onPressed: () {}, child: Text('Message')),
            ],
          ),

          // Some spacing
          SizedBox(height: 30),

          // Additional info
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.blue[100],
            child: Column(
              children: [
                Text(
                  'My Interests',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text('• Mobile App Development'),
                Text('• UI/UX Design'),
                Text('• Photography'),
                Text('• Reading Books'),
              ],
            ),
          ),
        ],
      ),

      // Simple floating action button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
