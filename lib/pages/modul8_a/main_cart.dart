import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart.dart';
import 'money.dart';

class MultiProviderCartApp extends StatelessWidget {
  const MultiProviderCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider<Cart>(
            create: (context) => Cart(),
          ),
          ChangeNotifierProvider<Money>(
            create: (context) => Money(),
          ),
        ],
        child: Consumer<Money>(
          builder: (context, money, _) => Consumer<Cart>(
            builder: (context, cart, _) => Scaffold(
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  if (money.balance >= 500) {
                    cart.quantity += 1;
                    money.balance -= 500;
                  }
                },
                backgroundColor: Colors.deepOrange,
                child: const Icon(Icons.add_shopping_cart),
              ),
              appBar: AppBar(
                backgroundColor: Colors.orange[800],
                foregroundColor: Colors.white,
                title: const Text("Multi Provider Cart"),
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ====== SALDO ======
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const Text(
                          "Saldo (Rp):",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          height: 40,
                          width: 150,
                          margin: const EdgeInsets.all(0),
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.orange[100],
                              border: Border.all(color: Colors.orangeAccent)),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Consumer<Money>(
                              builder: (context, money, _) => Text(
                                money.balance.toString(),
                                style: TextStyle(
                                    color: Colors.orange[900],
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),

                    // ====== ITEM APPLE ======
                    Container(
                      height: 40,
                      margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.lime)),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Consumer<Cart>(
                          builder: (context, cart, _) => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Apple (500) x " + cart.quantity.toString(),
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                              ),
                              Text(
                                (500 * cart.quantity).toString(),
                                style: TextStyle(
                                    color: Colors.orange[900],
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // ====== TOMBOL KURANG (Task E.2) ======
                    Container(
                      alignment: Alignment.centerRight,
                      margin: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                      child: TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {
                          int total = cart.quantity * 500;
                          if (total > 0) {
                            cart.quantity -= 1;
                            money.balance += 500;
                          }
                          if (total == 0) {
                            print("Keranjang Kosong !");
                          }
                        },
                        child: const Text('-', style: TextStyle(fontSize: 20)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
