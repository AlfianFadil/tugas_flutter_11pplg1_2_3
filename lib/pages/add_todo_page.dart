import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/todo_controller.dart';
import 'package:flutter_project_2_3/widgets/button_widget.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:flutter_project_2_3/widgets/dropdown_widget.dart';
import 'package:flutter_project_2_3/widgets/textfield.dart';
import 'package:get/instance_manager.dart';


class AddTodoPage extends StatelessWidget {
  AddTodoPage({super.key});

  final controller = Get.find<TodoController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Todo')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Card(
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.playlist_add_check_rounded,
                              color: AppColor.primarydark,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Add Todo',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Divider(),

                        const SizedBox(height: 12),
                        AppTextField(
                          label: 'Title',
                          prefixIcon: Icon(Icons.edit_outlined),
                          controller: controller.title,
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          label: 'Description',
                          maxLines: 3,
                          prefixIcon: Icon(Icons.notes_outlined),
                          controller: controller.description,
                        ),
                        const SizedBox(height: 12),
                        CategoryDropdown(
                          label: 'Category',
                          items: controller.categories,
                          value: controller.category.value,
                          onChanged: (value) {
                            controller.category.value = value;
                          },
                        ),

                        const SizedBox(height: 16),
                        AppButton(
                          text: 'Add Todo',
                          textcolor: AppColor.neutrallight,
                          backgroundcolor: AppColor.primaryblue,
                          onPressed: () {
                            controller.addTodo();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}