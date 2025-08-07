import 'package:crud_listview/Controller/Provider/add_task_provider.dart';
import 'package:crud_listview/Pages/CRUD/add_task_page.dart';
import 'package:crud_listview/Pages/CRUD/update_task_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'delete_alert_method.dart';

class ReadTaskPage extends StatefulWidget {
  const ReadTaskPage({super.key});

  @override
  State<ReadTaskPage> createState() => _ReadTaskPageState();
}

class _ReadTaskPageState extends State<ReadTaskPage> {
  double width = 0;
  bool myAnimation = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        setState(() {
          myAnimation = true;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    var _viewTaskProvider = Provider.of<AddTaskProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 5),
        children: [
          SizedBox(
            height: 30,
          ),
          Center(
              child: Text(
            "List View CRUD",
            style: TextStyle(
                color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          )),
          _viewTaskProvider.listTaskAdded.isEmpty
              ? Center(
                  child: Text(
                  "Not Data Added",
                  style: TextStyle(color: Colors.black),
                ))
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: _viewTaskProvider.listTaskAdded.length,
                  itemBuilder: (context, index) {
                    var listGet = _viewTaskProvider.listTaskAdded[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: AnimatedContainer(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.black),
                        duration: Duration(milliseconds: 500 + (index * 250)),
                        curve: Curves.ease,
                        transform: Matrix4.translationValues(
                            myAnimation ? 0 : width, 0, 0),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 75,
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Color(0xffadddf3),
                                  child: Text(
                                    listGet.taskName![0],
                                    style: TextStyle(
                                        fontSize: 20,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10,),
                                      Expanded(
                                        child: Text(
                                          "${listGet.taskName}",
                                          style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          "${listGet.taskDescription}",
                                          style: TextStyle(
                                              color: Colors.grey.shade200),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                   Expanded(child:  IconButton(
                                       onPressed: () {
                                         var name = _viewTaskProvider
                                             .updateNameTaskController.text =
                                         _viewTaskProvider
                                             .listTaskAdded[index].taskName!;
                                         var des = _viewTaskProvider
                                             .updateDescriptionTaskController
                                             .text =
                                         _viewTaskProvider
                                             .listTaskAdded[index]
                                             .taskDescription!;

                                         setState(() {
                                           _viewTaskProvider.ind = index;
                                         });

                                         Navigator.push(
                                             context,
                                             MaterialPageRoute(
                                               builder: (context) =>
                                                   UpdateTaskPage(
                                                     nameGetCurrretPage: '${name}',
                                                     descriptionGetCurrretPage:
                                                     '$des',
                                                   ),
                                             ));
                                         setState(() {});
                                       },
                                       icon: Icon(
                                         Icons.edit,
                                         color: Colors.blue,
                                       )),),
                                    Expanded(
                                      child: IconButton(
                                          onPressed: () {
                                            deleteTaskAlert(
                                                context: context,
                                                indexBaseTaskDelete: index);
                                          },
                                          icon: Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          )),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xffadddf3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddTaskPage(),
              ));
        },
        child: Icon(
          CupertinoIcons.add,
          color: Colors.black,
          size: 32,
        ),
      ),
    );
  }
}
