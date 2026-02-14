import 'package:flutter/material.dart';
import '../constants/menu_data.dart';
import '../models/menu_item.dart';

class MenuScreen extends StatelessWidget {
  final String vendorName;

  const MenuScreen({super.key, required this.vendorName});

  @override
  Widget build(BuildContext context) {
    final List<MenuItem> vendorItems =
        menuItems.where((item) => item.vendor == vendorName).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(vendorName),
        backgroundColor: const Color(0xFFE65100),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: vendorItems.length,
        itemBuilder: (context, index) {
          final item = vendorItems[index];

          return Card(
            child: ListTile(
              title: Text(item.name),
              subtitle: Text("₹${item.price}"),
              trailing: IconButton(
                icon: const Icon(Icons.add_circle,
                    color: Color(0xFFE65100)),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
    );
  }
}
