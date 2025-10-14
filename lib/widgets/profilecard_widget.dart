import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/widgets/color.dart';

class ProfileCard extends StatelessWidget {
  final String imagePath;
  final String name;

  const ProfileCard({super.key, required this.imagePath, required this.name});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.neutrallight,
      elevation: 4,
      shadowColor: AppColor.neutralgraymedium,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            CircleAvatar(radius: 40, backgroundImage: AssetImage(imagePath)),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColor.textPrimary)),
                  const SizedBox(height: 8),
                  const Text("Kelas: 11 PPLG 1",
                      style:
                          TextStyle(fontSize: 16, color: AppColor.textSecondary)),
                  const Text("SMK Raden Umar Said",
                      style:
                          TextStyle(fontSize: 16, color: AppColor.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
