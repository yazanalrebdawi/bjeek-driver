import 'package:equatable/equatable.dart';

abstract class AppEvents extends Equatable{}

class GetCurrentDriverEvent extends AppEvents{
  bool cashNewVales;

  GetCurrentDriverEvent({this.cashNewVales=false});

  @override
  List<Object?> get props => [];
}