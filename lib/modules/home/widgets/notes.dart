import 'package:flutter/material.dart';

class Notes extends StatelessWidget {
  final String title;
  final String date;
  const Notes({super.key, required this.title, required this.date});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        radius: 0,
        autofocus: false,
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 197, 197, 197),
                    spreadRadius: 0.5, // انتشار الظل
                    blurRadius: 7, // (نعومة الظل)
                    offset: Offset(0, 3), // إزاحة الظل
                  ),
                ],
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(8),
              child: Text(
                "He'd have you all unravel at the,He'd have you all unravel at the,He'd have you all unravel at the,",
                maxLines: 6,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              date,
              style: TextStyle(color: const Color.fromARGB(255, 117, 115, 115)),
            ),
          ],
        ),
      ),
    );
  }
}
