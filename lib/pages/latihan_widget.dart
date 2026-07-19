import 'package:flutter/material.dart';

class LatihanKedua extends StatefulWidget {
  const LatihanKedua({super.key});
  @override
  LatihanKeduaState createState() => LatihanKeduaState();
}

class LatihanKeduaState extends State<LatihanKedua> {
  int nomor = 0;

  // Task 2.a: Tambah Bilangan +1
  void tekanTombolTambah() {
    setState(() {
      nomor = nomor + 1;
    });
  }

  // Task 2.a: Kurangi Bilangan -1
  void tekanTombolKurang() {
    setState(() {
      nomor = nomor - 1;
    });
  }

  // Task 2.a: Delete / Reset ke 0
  void tekanTombolDelete() {
    setState(() {
      nomor = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Statefull Widget',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.blue[700],
          elevation: 4,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Tampilan angka
              Container(
                padding: EdgeInsets.all(30.0),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue[200]!, width: 2),
                ),
                child: Text(
                  nomor.toString(),
                  style: TextStyle(
                    fontSize: 80.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
              ),
              SizedBox(height: 40.0),

              // Tombol + Tambah Bilangan
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding:
                      EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 24,
                ),
                label: Text(
                  '+ Tambah Bilangan',
                  style: TextStyle(
                    fontSize: 18.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: tekanTombolTambah,
              ),
              SizedBox(height: 15.0),

              // Tombol - Kurangi Bilangan
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[700],
                  padding:
                      EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(
                  Icons.remove,
                  color: Colors.white,
                  size: 24,
                ),
                label: Text(
                  '- Kurangi Bilangan',
                  style: TextStyle(
                    fontSize: 18.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: tekanTombolKurang,
              ),
              SizedBox(height: 15.0),

              // Tombol Delete / Reset ke 0
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[700],
                  padding:
                      EdgeInsets.symmetric(horizontal: 30.0, vertical: 15.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(
                  Icons.delete,
                  color: Colors.white,
                  size: 24,
                ),
                label: Text(
                  'Delete Bilangan',
                  style: TextStyle(
                    fontSize: 18.0,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: tekanTombolDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
