import 'package:flutter/material.dart';

class ContactformScreen extends StatefulWidget {
  const ContactformScreen({super.key});

  @override
  State<ContactformScreen> createState() => _ContactformScreenState();
}

class _ContactformScreenState extends State<ContactformScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(
              child: const Text(
            'Contact me',
            style: TextStyle(fontWeight: FontWeight.bold),
          )),
          backgroundColor: Color.fromARGB(255, 192, 175, 219),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: TextEditingController(),
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'Full name',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: TextEditingController(),
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'Email',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: TextEditingController(),
                maxLines: 8,
                minLines: 4,
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  hintText: 'Your message',
                  filled: true,
                  fillColor: Colors.grey.withOpacity(0.3),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                // Handle message button tap
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('"Thank you for reaching out!”')),
                );
              },
              child: Container(
                height: 30,
                width: 90,
                decoration: BoxDecoration(
                    color: Color.fromARGB(255, 192, 175, 219),
                    borderRadius: BorderRadius.circular(10)),
                child: Center(
                    child: Text(
                  'Message',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                )),
              ),
            )
          ],
        ));
  }
}
