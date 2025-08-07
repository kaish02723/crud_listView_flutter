import 'package:crud_listview/Controller/Model/Model_Class/user_task_model.dart';
import 'package:crud_listview/Pages/CRUD/read_task_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddTaskProvider with ChangeNotifier{
  int ind=-1;
  var formKeyValidation=GlobalKey<FormState>();
  List<UserTaskModel> listTaskAdded=[];

  TextEditingController nameTaskController=TextEditingController();
  TextEditingController descriptionTaskController=TextEditingController();


  TextEditingController updateNameTaskController=TextEditingController();
  TextEditingController updateDescriptionTaskController=TextEditingController();


  addTaskListController(BuildContext context){
   if(formKeyValidation.currentState!.validate()){
     var nameTask=nameTaskController.text.toString();
     var descriptionTask=descriptionTaskController.text.toString();

     nameTaskController.clear();
     descriptionTaskController.clear();

     listTaskAdded.add(UserTaskModel(taskName: nameTask, taskDescription: descriptionTask));
     notifyListeners();
     Navigator.pop(context);
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Task Addred Successfully")));
   }
  }

  updateTaskListController(BuildContext context){
    if(formKeyValidation.currentState!.validate()){
      var nameTaskUpdate=updateNameTaskController.text.toString();
      var descriptionTaskUpdate=updateDescriptionTaskController.text.toString();

      listTaskAdded[ind].taskName=nameTaskUpdate;
      listTaskAdded[ind].taskDescription=descriptionTaskUpdate;


      notifyListeners();
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Task Updated Successfully")));
    }
  }

  deleteTaskListController(BuildContext context,int index){
    listTaskAdded.removeAt(index);
    notifyListeners();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Task Deleted Successfully")));
  }
}