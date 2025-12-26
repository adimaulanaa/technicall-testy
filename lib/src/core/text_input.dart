import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:technical_test/src/core/media_colors.dart';

class UITextInput extends StatefulWidget {
  const UITextInput({
    super.key,
    this.label,
    this.hint,
    this.helper,
    this.obscureText = false,
    this.readOnly = false,
    this.onChanged,
    this.controller,
    this.suffix,
    this.minLines,
    this.maxLines = 1,
    this.inputFormatters,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final String? label;
  final String? hint;
  final String? helper;
  final bool obscureText;
  final bool readOnly;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final Widget? suffix;
  final int? minLines;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;

  @override
  State<UITextInput> createState() => _UITextInputState();
}

class _UITextInputState extends State<UITextInput> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: _isFocused
              ? AppColors.primary
              : AppColors.secondary, // warna dinamis
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextFormField(
        focusNode: _focusNode,
        controller: widget.controller,
        readOnly: widget.readOnly,
        obscureText: widget.obscureText,
        onChanged: widget.onChanged,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        inputFormatters: widget.inputFormatters,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        onFieldSubmitted: widget.onFieldSubmitted,
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: widget.label,
          hintText: widget.hint,
          suffix: widget.suffix,
          helperText: widget.helper,
          helperMaxLines: 2,
          isDense: true,
          hintStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
