import 'package:flutter/material.dart';

class LuasSegitiga extends StatefulWidget {
  const LuasSegitiga({super.key});
  @override
  LuasSegitigaState createState() => LuasSegitigaState();
}

class LuasSegitigaState extends State<LuasSegitiga> {
  TextEditingController alasController = TextEditingController();
  TextEditingController tinggiController = TextEditingController();

  String nilaiAlas = '';
  String nilaiTinggi = '';
  double hasil = 0;
  bool sudahHitung = false;

  @override
  void dispose() {
    alasController.dispose();
    tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Luas Segitiga',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.green[700],
          elevation: 4,
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height: 20),

                  // Spacer untuk layout
                  SizedBox(height: 10),

                  // Rumus
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green[300]!),
                    ),
                    child: Text(
                      'Rumus: L = ½ × alas × tinggi',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Input Alas
                  TextFormField(
                    onChanged: (text) {
                      setState(() {
                        nilaiAlas = text;
                      });
                    },
                    controller: alasController,
                    keyboardType:
                        TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      icon: Icon(Icons.straighten, color: Colors.green),
                      labelText: 'Alas (cm) *',
                      labelStyle: TextStyle(color: Colors.green),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.green),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Input Tinggi
                  TextFormField(
                    onChanged: (text) {
                      setState(() {
                        nilaiTinggi = text;
                      });
                    },
                    controller: tinggiController,
                    keyboardType:
                        TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      icon: Icon(Icons.height, color: Colors.green),
                      labelText: 'Tinggi (cm) *',
                      labelStyle: TextStyle(color: Colors.green),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.green),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  // Hasil
                  if (sudahHitung)
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.green[700],
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withValues(alpha: 0.3),
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Luas Segitiga:',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            '${hasil.toStringAsFixed(2)} cm²',
                            style: TextStyle(
                              fontSize: 36.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (sudahHitung) SizedBox(height: 20),

                  // Tombol HITUNG
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      padding: EdgeInsets.symmetric(
                          horizontal: 40.0, vertical: 15.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: Icon(
                      Icons.calculate,
                      color: Colors.white,
                    ),
                    label: Text(
                      'HITUNG',
                      style: TextStyle(
                        fontSize: 20.0,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: () {
                      if (nilaiAlas.isEmpty || nilaiTinggi.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Masukkan nilai alas dan tinggi!'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      setState(() {
                        double a = double.parse(nilaiAlas);
                        double t = double.parse(nilaiTinggi);
                        hasil = 0.5 * a * t;
                        sudahHitung = true;
                      });
                    },
                  ),
                  SizedBox(height: 10),

                  // Tombol Reset
                  TextButton.icon(
                    icon: Icon(Icons.refresh, color: Colors.grey[700]),
                    label: Text(
                      'Reset',
                      style: TextStyle(color: Colors.grey[700], fontSize: 16),
                    ),
                    onPressed: () {
                      setState(() {
                        alasController.clear();
                        tinggiController.clear();
                        nilaiAlas = '';
                        nilaiTinggi = '';
                        hasil = 0;
                        sudahHitung = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Custom painter untuk gambar segitiga
class SegitigaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green[300]!
      ..style = PaintingStyle.fill;

    final paintBorder = Paint()
      ..color = Colors.green[700]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    // Gambar segitiga
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, paintBorder);

    // Label alas
    final textPainterAlas = TextPainter(
      text: TextSpan(
        text: 'alas',
        style: TextStyle(color: Colors.green[800], fontSize: 14),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainterAlas.layout();
    textPainterAlas.paint(
        canvas, Offset(size.width / 2 - 15, size.height + 5));

    // Label tinggi - garis putus-putus
    final paintDash = Paint()
      ..color = Colors.green[600]!
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Garis tinggi
    canvas.drawLine(
      Offset(size.width / 2, 5),
      Offset(size.width / 2, size.height - 2),
      paintDash,
    );

    // Label tinggi
    final textPainterTinggi = TextPainter(
      text: TextSpan(
        text: 't',
        style: TextStyle(color: Colors.green[800], fontSize: 14),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainterTinggi.layout();
    textPainterTinggi.paint(
        canvas, Offset(size.width / 2 + 5, size.height / 2 - 10));
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
