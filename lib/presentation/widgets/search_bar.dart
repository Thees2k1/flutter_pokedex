import 'dart:async';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class RoundedSearchBar extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final Duration debounceDuration;
  final double? width;
  final double? height;

  const RoundedSearchBar({
    Key? key,
    this.onChanged,
    this.width,
    this.height,
    this.debounceDuration = const Duration(milliseconds: 500),
  }) : super(key: key);

  @override
  _RoundedSearchBarState createState() => _RoundedSearchBarState();
}

class _RoundedSearchBarState extends State<RoundedSearchBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  Timer? _debounceTimer;
  bool _isFocused = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
    _controller.addListener(() {
      setState(() {
        _hasText = _controller.text.isNotEmpty;
      });
    });
  }

  void _onSearchChanged(String value) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(widget.debounceDuration, () {
      if (widget.onChanged != null) {
        widget.onChanged!(value);
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [_isFocused ? AppShadows.dropShadowLarge : AppShadows.inner],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              icon: Icon(Icons.search, color: Theme.of(context).primaryColor),
              hintText: "Search",
              hintStyle: Theme.of(context).textTheme.bodySmall ??
                  const TextStyle(color: Colors.white54), // Medium grayscale
              border: InputBorder.none,
            ),
          ),
          if (_hasText)
            Positioned(
              right: 10,
              child: GestureDetector(
                onTap: _clearText,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.grey[300],
                  child:
                      const Icon(Icons.clear, size: 16, color: Colors.black54),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
    setState(() {
      _hasText = false;
    });
  }
}
