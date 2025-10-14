import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:flutter_project_2_3/controllers/todo_controller.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:flutter_project_2_3/widgets/todo_card.dart';

class HistoryWidescreenPage extends StatelessWidget {
  HistoryWidescreenPage({super.key});
  final controller = Get.find<TodoController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFF2F2F2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Obx(() {
            if (controller.history.isEmpty) {
              return const Center(
                child: Text(
                  "No history yet.",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColor.neutralgraymedium,
                  ),
                ),
              );
            } else {
              return ListView.builder(
                itemCount: controller.history.length,
                itemBuilder: (context, index) {
                  final doneTodo = controller.history[index];

                  return Slidable(
                    key: ValueKey(index),
                    endActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      children: [
                        SlidableAction(
                          onPressed: (context) {
                            controller.deleteHistory(index);
                          },
                          backgroundColor: AppColor.secondaryred,
                          borderRadius: BorderRadius.circular(20),
                          icon: Icons.delete,
                          label: 'Delete',
                        ),
                      ],
                    ),
                    child: TodoItemTile(
                      leadingText: (index + 1).toString(),
                      title: doneTodo.todo,
                      category: "Category : ${doneTodo.kategori}",
                      description: doneTodo.deskripsi,
                      date: doneTodo.tanggal,
                      done: true,
                      tileColor: AppColor.primarydark.withValues(alpha: 0.15),
                      showSwipeHint: true,
                    ),
                  );
                },
              );
            }
          }),
        ),
      ),
    );
  }
}
