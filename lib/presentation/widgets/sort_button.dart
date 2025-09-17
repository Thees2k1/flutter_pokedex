import 'package:flutter/material.dart';
import 'package:flutter_pokedex/core/constants/constants.dart';
import 'package:flutter_pokedex/core/theme/app_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SortButton extends StatefulWidget {
  final String iconPath;
  final VoidCallback? onPressed;

  const SortButton({
    super.key,
    this.iconPath = AppIcons.sort,
    this.onPressed,
  });

  @override
  _SortButtonState createState() => _SortButtonState();
}

class _SortButtonState extends State<SortButton> {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            _isPressed ? AppShadows.dropShadowSmall : AppShadows.inner
          ],
        ),
        child: SvgPicture.asset(
          widget.iconPath,
          width: 16,
          height: 16,
        ),
      ),
    );
  }
}
