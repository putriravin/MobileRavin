import 'package:flutter/material.dart';

class LatihanTabBar extends StatelessWidget {
  const LatihanTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.directions_car)),
                Tab(icon: Icon(Icons.directions_transit)),
                Tab(icon: Icon(Icons.directions_bike)),
                Tab(
                  child: Text('All'),
                ),
              ],
            ),
            title: const Text('Latihan AppBar'),
          ),
          body: TabBarView(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(5.0, 10.0, 5.0, 0.0),
                child: const Column(
                  children: [
                    Icon(Icons.directions_car, size: 100),
                    Text('Mobil', style: TextStyle(fontSize: 30))
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(5.0, 10.0, 5.0, 0.0),
                child: const Column(
                  children: [
                    Icon(Icons.directions_transit, size: 100),
                    Text('Kereta Api', style: TextStyle(fontSize: 30))
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(5.0, 10.0, 5.0, 0.0),
                child: const Column(
                  children: [
                    Icon(Icons.directions_bike, size: 100),
                    Text('Sepeda', style: TextStyle(fontSize: 30))
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: trans.length,
                  itemBuilder: (context, index) {
                    var row_trans = trans[index];
                    return Padding(
                      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(row_trans.foto, size: 70),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          row_trans.nama,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(row_trans.deskripsi)
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                ],
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              if (row_trans.isLike == true) ...[
                                const Icon(Icons.favorite, color: Colors.red)
                              ] else ...[
                                Icon(Icons.favorite, color: Colors.grey[300])
                              ]
                            ],
                          )
                        ],
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Transports {
  final IconData foto;
  final String nama;
  final String deskripsi;
  final bool isLike;

  Transports({
    required this.foto,
    required this.nama,
    required this.deskripsi,
    required this.isLike,
  });
}

// Data Dummy Transport
var trans = [
  Transports(
    foto: Icons.directions_car,
    nama: 'Mobil Sedan',
    deskripsi: 'Kendaraan Roda Empat',
    isLike: true,
  ),
  Transports(
    foto: Icons.directions_transit,
    nama: 'Kereta Api',
    deskripsi: 'Angkutan Gerbong dengan Rel',
    isLike: false,
  ),
  Transports(
    foto: Icons.directions_bike,
    nama: 'Sepeda Motor',
    deskripsi: 'Kedaraan roda dua pribadi',
    isLike: true,
  ),
  Transports(
    foto: Icons.directions_boat,
    nama: 'Speed Boat',
    deskripsi: 'Perahu Mesin Jet',
    isLike: false,
  ),
  Transports(
    foto: Icons.directions_boat,
    nama: 'Kapal Ferry',
    deskripsi: 'Perahu Besar Mesin Besar',
    isLike: true,
  ),
  Transports(
    foto: Icons.directions_boat,
    nama: 'Sampan Kayu',
    deskripsi: 'Perahu Dayung Apung',
    isLike: false,
  ),
  Transports(
    foto: Icons.directions_bus,
    nama: 'Mobil Bus',
    deskripsi: 'Mobil Bus Besar',
    isLike: true,
  ),
  Transports(
    foto: Icons.directions_bike,
    nama: 'Sepeda',
    deskripsi: 'Kedaraan roda dua pribadi',
    isLike: false,
  ),
  Transports(
    foto: Icons.shopping_cart,
    nama: 'Troli',
    deskripsi: 'Pengangkutan Barang Sorong',
    isLike: false,
  ),
];
