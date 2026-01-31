import 'package:driver_app/src/core/utils/validator_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import '../../../../core/dependency_injection/service_locator.dart';
import '../../../../core/helpers/input_formater_helper.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../../../../core/widgets/elevated_buttons/gardinate_elevated_button.dart';
import '../../../auth/presentation/widgets/login_widgets/login_button.dart';
import '../../../payment/domain/use_case/payment_usecase.dart';
import '../../../payment/presentation/bloc/payment_bloc.dart';
import '../../../payment/presentation/bloc/payment_events.dart';
import '../../../payment/presentation/bloc/payment_states.dart';
import '../bloc/media_bloc/media_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_bloc.dart';
import '../bloc/vehicle_bloc/vehicle_events.dart';
import '../widgets/success_dialog.dart';

class BankInfoSection extends StatelessWidget {
  BankInfoSection({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final vehicleBloc = VehicleBloc.get(context);

    return BlocProvider(
      create: (context) => PaymentBloc(paymentUseCase: di<PaymentUseCase>())..add(GetAllBanksEvent())..add(GetPaymentAccountDetails()),
      child: BlocConsumer<PaymentBloc, PaymentStates>(
        listener: (context, state) {
          if (state is SuccessCreatePaymentAccount) {

          }
         /* if (state is ErrorCreatePaymentAccount) {
            ToastHelper.notificationToast(msg: "${state.message} الحساب البنكي : ");
          }*/
        },
        builder: (context, state) {
          final paymentBloc = PaymentBloc.get(context);

          return Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "bank_info".tr(),
                  style: AppTextStyles.getBoldStyle(fontSize: 26.sp),
                ),
                SizedBox(height: 3.h),
                Text(
                  "ensure_details".tr(),
                  style: AppTextStyles.getBoldStyle(
                    color: AppColors.gray500,
                    fontSize: 12.sp,
                  ),
                ),

                SizedBox(height: 30.h),
                CustomDropdown(
                  items: paymentBloc.banksList,
                  currentValue: paymentBloc.bankName,
                  readOnly: vehicleBloc.isStepsLocked,
                  onChanged: (v) {
                    paymentBloc.bankName = v;
                  },
                  hintText: "bank_name".tr(),
                  validator: (v) {},
                ),

                SizedBox(height: 15.h),

                CustomTextFormField(
                  readOnly: vehicleBloc.isStepsLocked,
                  controller: paymentBloc.accountHolderNameController,
                  labelText: "account_holder_name".tr(),
                  validator: (v) =>ValidatorManager.accountHolderName(v),
                ),

                SizedBox(height: 15.h),

                CustomTextFormField(
                  readOnly: vehicleBloc.isStepsLocked,
                  controller: paymentBloc.ibanNumberController,
                  keyboardType: TextInputType.text,
                  hintText: "iban_number".tr(),
                  inputFormater: [IbanInputFormatter()],
                  validator: (v) => ValidatorManager.ibanNumber(v),
                ),

                SizedBox(height: 15.h),

                CustomTextFormField(
                  readOnly: vehicleBloc.isStepsLocked,
                  controller: paymentBloc.accountNumberController,
                  keyboardType: TextInputType.number,
                  hintText: "account_number".tr(),
                  inputFormater: [BankAccountNumberFormatter()],
                  validator: (v) => ValidatorManager.bankAccountNumber(v),
                ),

                SizedBox(height: 150.h),//220
                if (vehicleBloc.isStepsLocked == false)
                  GradientElevatedButton(
                    height: 64.h,
                    width: 167.w,
                    label: 'send'.tr(),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        showSuccessDialog(
                          context: context,
                          confirm: () {
                           VehicleBloc.get(context).add(CreateVehicleEvent(MediaBloc.get(context).documentsList));
                           PaymentBloc.get(context).add(CreatePaymentAccountEvent());
                          },
                        );
                      }
                    },
                    suffix: arrowContainer(),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
