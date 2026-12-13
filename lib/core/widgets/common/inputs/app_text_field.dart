import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trackpense/core/config/app_config.dart';
import 'package:trackpense/core/theme/app_colors.dart';

/// Visual style variants for [AppTextFormField].
enum AppTextFieldStyle {
  /// Light grey filled surface without a visible border.
  filled,

  /// White surface with a subtle border.
  outlined,
}

class AppTextFormField extends StatefulWidget {
  const AppTextFormField({
    super.key,
    required this.controller,
    this.style = AppTextFieldStyle.filled,
    this.showTextLengthCounter = false,
    this.labelText,
    this.autovalidateMode,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.minLines,
    this.maxLines = 1,
    this.hintText,
    this.maxLength,
    this.prefix,
    this.suffix,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.onTap,
    this.borderRadius = 12,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
  });

  final TextEditingController controller;
  final AppTextFieldStyle style;
  final bool showTextLengthCounter;
  final String? labelText;
  final AutovalidateMode? autovalidateMode;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int? minLines;
  final int maxLines;
  final String? hintText;
  final int? maxLength;
  final Widget? prefix;
  final Widget? suffix;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final VoidCallback? onTap;
  final double borderRadius;
  final EdgeInsets contentPadding;

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  static const _labelStyle = TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.grey700);
  static const _inputStyle = TextStyle(fontSize: 14, color: AppColors.textPrimary);
  static const _hintStyle = TextStyle(fontSize: 13, color: AppColors.textHint);
  static const _counterStyle = TextStyle(fontSize: 11, color: AppColors.textHint);
  static const _errorBorderColor = AppColors.error;

  OutlineInputBorder _border({Color? color, double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(color: color ?? Colors.transparent, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveMaxLength = widget.maxLength ?? AppConfig.maxDescriptionLength;
    final hasLabel = (widget.labelText ?? '').trim().isNotEmpty;
    final isFilled = widget.style == AppTextFieldStyle.filled;

    final enabledBorder = isFilled ? _border() : _border(color: AppColors.border);
    final focusedBorder = isFilled ? _border() : _border(color: AppColors.grey400);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasLabel) ...[
          Text(widget.labelText!, style: _labelStyle),
          const SizedBox(height: 8),
        ],
        TextFormField(
          controller: widget.controller,
          obscureText: widget.obscureText,
          readOnly: widget.readOnly,
          enabled: widget.enabled,
          onTap: widget.onTap,
          style: _inputStyle,
          decoration: InputDecoration(
            filled: true,
            fillColor: isFilled ? AppColors.grey100 : AppColors.card,
            hintText: widget.hintText,
            hintStyle: _hintStyle,
            prefix: widget.prefix,
            suffix: widget.suffix,
            contentPadding: widget.contentPadding,
            enabledBorder: enabledBorder,
            focusedBorder: focusedBorder,
            errorBorder: _border(color: _errorBorderColor),
            focusedErrorBorder: _border(color: _errorBorderColor),
            counterStyle: _counterStyle,
          ),
          autovalidateMode: widget.autovalidateMode,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          inputFormatters: widget.inputFormatters,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          maxLength: widget.showTextLengthCounter ? effectiveMaxLength : null,
        ),
      ],
    );
  }
}
