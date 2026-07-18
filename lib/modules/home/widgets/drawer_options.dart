import 'package:flutter/material.dart';

class DrawerOptions extends StatelessWidget {
  final String name;
  final IconData icon;
  final String? num;
  const DrawerOptions({
    super.key,
    required this.name,
    required this.icon,
    this.num = "",
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(padding: const EdgeInsets.all(12.0), child: Icon(icon)),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 120),
            child: Text(
              num!,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
        ],
      ),
      onTap: () {},
    );
  }
}
