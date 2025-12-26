import 'package:flutter/material.dart';
import 'package:technical_test/src/core/media_colors.dart';

enum UIButtonType { filled, tonal, outlined, text }

enum UIButtonSize { verySmall, extraSmall, small, medium }

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.child,
    this.type = UIButtonType.filled,
    this.size = UIButtonSize.medium,
    this.color = AppColors.primary,
    this.textColor,
    this.onPressed,
    this.expanded = false,
  });

  final UIButtonType type;
  final UIButtonSize size;
  final Color color;
  final Color? textColor;
  final Widget child;
  final VoidCallback? onPressed;
  final bool expanded;

  EdgeInsets get _padding {
    switch (size) {
      case UIButtonSize.verySmall:
        return const EdgeInsets.symmetric(horizontal: 10, vertical: 4);
      case UIButtonSize.extraSmall:
        return const EdgeInsets.symmetric(vertical: 6, horizontal: 24);
      case UIButtonSize.small:
        return const EdgeInsets.symmetric(vertical: 9, horizontal: 24);
      case UIButtonSize.medium:
        return const EdgeInsets.symmetric(vertical: 14, horizontal: 24);
    }
  }

  TextStyle getTextStyle(Color effectiveTextColor) {
    switch (size) {
      case UIButtonSize.verySmall:
      case UIButtonSize.extraSmall:
        return TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: effectiveTextColor,
        );
      case UIButtonSize.small:
        return TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: effectiveTextColor,
        );
      case UIButtonSize.medium:
        return TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: effectiveTextColor,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = color;
    final Color effectiveTextColor =
        textColor ??
        (type == UIButtonType.filled ? Colors.white : primaryColor);

    final ButtonStyle baseStyle = switch (type) {
      UIButtonType.filled => FilledButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: effectiveTextColor,
        padding: _padding,
        textStyle: getTextStyle(effectiveTextColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // 👈 ini radiusnya
        ),
      ),
      UIButtonType.tonal => FilledButton.styleFrom(
        // ignore: deprecated_member_use
        backgroundColor: primaryColor.withOpacity(0.1),
        foregroundColor: primaryColor,
        padding: _padding,
        textStyle: getTextStyle(primaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // 👈 ini radiusnya
        ),
      ),
      UIButtonType.outlined => OutlinedButton.styleFrom(
        side: BorderSide(color: primaryColor),
        // ignore: deprecated_member_use
        backgroundColor: primaryColor.withOpacity(0.1),
        foregroundColor: primaryColor,
        padding: _padding,
        textStyle: getTextStyle(primaryColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // 👈 ini radiusnya
        ),
      ),
      UIButtonType.text => TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: _padding,
        textStyle: getTextStyle(primaryColor),
      ),
    };

    final Widget button = switch (type) {
      UIButtonType.filled || UIButtonType.tonal => FilledButton(
        onPressed: onPressed,
        style: baseStyle,
        child: child,
      ),
      UIButtonType.outlined => OutlinedButton(
        onPressed: onPressed,
        style: baseStyle,
        child: child,
      ),
      UIButtonType.text => TextButton(
        onPressed: onPressed,
        style: baseStyle,
        child: child,
      ),
    };

    final Widget wrapped = expanded
        ? SizedBox(width: double.infinity, child: button)
        : button;

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      splashColor: Theme.of(context).splashColor,
      child: wrapped,
    );
  }
}
