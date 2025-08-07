import 'package:crud_listview/Controller/Provider/add_task_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class UpdateTaskPage extends StatefulWidget {
  String? nameGetCurrretPage;
  String? descriptionGetCurrretPage;
 UpdateTaskPage({super.key,required this.nameGetCurrretPage,required this.descriptionGetCurrretPage});

  @override
  State<UpdateTaskPage> createState() => _UpdateTaskPageState();
}

class _UpdateTaskPageState extends State<UpdateTaskPage> {

  @override
  Widget build(BuildContext context) {
    var _addTaskProvider = Provider.of<AddTaskProvider>(context,listen: false);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xffadddf3),
        title: Text("Update Task"),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        children: [
          Lottie.asset('assets/login.json'),
          Form(
              key: _addTaskProvider.formKeyValidation,
              child: Column(
                children: [
                  TextFormField(
                    keyboardType: TextInputType.name,
                    controller: _addTaskProvider.updateNameTaskController,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    validator: (value) {
                      final nameRegExp = RegExp(r'^[A-Z][a-zA-Z ]*$');
                      if (value!.isEmpty) {
                        return "Please Task Name is required";
                      }
                      else if(!nameRegExp.hasMatch(value)){
                        return "First letter must be capital";
                      }
                    },
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    keyboardType: TextInputType.text,
                    controller: _addTaskProvider.updateDescriptionTaskController,
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please Task Description is required";
                      }
                    },
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 45,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffadddf3),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5))),
                        onPressed: () {
                          _addTaskProvider.updateTaskListController(context);
                        },
                        child: Text("Update Task",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
                  )
                ],
              )),
        ],
      ),
    );
  }
}
