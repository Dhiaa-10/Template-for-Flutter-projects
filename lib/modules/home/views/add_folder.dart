import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

class AddFolder extends StatelessWidget {
  final List<Color> colors = [
    Colors.grey,
    Colors.red,
    Colors.deepOrange,
    Colors.orange,
    Colors.green,
    Colors.teal,
    Colors.cyanAccent,
    Colors.pinkAccent,
    Colors.purple,
    Colors.blueGrey,
    Colors.blue,
    Colors.brown,
  ];
  AddFolder({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "CreateFolder".tr,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            TextField(
              cursorColor: Colors.deepOrange,
              decoration: InputDecoration(
                // filled: true,
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Text(
                  "Color".tr,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 103, 103, 103),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Divider(color: Color.fromARGB(255, 103, 103, 103)),
              ],
            ),
            SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              itemCount: colors.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                mainAxisSpacing: 20,
                crossAxisSpacing: 30,
              ),
              itemBuilder: (context, index) {
                final color = colors[index];
                return GestureDetector(
                  onTap: () {
                    // setState(() => selectedColor = color);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      // border: selectedColor == color
                      //     ? Border.all(color: Colors.black, width: 2)
                      //     : null,
                    ),
                  ),
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Add".tr,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
                Text("|", style: TextStyle(color: Colors.grey)),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Cancel".tr,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
