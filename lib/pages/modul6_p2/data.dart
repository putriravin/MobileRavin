import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Data {
  // baca data dari smartphone
  static getData() async {
    var prefs = await SharedPreferences.getInstance();
    // shared preferences menggunakan format key value pair
    // pastikan key adalah unik
    var savedData = prefs.getString('ID.NGASTURI.TUTORIAL.PREF');
    // jika nilai masih null, misal saat pertama kali install
    if (savedData == null) {
      savedData = '[]';
    }
    // agar bisa dengan mudah diolah menjadi list atau map dart
    return json.decode(savedData);
  }

  static saveData(data) async {
    var prefs = await SharedPreferences.getInstance();
    // jadi perlu diubah jadi string dengan format json
    prefs.setString('ID.NGASTURI.TUTORIAL.PREF', json.encode(data));
  }
}
