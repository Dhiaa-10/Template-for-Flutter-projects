import 'package:flutter/material.dart';

class FolderCard extends StatelessWidget {
  // final double width;
  // final Color color;
  final double borderRadius;
  final double padding;
  final Color? folderColor;
  final String title;

  const FolderCard({
    Key? key,
    // this.width = 150,
    // this.color = Colors.grey,
    this.borderRadius = 10,
    this.padding = 12,
    required this.folderColor,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      radius: 20,
      borderRadius: BorderRadius.circular(50),
      onTap: () {},
      child: Container(
        width: 125, // عرض ثابت للبطاقة
        margin: const EdgeInsets.only(
          left: 16,
          top: 16,
          bottom: 16,
        ), // مسافة بين البطاقات
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // لون الظل (مع شفافية)
              spreadRadius: 1, // انتشار الظل
              blurRadius: 7, // درجة الضبابية (نعومة الظل)
              offset: Offset(0, 3), // إزاحة الظل (x, y)
            ),
          ],
          color: Colors.white, // لون خلفية البطاقة
          borderRadius: BorderRadius.circular(borderRadius), // حواف دائرية
        ),
        child: Padding(
          padding: const EdgeInsets.all(12), // قد اضفت لها فوق ميزة بس ما رضي
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // الشريط الملون في الأعلى
              Container(
                height: 10,
                width: 40,
                decoration: BoxDecoration(
                  color: folderColor, // لون الشريط، يمكن أن يكون ديناميكياً
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25.0),
                    topRight: Radius.circular(25),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // عنوان المجلد
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              // عدد الملاحظات
              // Text(
              //   '$noteCount notes', // يمكن تغيير النص للغة العربية
              //   style: const TextStyle(color: Colors.grey, fontSize: 12),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
