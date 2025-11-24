import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Message Card App',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: HomePage(),
    );
  } 
  }

  class HomePage extends StatefulWidget {
    const HomePage({super.key});
    @override
    State<HomePage> createState() => _HomePageState();
  }
  
  class _HomePageState extends State<HomePage> {
    TextEditingController controller = TextEditingController(); 
    String message = "";
    Color themeColor = Colors.red;

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: themeColor,
          title: Text("Message Card App"),
        ),
        body: ListView(
          children: [
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: Container(
                width: 400.0,
                height: 260.0,
                color: themeColor,
                child: Center(
                  child: Text(message,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: "cursive",
                  )
                  ),
                  ),
                )
              ),
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: TextField(
                  controller: controller,
                  maxLength: 30,
                  onChanged:(String newValue){
                    // print(newValue);
                    setState(() {
                      message=newValue;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 2.0,
                        color: themeColor,
                      )
                    ),
                    prefixIcon: Icon(
                      Icons.edit,
                      color: themeColor,
                      ),
                    hintText: "Your Message",
                    helperText: "You can write your message here",
                  ),
                ),
              ),
             Padding(
               padding:  EdgeInsets.all(8.0),
               child: ElevatedButton(
                  onPressed: () {
                    controller.clear();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor,
                  ),
                   child: Text("Clear the text", 
                  style: TextStyle(color: Colors.white),
                  ),
                ),
             ),
             Card(
              child: Padding(
                padding:  EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                   InkWell(
                    onTap: () {
                      setState(() {
                        themeColor=Colors.red;
                      });
                    },
                     child:  CircleAvatar(
                      backgroundColor: Colors.red,
                    ),
                   ),
                    InkWell(
                    onTap: () {
                      setState(() {
                        themeColor=Colors.blue;
                      });
                    },
                     child:  CircleAvatar(
                      backgroundColor: Colors.blue,
                    ),
                   ),
                    InkWell(
                    onTap: () {
                     setState(() {
                        themeColor=Colors.green;
                      });
                    },
                     child:  CircleAvatar(
                      backgroundColor: Colors.green,
                    ),
                   ),
                   InkWell(
                    onTap: () {
                      setState(() {
                        themeColor=Colors.orange;
                      });
                    },
                     child:  CircleAvatar(
                      backgroundColor: Colors.orange,
                    ),
                   ),
                  ],
                ),
              ),
             )
          ],
        )
        
        
      );
    }
}
