import 'package:flutter/material.dart';
import 'package:get_x/get.dart';
import 'package:template/modules/home/controllers/home_controller.dart';
import 'package:template/modules/home/views/add_folder.dart';
import 'package:template/modules/home/views/my_drawer.dart';
import 'package:template/modules/home/widgets/folder.dart';
import 'package:template/modules/home/widgets/notes.dart';

class Home extends GetView<HomeController> {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Folders".tr,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.picture_as_pdf)),
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          // IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          PopupMenuButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.0)),
            ),
            // menuPadding: EdgeInsets.only(right: 30),
            color: Colors.white,
            shadowColor: Colors.grey,
            offset: Offset(10, 10),
            itemBuilder: (context) => [
              PopupMenuItem(child: Text("Edit".tr), onTap: () {}),
              PopupMenuItem(child: Text("Show".tr), onTap: () {}),
              PopupMenuItem(
                child: Text("GreateFolder".tr),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) => AddFolder(),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: CircleBorder(),
        child: Icon(Icons.edit_note_sharp, color: Colors.red),
      ),
      drawer: Drawer(child: MyDrawer()),
      body: Column(
        children: [
          Container(
            height: 120,
            width: double.infinity,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                // SingleChildScrollView(scrollDirection: Axis.horizontal),
                FolderCard(folderColor: Colors.red, title: "Notion"),
                FolderCard(folderColor: Colors.blue, title: "University"),
                FolderCard(folderColor: Colors.green, title: "Quran"),
                FolderCard(folderColor: Colors.yellow, title: "Newfolder"),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.sort, color: Colors.grey),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "DateCreated".tr,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              Container(
                height: 20,
                width: 2,
                color: const Color.fromARGB(255, 232, 229, 229),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_downward, color: Colors.grey),
              ),
            ],
          ),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(20),
              childAspectRatio: 0.5,
              crossAxisSpacing: 15,
              mainAxisSpacing: 10,
              crossAxisCount: 3,
              children: [
                Notes(title: "المهام اليومية", date: "Aug 31"),
                Notes(title: "الجامعة", date: "Oct 15"),
                Notes(title: "تدريب", date: "Jun 1"),
                Notes(title: "", date: "Aug 5"),
                Notes(title: "المهام ", date: "Feb 28"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
