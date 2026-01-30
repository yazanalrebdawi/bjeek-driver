import 'package:driver_app/src/features/payment/domain/use_case/payment_usecase.dart';
import 'package:driver_app/src/features/payment/presentation/bloc/payment_events.dart';
import 'package:driver_app/src/features/payment/presentation/bloc/payment_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/payment_account.dart';
import '../../data/models/payment_account_details.dart';

class PaymentBloc extends Bloc<PaymentEvents, PaymentStates> {
  PaymentUseCase paymentUseCase;

  PaymentBloc({required this.paymentUseCase}) : super(InitPaymentState()) {
    on<GetAllBanksEvent>(_getAllBanks);
    on<CreatePaymentAccountEvent>(_createPaymentAccount);
    on<GetPaymentAccountDetails>(_getPaymentDetails);
  }

  static PaymentBloc get(context) => BlocProvider.of(context);

  String? bankName;
  final TextEditingController accountHolderNameController = TextEditingController();
  final TextEditingController ibanNumberController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();


  List<BankModel> banksList = [];
  PaymentAccountDetailsModel? paymentAccountModel;

  //------------------get all banks-------------

  Future<void> _getAllBanks(
    GetAllBanksEvent event,
    Emitter<PaymentStates> emit,
  ) async {
    emit(LoadingGetAllBanks());

    final result = await paymentUseCase.getALlBanks(keyword: event.keyword);

    result.fold(
      (error) {
        emit(ErrorGetAllBanks(NetworkExceptions.getErrorMessage(error)));
      },
      (banks) {
        banksList = banks;
        emit(SuccessGetAllBanks(banks));
      },
    );
  }

  Future<void> _createPaymentAccount(
    CreatePaymentAccountEvent event,
    Emitter<PaymentStates> emit,
  ) async {
    emit(LoadingCreatePaymentAccount());

    final result = await paymentUseCase.createPaymentAccount(
      model: PaymentAccountModel(
        accountNumber: accountNumberController.text,
        iban: ibanNumberController.text.replaceAll(' ', ''),
        accountHolderName: accountHolderNameController.text,
        bankId: bankName!,
      ),
    );

    result.fold(
      (error) {
        emit(
          ErrorCreatePaymentAccount(NetworkExceptions.getErrorMessage(error)),
        );
      },
      (_) {
        emit(SuccessCreatePaymentAccount());
      },
    );
  }

  Future<void> _getPaymentDetails(
    GetPaymentAccountDetails event,
    Emitter<PaymentStates> emit,
  ) async {
    emit(LoadingGetAllBanks());

    final result = await paymentUseCase.getPaymentAccount();

    result.fold(
      (error) {
        emit(ErrorGetPaymentAccount(NetworkExceptions.getErrorMessage(error)));
      },
      (payment) {
        paymentAccountModel = payment;
        bankName = payment.bank?.id ?? '';
        ibanNumberController.text = payment.iban ?? '';
        accountHolderNameController.text = payment.accountHolderName ?? '';
        accountNumberController.text = payment.accountNumber ?? '';

        emit(SuccessGetPaymentAccount());
      },
    );
  }
}
