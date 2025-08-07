import 'package:firstproject/contactform_screen.dart';
import 'package:flutter/material.dart';

class HobbiesScreen extends StatefulWidget {
  const HobbiesScreen({super.key});

  @override
  State<HobbiesScreen> createState() => _HobbiesScreenState();
}

class _HobbiesScreenState extends State<HobbiesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
            child: const Text(
          'My Interests',
          style: TextStyle(fontWeight: FontWeight.bold),
        )),
        backgroundColor: Color.fromARGB(255, 192, 175, 219),
      ),
      body: Column(
        children: [
          ListTile(
            title: Text('Reading'),
            trailing: Icon(Icons.menu_book), // icon after text
          ),
          ListTile(
            title: Text('Gaming'),
            trailing: Icon(Icons.videogame_asset),
          ),
          ListTile(
            title: Text('Cooking'),
            trailing: Icon(Icons.restaurant_menu),
          ),
          ListTile(
            title: Text('Drawing'),
            trailing: Icon(Icons.brush),
          ),
          ListTile(
            title: Text('Yoga'),
            trailing: Icon(Icons.self_improvement),
          ),
          SizedBox(
            height: 80,
          ),
          GestureDetector(
            onTap: () {
              // Handle next button tap

              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => ContactformScreen()));
            },
            child: Container(
              height: 50,
              width: 200,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 192, 175, 219),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                  child: Text(
                'Next',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              )),
            ),
          )
        ],
      ),
    );
  }
}
