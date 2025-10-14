import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/widgets/color.dart';

class TodoItemTile extends StatelessWidget {
  final String leadingText;
  final String title;
  final String category;
  final String? description;
  final bool done;
  final VoidCallback? onCheck;
  final VoidCallback? onTap;
  final Color? tileColor;
  final bool showSwipeHint;
  final String? date;

  const TodoItemTile({
    super.key,
    required this.leadingText,
    required this.title,
    required this.category,
    this.description,
    this.done = false,
    this.onCheck,
    this.onTap,
    this.tileColor,
    this.showSwipeHint = false,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
      decoration: BoxDecoration(
        color: tileColor ?? AppColor.neutrallight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.neutralgraymedium),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: Text(
          leadingText,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColor.textPrimary,
          ),
        ),
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColor.textPrimary,
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (description != null && description!.isNotEmpty)
              Text(description!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColor.textSecondary)),
            Text("Category : $category",
                style: const TextStyle(color: AppColor.textSecondary)),
            Text("Date     : $date",
                style: const TextStyle(color: AppColor.textSecondary)),
          ],
        ),
        trailing: IconButton(
          onPressed: onCheck,
          icon: Icon(
            done ? Icons.check_circle : Icons.check_circle_outline,
            color: done ? AppColor.secondarygreen : AppColor.textSecondary,
          ),
          tooltip: done ? 'Sudah selesai' : 'Selesai',
        ),
      ),
    );
  }
}
