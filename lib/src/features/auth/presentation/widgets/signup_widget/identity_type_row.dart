import 'package:driver_app/src/core/widgets/custom_drop_down.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/maps_helper.dart';
import '../../../../../core/utils/validator_manager.dart';
import '../../../../../core/widgets/custom_text_form_field.dart';

Widget identityTypeRow({
  required BuildContext context,
  required TextEditingController documentNumController,
  required String? type,
  required Function(String?) onTypeChanged
}) {
  return Row(
    children: [
      Expanded(
        flex: 2,
        child: CustomDropdown(
          label: "document_type".tr(),
          items: MapsHelper.getTranslatedMap(),
          currentValue: type,
          onChanged: (v) {
            type=v;
            onTypeChanged(v);
          },
          validator: (v) => ValidatorManager.requiredField(v, "document_type".tr()),
        ),
      ),
      SizedBox(width: 10.w),
      Expanded(
        flex: 3,
        child: CustomTextFormField(
          controller: documentNumController,
          labelText: "document_number".tr(),
          validator: (v) => ValidatorManager.documentNumberKSA(
            documentNumController.text,
            type,
          ),
          keyboardType: TextInputType.number,
        ),
      ),
    ],
  );
}
