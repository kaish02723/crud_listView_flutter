
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controller/Provider/add_task_provider.dart';

deleteTaskAlert({required BuildContext context,required int indexBaseTaskDelete}) {
  showDialog(
    context: context,
    builder: (context) {
      var _deleteTaskProvider=Provider.of<AddTaskProvider>(context);
      return AlertDialog(
        backgroundColor: Colors.white,
        icon: const Icon(
          size: 50,
          CupertinoIcons.clear_circled,
          color: Colors.red,
        ),
        title: Text("Are you sure?"),
        content: Text("Do you Really want to delete \nthese task? This process cannot be undone",textAlign: TextAlign.center,),
        actions: [
          SizedBox(
            height: 35,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade400,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))
                ),
                onPressed: () {
                  Navigator.pop(context);
                }, child: Text("Cancel",style: TextStyle(color: Colors.black),)),
          ),
          SizedBox(
            height: 35,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))
                ),
                onPressed: () {
                  _deleteTaskProvider.deleteTaskListController(context, indexBaseTaskDelete);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Delete Task Successfully"),showCloseIcon: true,));
                }, child: Text("OK",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
          )
        ],
      );
    },
  );
}