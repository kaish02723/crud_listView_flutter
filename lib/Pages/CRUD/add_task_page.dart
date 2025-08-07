import 'package:crud_listview/Controller/Provider/add_task_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    var _addTaskProvider = Provider.of<AddTaskProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xffadddf3),
        title: Text("Add Task"),
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        children: [
          Lottie.asset('assets/signup.json'),
          Form(
              key: _addTaskProvider.formKeyValidation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    keyboardType: TextInputType.name,
                    controller: _addTaskProvider.nameTaskController,
                    decoration: InputDecoration(border: OutlineInputBorder(),
                      hintText:"Enter Task Name",label: Text("Name")),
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
                    controller: _addTaskProvider.descriptionTaskController,
                    decoration: InputDecoration(
                      hintText:"Enter Task Description",
                        label: Text("Description"),
                        border: OutlineInputBorder()),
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
                          _addTaskProvider.addTaskListController(context);
                        },
                        child: Text("Add Task",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
                  )
                ],
              )),
        ],
      ),
    );
  }
}
