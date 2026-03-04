import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum InputFieldType { text, email, password, search, number, textarea }

class InputFieldWidget extends StatefulWidget {
  final String label;
  final InputFieldType type;
  final String? placeholder;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? helperText;
  final String? errorText;
  final bool disabled;
  final int? rows;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const InputFieldWidget({
    super.key,
    required this.label,
    this.type = InputFieldType.text,
    this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.helperText,
    this.errorText,
    this.disabled = false,
    this.rows,
    this.controller,
    this.onChanged,
  });

  @override
  State<InputFieldWidget> createState() => _InputFieldWidgetState();
}

class _InputFieldWidgetState extends State<InputFieldWidget> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.type == InputFieldType.password;
    final isTextarea = widget.type == InputFieldType.textarea;
    final isSearch = widget.type == InputFieldType.search;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.gray700,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: widget.controller,
          enabled: !widget.disabled,
          obscureText: isPassword && _obscureText,
          maxLines: isTextarea ? (widget.rows ?? 4) : 1,
          keyboardType: _keyboardType,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            hintText: widget.placeholder,
            hintStyle: const TextStyle(
              color: AppColors.gray400,
              fontSize: 14,
            ),
            prefixIcon: _buildPrefix(isSearch),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.gray400,
                      size: 18,
                    ),
                    onPressed: () => setState(() => _obscureText = !_obscureText),
                  )
                : widget.suffixIcon != null
                    ? Icon(widget.suffixIcon, color: AppColors.gray400, size: 18)
                    : null,
            errorText: widget.errorText,
            helperText: widget.helperText,
            helperStyle: const TextStyle(fontSize: 11, color: AppColors.gray500),
            errorStyle: const TextStyle(fontSize: 11, color: AppColors.danger),
            filled: true,
            fillColor: widget.disabled ? AppColors.gray50 : AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.gray300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.gray300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.danger),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: widget.prefixIcon != null ? 0 : 16,
              vertical: isTextarea ? 12 : 12,
            ),
          ),
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.gray800,
          ),
        ),
      ],
    );
  }

  TextInputType get _keyboardType {
    switch (widget.type) {
      case InputFieldType.email:
        return TextInputType.emailAddress;
      case InputFieldType.number:
        return TextInputType.number;
      case InputFieldType.textarea:
        return TextInputType.multiline;
      default:
        return TextInputType.text;
    }
  }

  Widget? _buildPrefix(bool isSearch) {
    final icon = isSearch ? Icons.search : widget.prefixIcon;
    if (icon == null) return null;
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 8),
      child: Icon(icon, color: AppColors.gray400, size: 18),
    );
  }
}
