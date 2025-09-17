import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';

class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String? label;

  const CustomCheckbox({
    required this.value,
    required this.onChanged,
    this.label, // Optional label
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.primary, width: 2),
              color: value ? AppColors.primary : Colors.transparent,
            ),
            child: value
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : null,
          ),
          if (label != null) ...[
            const SizedBox(width: 8),
            Text(label!,
                style: AppTextStyles.body3.copyWith(
                  color: AppColors.dark,
                )),
          ],
        ],
      ),
    );
  }
}
