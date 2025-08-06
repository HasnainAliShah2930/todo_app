import 'package:flutter/material.dart';
import 'package:todo_app/utails/todo_itams.dart';
import 'package:todo_app/utails/dialog_box.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final _controller=TextEditingController();

  List TODOList=[
    ["TODO",false],
    ["TODO",false],
    ["TODO",false],
    ["TODO",false],
    ["TODO",false],
    ["TODO",false],
    ["TODO",false],
    ["TODO",false],
  ];
  void chackBoxChanged(bool? value,int index){
  setState(() {
    TODOList[index][1]=!TODOList[index][1];
  });
  }
  void saveNewTask(){
    setState(() {
      TODOList.add([_controller.text,false]);
      _controller.clear();
      Navigator.of(context).pop();
    });
  }
   void createNewTask(){
   showDialog(context: context, builder: (context){
     return DialogBox(
         controller: _controller,
         onSave: saveNewTask,
         onCancel: ()=>Navigator.of(context).pop(),
     );
   }
   );
   }
   void deleteTask(int index){
    setState(() {
     TODOList.removeAt(index);
    });

   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orangeAccent[200],
      appBar: AppBar(
        title: Text(
          "TODO APP",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23,),
        ),
        backgroundColor: Colors.orange[600],
        elevation: 10,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Colors.orange,
        child: Icon(Icons.add,color: Colors.white,),
      ),
      body: ListView.builder(
        itemCount: TODOList.length,
        itemBuilder: (context,index){
          return TodoItams(
              todoText: TODOList[index][0],
              isChacked: TODOList[index][1],
              onChanged: (value)=>chackBoxChanged(value,index),
            onPressed: (context)=>deleteTask(index),
          );
        },)
    );
  }
}
