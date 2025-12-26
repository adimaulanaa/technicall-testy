import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:technical_test/src/core/botton.dart';
import 'package:technical_test/src/core/media_colors.dart';

class UIDialog extends StatelessWidget {
  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;

  const UIDialog._({
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  // ✅ ALERT DIALOG (1 tombol)
  static Future<void> popup({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String icons,
    String confirmText = 'Ok',
    VoidCallback? onConfirm,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => UIDialog._(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icons,
            height: 55.h,
            width: 55.w,
            // ignore: deprecated_member_use
            // color: Colors.black,
          ),
          10.verticalSpace,
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
          8.verticalSpace,
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
          ),
          24.verticalSpace,
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              onPressed: () {
                if (onConfirm != null) {
                  Navigator.of(context).pop();
                  onConfirm();
                } else {
                  Navigator.of(context).pop();
                }
              },
              type: UIButtonType.outlined,
              size: UIButtonSize.small,
              child: Text(
                confirmText,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ CONFIRM DIALOG
  static Future<void> confirm({
    required BuildContext context,
    required String title,
    required String subtitle,
    String confirmText = 'Ya, Lanjut',
    String cancelText = 'Batal',
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => UIDialog._(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          8.verticalSpace,
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
          ),
          24.verticalSpace,
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  onPressed: () {
                    if (onCancel != null) {
                      onCancel();
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  type: UIButtonType.outlined,
                  size: UIButtonSize.small,
                  child: Text(
                    cancelText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              8.horizontalSpace,
              Expanded(
                child: CustomButton(
                  onPressed: () {
                    if (onConfirm != null) {
                      onConfirm();
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  size: UIButtonSize.small,
                  child: Text(
                    confirmText,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      insetPadding: REdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: REdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: crossAxisAlignment,
          children: children,
        ),
      ),
    );
  }
}
