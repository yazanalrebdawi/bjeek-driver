import 'package:driver_app/src/features/payment/domain/use_case/payment_usecase.dart';
import 'package:driver_app/src/features/payment/presentation/bloc/payment_events.dart';
import 'package:driver_app/src/features/payment/presentation/bloc/payment_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:network/network_exception/network_exceptions.dart';
import '../../data/models/bank_model.dart';
import '../../data/models/payment_account.dart';

class PaymentBloc extends Bloc<PaymentEvents,PaymentStates>{

  PaymentUseCase paymentUseCase;

  PaymentBloc({required this.paymentUseCase}):super(InitPaymentState()){
    on<GetAllBanksEvent>(_getAllBanks);
    on<CreatePaymentAccountEvent>(_createPaymentAccount);
  }

  static PaymentBloc get(context) =>BlocProvider.of(context);

  String? bankName;
  final TextEditingController accountHolderNameController = TextEditingController();
  final TextEditingController ibanNumberController = TextEditingController();

  List<BankModel> banksList = [];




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
        iban: ibanNumberController.text,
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
}