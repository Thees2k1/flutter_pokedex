import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';

class CustomRadio extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final String? label;

  const CustomRadio({
    required this.isSelected,
    required this.onTap,
    this.label, // Optional label
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                    ),
                  )
                : null,
          ),
          if (label != null) ...[
            const SizedBox(width: 8),
            Text(
              label!,
              style: AppTextStyles.body3.copyWith(color: AppColors.dark),
            ),
          ],
        ],
      ),
    );
  }
}
