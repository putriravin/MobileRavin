import 'package:flutter/material.dart';

class GojekPage extends StatelessWidget {
  const GojekPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Image.asset(
          'assets/logo/white.png', // Assuming white logo for green app bar
          height: 28,
        ),
        backgroundColor: const Color(0xFF00AA13), // Gojek green
        foregroundColor: Colors.white,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GoPay Section
            _buildGopaySection(context),

            const SizedBox(height: 8),

            // Gojek Menu Section
            _buildGojekMenuSection(context),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // ============ GOPAY SECTION ============
  Widget _buildGopaySection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00AA13), Color(0xFF008F10)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00AA13).withValues(alpha: 0.4),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // GoPay Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset('assets/logo/gopay-blue-white.png', height: 18),
                ],
              ),
              const Icon(Icons.chevron_right, color: Colors.white70),
            ],
          ),

          const SizedBox(height: 12),

          // Balance
          const Text(
            'Rp 999.000',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),
          const Text(
            'Saldo GoPay',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),

          const SizedBox(height: 16),

          // GoPay Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildGopayAction('assets/icon/pay.png', 'Bayar'),
              _buildGopayAction('assets/icon/topup.png', 'Top Up'),
              _buildGopayAction('assets/icon/nearby.png', 'Eksplor'),
              _buildGopayAction('assets/icon/more.png', 'Lainnya'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGopayAction(String imagePath, String label) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(bottom: 8),
          child: Image.asset(imagePath),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ============ GOJEK MENU SECTION ============
  Widget _buildGojekMenuSection(BuildContext context) {
    final List<Map<String, dynamic>> menus = [
      {'icon': 'assets/icon/go-ride.png', 'label': 'GoRide'},
      {'icon': 'assets/icon/go-car.png', 'label': 'GoCar'},
      {'icon': 'assets/icon/go-food.png', 'label': 'GoFood'},
      {'icon': 'assets/icon/go-send.png', 'label': 'GoSend'},
      {'icon': 'assets/icon/go-deals.png', 'label': 'GoDeals'},
      {'icon': 'assets/icon/go-pulsa.png', 'label': 'GoPulsa'},
      {'icon': 'assets/icon/go-bluebird.png', 'label': 'GoBluebird'},
      {'icon': 'assets/icon/go-more.png', 'label': 'Lainnya'},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Layanan Gojek',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          // Grid 4x2
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 8,
            childAspectRatio: 0.85,
            children: menus
                .map(
                  (menu) => _buildMenuIcon(
                    menu['icon'] as String,
                    menu['label'] as String,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuIcon(String imagePath, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(width: 52, height: 52, child: Image.asset(imagePath)),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
