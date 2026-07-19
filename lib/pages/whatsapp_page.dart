import 'package:flutter/material.dart';

class WhatsAppPage extends StatefulWidget {
  const WhatsAppPage({super.key});

  @override
  State<WhatsAppPage> createState() => _WhatsAppPageState();
}

class _WhatsAppPageState extends State<WhatsAppPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        foregroundColor: Colors.white,
        title: const Text('WhatsApp'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.camera_alt)),
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          const Center(child: Text('Camera')),
          ListView.builder(
            itemCount: dummyChats.length,
            itemBuilder: (context, index) {
              final chat = dummyChats[index];
              return ListTile(
                leading: CircleAvatar(
                  radius: 25.0,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: chat.foto.isNotEmpty
                      ? NetworkImage(chat.foto)
                      : null,
                  child: chat.foto.isEmpty ? const Icon(Icons.person) : null,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      chat.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      chat.jam,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                subtitle: Row(
                  children: [
                    if (chat.status == 'read')
                      const Icon(Icons.done_all, color: Colors.blue, size: 16)
                    else if (chat.status == 'delivered')
                      const Icon(Icons.done_all, color: Colors.grey, size: 16)
                    else if (chat.status == 'pending')
                      const Icon(Icons.done, color: Colors.grey, size: 16),
                    if (chat.status.isNotEmpty) const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        chat.pesanText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const Center(child: Text('Status')),
          const Center(child: Text('Calls')),
        ],
      ),
    );
  }
}

class Chats {
  final String foto;
  final String nama;
  final String pesanText;
  final String status; // read, pending, delivered
  final String jam;

  Chats({
    required this.foto,
    required this.nama,
    required this.pesanText,
    required this.status,
    required this.jam,
  });
}

final List<Chats> dummyChats = [
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/1.jpg',
    nama: 'Lionel Messi',
    pesanText: 'Vamos Argentina!',
    status: '',
    jam: '19:35',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/2.jpg',
    nama: 'Cristiano Ronaldo',
    pesanText: 'Siuuuu!',
    status: 'read',
    jam: '17:23',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/3.jpg',
    nama: 'Neymar Jr',
    pesanText: 'Training at 10 AM',
    status: 'read',
    jam: '16:15',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/4.jpg',
    nama: 'Kylian Mbappe',
    pesanText: 'See you in Madrid',
    status: 'read',
    jam: '14:05',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/5.jpg',
    nama: 'Erling Haaland',
    pesanText: 'Another hat-trick 🔥',
    status: 'delivered',
    jam: '12:46',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/6.jpg',
    nama: 'Kevin De Bruyne',
    pesanText: 'Great assist today',
    status: 'delivered',
    jam: '11:35',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/7.jpg',
    nama: 'Luka Modric',
    pesanText: 'Hala Madrid!',
    status: 'read',
    jam: 'Kemarin',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/8.jpg',
    nama: 'Mohamed Salah',
    pesanText: 'YNWA',
    status: 'pending',
    jam: 'Kemarin',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/9.jpg',
    nama: 'Virgil van Dijk',
    pesanText: 'Clean sheet 💪',
    status: 'delivered',
    jam: 'Senin',
  ),
  Chats(
    foto: 'https://randomuser.me/api/portraits/men/10.jpg',
    nama: 'Son Heung-min',
    pesanText: 'Come on you Spurs',
    status: 'read',
    jam: 'Minggu',
  ),
];
