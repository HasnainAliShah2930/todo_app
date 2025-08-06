import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoItams extends StatelessWidget {
  final bool isChacked;
  final String todoText;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? onPressed;

  TodoItams({
    super.key,
    required this.todoText,
    required this.isChacked,
    required this.onChanged,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Slidable(
        endActionPane: ActionPane(
            motion: StretchMotion(),
            children: [
              SlidableAction(onPressed: onPressed,
                icon: Icons.delete,
                backgroundColor: Colors.red,
                borderRadius: BorderRadius.circular(12),),
            ]),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.orange[500],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Checkbox(value: isChacked, onChanged: onChanged),
              Text(todoText,
              style: TextStyle(
                decoration: isChacked?
                    TextDecoration.lineThrough:TextDecoration.none,
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),
            ],
          ),
        ),
      ),
    );
  }
}
