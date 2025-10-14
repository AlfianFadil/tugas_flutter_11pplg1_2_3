import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/widgets/color.dart';

class CategoryDropdown extends StatelessWidget {
  final List<String> items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String label;

  const CategoryDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.label = 'Kategori',
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: AppColor.neutrallight,
      style: const TextStyle(color: AppColor.textPrimary),
      value: value,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColor.neutrallight,
        labelText: label,
        labelStyle: const TextStyle(color: AppColor.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColor.neutralgraymedium),
        ),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(e, style: const TextStyle(color: AppColor.textPrimary)),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
