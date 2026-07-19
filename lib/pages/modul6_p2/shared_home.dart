import 'package:flutter/material.dart';
import 'insert.dart';
import 'data.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var savedData = [];

  getSavedData() async {
    var data = await Data.getData();
    setState(() {
      savedData = data;
    });
  }

  @override
  void initState() {
    super.initState();
    getSavedData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Insert(index: null, value: null)
                )
              ).then((value) {
                getSavedData();
              });
            },
            child: const Text(
              'ADD',
              style: TextStyle(color: Colors.white),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: ListView.builder(
          itemCount: savedData.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(savedData[index]['name']),
              subtitle: Text('${savedData[index]['address']} ${savedData[index]['phone']}'),
              contentPadding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Insert(
                      index: index,
                      value: savedData[index]
                    )
                  )
                ).then((value) {
                  getSavedData();
                });
              },
            );
          }
        ),
      ),
    );
  }
}
