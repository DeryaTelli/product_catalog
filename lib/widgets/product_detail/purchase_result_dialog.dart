import 'package:material_ui/material_ui.dart';


import '../../core/localization/app_strings.dart';
import '../common/custom_result_dialog.dart';

class PurchaseResultDialog {
  PurchaseResultDialog._();

  static Future<void> show(BuildContext context) {
    return CustomResultDialog.show(
      context,

      title: AppStrings.purchaseFailed,

      description: AppStrings.purchaseUnavailable,

      animationAsset: 'assets/animation/error.json',

      repeatAnimation: true,
    );
  }
}