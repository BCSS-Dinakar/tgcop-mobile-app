import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class JrmsSkeletonLoader extends StatelessWidget {
  const JrmsSkeletonLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.panel,
            border: Border.all(color: AppColors.lineSoft),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(height: 16, width: 60, color: AppColors.line),
                  Container(height: 12, width: 80, color: AppColors.line),
                ],
              ),
              const SizedBox(height: 12),
              Container(height: 18, width: 140, color: AppColors.line),
              const SizedBox(height: 16),
              Container(height: 10, width: double.infinity, color: AppColors.lineSoft),
              const SizedBox(height: 8),
              Container(height: 10, width: double.infinity, color: AppColors.lineSoft),
              const SizedBox(height: 8),
              Container(height: 10, width: 150, color: AppColors.lineSoft),
            ],
          ),
        );
      },
    );
  }
}
