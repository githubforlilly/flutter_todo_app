import 'package:flutter/material.dart';
import 'task.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Task> tasks = [];

  final TextEditingController taskController = TextEditingController();

  // ADD TASK
  void addTask() {

    if (taskController.text.isNotEmpty) {

      setState(() {
        tasks.add(Task(title: taskController.text));
      });

      taskController.clear();
    }
  }

  // DELETE TASK
  void deleteTask(int index) {

    setState(() {
      tasks.removeAt(index);
    });

  }

  // MARK COMPLETE
  void toggleTask(int index) {

    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });

  }

  // EDIT TASK
  void editTask(int index) {

    taskController.text = tasks[index].title;

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text("Edit Task"),

          content: TextField(
            controller: taskController,
          ),

          actions: [

            TextButton(
              onPressed: () {

                setState(() {
                  tasks[index].title = taskController.text;
                });

                taskController.clear();

                Navigator.pop(context);
              },

              child: const Text("Update"),
            )

          ],
        );

      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Todo List"),
      ),

      body: Column(

        children: [

          // ADD TASK SECTION
          Padding(
            padding: const EdgeInsets.all(15),

            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: const InputDecoration(
                      hintText: "Enter task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addTask,
                  child: const Text("Add"),
                )

              ],
            ),
          ),

          // TASK LIST
          Expanded(

            child: ListView.builder(

              itemCount: tasks.length,

              itemBuilder: (context, index) {

                return ListTile(

                  leading: Checkbox(
                    value: tasks[index].isCompleted,
                    onChanged: (value) {
                      toggleTask(index);
                    },
                  ),

                  title: Text(
                    tasks[index].title,
                    style: TextStyle(
                      decoration: tasks[index].isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [

                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          editTask(index);
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          deleteTask(index);
                        },
                      ),

                    ],
                  ),

                );

              },

            ),

          )

        ],

      ),

    );

  }

}