import 'package:flutter/material.dart';
import '../models/food_model.dart';

class OrderPage extends StatefulWidget {
  final Food food;

  const OrderPage({super.key, required this.food});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  int quantity = 1;

  int get total => widget.food.price * quantity;

  void _inc() => setState(() => quantity++);
  void _dec() => setState(() {
        if (quantity > 1) quantity--;
      });

  void _confirmOrder() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi Pesanan'),
        content: Text('${widget.food.name}\nJumlah: $quantity\nTotal: Rp $total'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Pesanan berhasil dibuat!')),
              );
            },
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(widget.food.image, width: 120, height: 120, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(widget.food.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(widget.food.description),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: _dec, icon: const Icon(Icons.remove_circle_outline)),
                Text('$quantity', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(onPressed: _inc, icon: const Icon(Icons.add_circle_outline)),
              ],
            ),
            const SizedBox(height: 20),
            Text('Total: Rp $total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirmOrder,
                child: const Text('Pesan Sekarang'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
